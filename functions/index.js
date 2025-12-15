const { onCall, HttpsError } = require('firebase-functions/v2/https');
const { onSchedule } = require('firebase-functions/v2/scheduler');
const { onDocumentCreated } = require('firebase-functions/v2/firestore');
const admin = require('firebase-admin');
const OpenAI = require('openai');

// Initialize Firebase Admin
admin.initializeApp();

// Lazy initialization of OpenAI client (only when needed)
let openai = null;
function getOpenAIClient() {
  if (!openai) {
    const apiKey = process.env.OPENAI_API_KEY;
    
    if (!apiKey) {
      throw new Error('OpenAI API key not configured. Please set OPENAI_API_KEY environment variable.');
    }
    
    openai = new OpenAI({
      apiKey: apiKey
    });
  }
  return openai;
}

/**
 * Callable Cloud Function to send a personalized motivational push notification
 * This function:
 * 1. Fetches user's main document data from Firestore (onboarding, timer, overcome count)
 * 2. Fetches additional context: recent binge-free periods, current timer status, stats
 * 3. Generates a highly personalized message using OpenAI with rich user context
 * 4. Sends a push notification to the user's device
 * 
 * Personalization includes:
 * - User's name for direct personal addressing
 * - Onboarding survey responses (values, triggers, reasons)
 * - Current timer status and streak
 * - Recent binge-free periods and achievements
 * - Overcome count and progress history
 * - Longest streak and total binge-free time
 */
exports.sendMotivationalNotification = onCall(async (request) => {
  // Check authentication
  if (!request.auth) {
    throw new HttpsError(
      'unauthenticated',
      'User must be authenticated to call this function.'
    );
  }

  const userId = request.auth.uid;
  console.log(`📱 Sending motivational notification to user: ${userId}`);

  try {
    // 1. Fetch comprehensive user data from Firestore
    const userDoc = await admin.firestore().collection('users').doc(userId).get();
    
    if (!userDoc.exists) {
      throw new HttpsError(
        'not-found',
        'User data not found in Firestore.'
      );
    }

    const userData = userDoc.data();
    const fcmToken = userData.fcmToken;

    if (!fcmToken) {
      throw new HttpsError(
        'failed-precondition',
        'No FCM token found for this user. Please ensure notifications are enabled.'
      );
    }

    // 2. Fetch additional user data for personalization
    const userContext = await fetchUserContext(userId, userData);
    console.log(`📊 User context fetched:`, JSON.stringify(userContext, null, 2));

    // 3. Generate personalized message using OpenAI with rich context
    const personalizedMessage = await generateMotivationalMessage(userData, userContext);
    console.log(`✅ Generated message: ${personalizedMessage}`);

    // 4. Send push notification
    const message = {
      notification: {
        title: '💪 Stay Strong!',
        body: personalizedMessage
      },
      data: {
        type: 'motivational',
        timestamp: Date.now().toString()
      },
      token: fcmToken,
      apns: {
        payload: {
          aps: {
            sound: 'default',
            badge: 1,
            contentAvailable: true
          }
        }
      }
    };

    const response = await admin.messaging().send(message);
    console.log(`✅ Successfully sent notification: ${response}`);

    return {
      success: true,
      message: personalizedMessage,
      messageId: response
    };

  } catch (error) {
    console.error('❌ Error sending motivational notification:', error);
    
    // Handle specific errors
    if (error.code === 'messaging/invalid-registration-token' || 
        error.code === 'messaging/registration-token-not-registered') {
      throw new HttpsError(
        'failed-precondition',
        'Invalid or expired FCM token. Please restart the app to refresh your notification token.'
      );
    }

    throw new HttpsError(
      'internal',
      `Failed to send notification: ${error.message}`
    );
  }
});

/**
 * Fetch comprehensive user context for personalization
 * @param {string} userId - User ID
 * @param {Object} userData - Basic user data from main document
 * @returns {Promise<Object>} - Rich user context object
 */
async function fetchUserContext(userId, userData) {
  const context = {
    onboarding: userData.onboardingResponses || {},
    timer: null,
    recentPeriods: [],
    stats: {
      overcomeCount: userData.overcomeCount || 0,
      longestStreak: 0,
      currentStreak: 0,
      totalBingeFreeTime: 0
    }
  };

  // Fetch timer data
  if (userData.timerStartTime) {
    const startTime = userData.timerStartTime.toDate();
    const isRunning = userData.timerIsRunning || false;
    const now = new Date();
    const elapsedMs = now - startTime;
    const elapsedHours = Math.floor(elapsedMs / (1000 * 60 * 60));
    const elapsedMinutes = Math.floor((elapsedMs % (1000 * 60 * 60)) / (1000 * 60));

    context.timer = {
      isRunning: isRunning,
      startTime: startTime,
      elapsedHours: elapsedHours,
      elapsedMinutes: elapsedMinutes,
      formattedTime: `${elapsedHours}h ${elapsedMinutes}m`
    };
  }

  // Fetch recent binge-free periods
  try {
    const periodsSnapshot = await admin.firestore()
      .collection('users')
      .doc(userId)
      .collection('bingeFreePeriods')
      .orderBy('createdAt', 'desc')
      .limit(5)
      .get();

    context.recentPeriods = periodsSnapshot.docs.map(doc => {
      const data = doc.data();
      const startTime = data.startTime.toDate();
      const endTime = data.endTime.toDate();
      const duration = data.duration; // in seconds
      const hours = Math.floor(duration / 3600);
      const minutes = Math.floor((duration % 3600) / 60);

      return {
        duration: duration,
        durationHours: hours,
        durationMinutes: minutes,
        formattedDuration: `${hours}h ${minutes}m`,
        startTime: startTime,
        endTime: endTime,
        daysAgo: Math.floor((new Date() - endTime) / (1000 * 60 * 60 * 24))
      };
    });

    // Calculate stats
    if (context.recentPeriods.length > 0) {
      // Calculate longest streak (longest single period)
      context.stats.longestStreak = Math.max(...context.recentPeriods.map(p => p.durationHours));
      
      // Calculate total binge-free time
      context.stats.totalBingeFreeTime = context.recentPeriods.reduce((sum, p) => sum + p.duration, 0);
      
      // Calculate current streak if timer is running
      if (context.timer && context.timer.isRunning) {
        context.stats.currentStreak = context.timer.elapsedHours;
      } else if (context.recentPeriods.length > 0) {
        // Most recent period duration as current streak indicator
        context.stats.currentStreak = context.recentPeriods[0].durationHours;
      }
    }
  } catch (error) {
    console.warn('⚠️ Could not fetch binge-free periods:', error.message);
  }

  return context;
}

/**
 * Generate a personalized motivational message using OpenAI
 * @param {Object} userData - User data from Firestore
 * @param {Object} userContext - Rich user context with stats and recent activity
 * @returns {Promise<string>} - Personalized motivational message
 */
async function generateMotivationalMessage(userData, userContext) {
  // Build comprehensive context from user data
  const context = buildUserContext(userData.onboardingResponses || {}, userContext, userData);

  const systemPrompt = `You are a compassionate and supportive friend helping someone overcome binge eating. 
Your goal is to send a brief, personal, and motivating message that:
- Acknowledges their struggle with empathy
- References their specific progress, achievements, or current situation
- Reminds them of their "why" and what matters to them
- Suggests specific coping activities they mentioned (like exercise, meditation, creative outlets, spending time with family/friends, going outdoors, journaling, etc.)
- Encourages them to stay strong in the moment
- Feels like it's from a close friend who knows their journey, not a generic therapist
- Uses their name naturally when provided to create a personal connection

Keep the message to 2-3 sentences maximum. Be warm, personal, and direct. Reference specific details from their journey when possible, especially their preferred coping activities. If their name is provided, use it naturally in the message to make it feel personally addressed.`;

  const userPrompt = `Generate a motivational message for someone who is struggling with binge eating right now.

${context}

Create a brief, personal message (2-3 sentences) that will help them resist the urge to binge. Use their specific information to make it feel personal and relevant.`;

  try {
    const openaiClient = getOpenAIClient();
    const completion = await openaiClient.chat.completions.create({
      model: 'gpt-3.5-turbo',
      messages: [
        { role: 'system', content: systemPrompt },
        { role: 'user', content: userPrompt }
      ],
      temperature: 0.8,
      max_tokens: 150
    });

    const message = completion.choices[0].message.content.trim();
    
    // Remove quotes if OpenAI wrapped the message in them
    return message.replace(/^["']|["']$/g, '');
  } catch (error) {
    console.error('❌ OpenAI API Error:', error);
    
    // Fallback message if OpenAI fails
    return "You've got this! Remember why you started this journey. Every moment you resist is a victory. You're stronger than this urge. 💪";
  }
}

/**
 * Build comprehensive context string from user's data
 * @param {Object} responses - User's onboarding responses
 * @param {Object} userContext - Rich user context with stats and activity
 * @param {Object} userData - Full user data including name
 * @returns {string} - Comprehensive context string for OpenAI
 */
function buildUserContext(responses, userContext, userData = {}) {
  const contextParts = [];

  // User's name for personalization
  if (userData.name && userData.name.trim()) {
    contextParts.push(`The user's name is ${userData.name.trim()}. Use their name naturally in the message to make it feel personal and direct.`);
  } else {
    contextParts.push(`The user's name is not available. Address them directly using "you" in a warm, personal way.`);
  }

  // Basic onboarding information
  if (responses.bingeFrequency && Array.isArray(responses.bingeFrequency)) {
    contextParts.push(`Binge frequency: ${responses.bingeFrequency.join(', ')}`);
  }

  if (responses.habitsChange && Array.isArray(responses.habitsChange)) {
    contextParts.push(`How their habits have changed: ${responses.habitsChange.join(', ')}`);
  }

  if (responses.firstStart && Array.isArray(responses.firstStart)) {
    contextParts.push(`When they first started binge eating: ${responses.firstStart.join(', ')}`);
  }

  if (responses.controlEating && Array.isArray(responses.controlEating)) {
    contextParts.push(`Control over eating: ${responses.controlEating.join(', ')}`);
  }

  if (responses.hideEating && Array.isArray(responses.hideEating)) {
    contextParts.push(`Hiding eating behaviors: ${responses.hideEating.join(', ')}`);
  }

  if (responses.feelAfterBinge && Array.isArray(responses.feelAfterBinge)) {
    contextParts.push(`Feelings after binges: ${responses.feelAfterBinge.join(', ')}`);
  }

  if (responses.avoidSocial && Array.isArray(responses.avoidSocial)) {
    contextParts.push(`Avoiding social situations: ${responses.avoidSocial.join(', ')}`);
  }

  if (responses.emotionsPrecede && Array.isArray(responses.emotionsPrecede)) {
    contextParts.push(`Emotions/situations that precede binges: ${responses.emotionsPrecede.join(', ')}`);
  }

  if (responses.foodsEnvironments && Array.isArray(responses.foodsEnvironments)) {
    contextParts.push(`Foods/environments that trigger binges: ${responses.foodsEnvironments.join(', ')}`);
  }

  if (responses.moodConnection && Array.isArray(responses.moodConnection)) {
    contextParts.push(`Connection between mood and eating: ${responses.moodConnection.join(', ')}`);
  }

  if (responses.thinkingAboutFood && Array.isArray(responses.thinkingAboutFood)) {
    contextParts.push(`Thinking about food/dieting/body image: ${responses.thinkingAboutFood.join(', ')}`);
  }

  if (responses.compensationMethods && Array.isArray(responses.compensationMethods)) {
    contextParts.push(`Compensation methods used: ${responses.compensationMethods.join(', ')}`);
  }

  if (responses.healthProblems && Array.isArray(responses.healthProblems)) {
    contextParts.push(`Health problems related to eating: ${responses.healthProblems.join(', ')}`);
  }

  if (responses.spendingExcessive && Array.isArray(responses.spendingExcessive)) {
    contextParts.push(`Spending on binging: ${responses.spendingExcessive.join(', ')}`);
  }

  // Current progress and achievements
  const stats = userContext.stats || {};
  if (stats.overcomeCount > 0) {
    contextParts.push(`They have successfully overcome urges ${stats.overcomeCount} time${stats.overcomeCount > 1 ? 's' : ''} before.`);
  }

  // Timer information (if currently running)
  if (userContext.timer && userContext.timer.isRunning) {
    const time = userContext.timer.formattedTime;
    contextParts.push(`They are currently on a binge-free streak of ${time} (${userContext.timer.elapsedHours} hours). They started their timer and are actively resisting urges right now.`);
  }

  // Recent binge-free periods
  if (userContext.recentPeriods && userContext.recentPeriods.length > 0) {
    const recent = userContext.recentPeriods[0];
    if (recent.daysAgo === 0) {
      contextParts.push(`Their most recent binge-free period was today and lasted ${recent.formattedDuration}.`);
    } else if (recent.daysAgo === 1) {
      contextParts.push(`Their most recent binge-free period was yesterday and lasted ${recent.formattedDuration}.`);
    } else {
      contextParts.push(`Their most recent binge-free period was ${recent.daysAgo} days ago and lasted ${recent.formattedDuration}.`);
    }

    if (stats.longestStreak > 0) {
      contextParts.push(`Their longest binge-free streak so far has been ${stats.longestStreak} hours.`);
    }
  }

  // If no specific context, use general guidance
  if (contextParts.length === 0) {
    return "Use general motivational language focused on staying strong and resisting urges. Be encouraging and remind them that every moment of resistance is progress.";
  }

  return contextParts.join('\n');
}

/**
 * Helper function to send motivational notification to a single user
 * Used by scheduled functions to send notifications to all users
 * @param {string} userId - User ID
 * @returns {Promise<Object>} - Result of sending notification
 */
async function sendNotificationToUser(userId) {
  console.log(`📱 Sending scheduled notification to user: ${userId}`);
  
  try {
    const userDoc = await admin.firestore().collection('users').doc(userId).get();
    
    if (!userDoc.exists) {
      console.warn(`⚠️ User ${userId} not found in Firestore`);
      return { success: false, userId, reason: 'User not found' };
    }

    const userData = userDoc.data();
    const fcmToken = userData.fcmToken;

    if (!fcmToken) {
      console.warn(`⚠️ User ${userId} has no FCM token`);
      return { success: false, userId, reason: 'No FCM token' };
    }

    // Fetch user context and generate personalized message
    const userContext = await fetchUserContext(userId, userData);
    const personalizedMessage = await generateMotivationalMessage(userData, userContext);
    console.log(`✅ Generated message for ${userId}: ${personalizedMessage}`);

    // Send push notification
    const message = {
      notification: {
        title: '💪 Stay Strong!',
        body: personalizedMessage
      },
      data: {
        type: 'motivational',
        timestamp: Date.now().toString()
      },
      token: fcmToken,
      apns: {
        payload: {
          aps: {
            sound: 'default',
            badge: 1,
            contentAvailable: true
          }
        }
      }
    };

    const response = await admin.messaging().send(message);
    console.log(`✅ Successfully sent notification to ${userId}: ${response}`);

    return { success: true, userId, messageId: response };

  } catch (error) {
    console.error(`❌ Error sending notification to ${userId}:`, error.message);
    
    // Handle invalid/expired tokens gracefully
    if (error.code === 'messaging/invalid-registration-token' || 
        error.code === 'messaging/registration-token-not-registered') {
      console.warn(`⚠️ Invalid FCM token for user ${userId}`);
      return { success: false, userId, reason: 'Invalid FCM token' };
    }

    return { success: false, userId, reason: error.message };
  }
}

/**
 * Scheduled Cloud Function: Send motivational notifications at 8am EST
 * Runs daily at 8:00 AM Eastern Time (America/New_York timezone)
 */
exports.sendMorningNotifications = onSchedule({
  schedule: '0 8 * * *',
  timeZone: 'America/New_York',
}, async (event) => {
  console.log('🌅 Starting morning notification batch (8am EST)');
  const startTime = Date.now();
  
  try {
    const usersSnapshot = await admin.firestore().collection('users').get();
    const totalUsers = usersSnapshot.size;
    console.log(`📊 Found ${totalUsers} users to notify`);
    
    const results = await Promise.allSettled(
      usersSnapshot.docs.map(doc => sendNotificationToUser(doc.id))
    );
    
    const successful = results.filter(r => r.status === 'fulfilled' && r.value.success).length;
    const failed = results.filter(r => r.status === 'rejected' || !r.value.success).length;
    
    const duration = Date.now() - startTime;
    console.log(`✅ Morning notifications complete: ${successful} sent, ${failed} failed (${duration}ms)`);
    
    return { totalUsers, successful, failed, duration };
  } catch (error) {
    console.error('❌ Error in morning notification batch:', error);
    throw error;
  }
});

/**
 * Scheduled Cloud Function: Send motivational notifications at 12pm EST
 * Runs daily at 12:00 PM (noon) Eastern Time (America/New_York timezone)
 */
exports.sendNoonNotifications = onSchedule({
  schedule: '0 12 * * *',
  timeZone: 'America/New_York',
}, async (event) => {
  console.log('☀️ Starting noon notification batch (12pm EST)');
  const startTime = Date.now();
  
  try {
    const usersSnapshot = await admin.firestore().collection('users').get();
    const totalUsers = usersSnapshot.size;
    console.log(`📊 Found ${totalUsers} users to notify`);
    
    const results = await Promise.allSettled(
      usersSnapshot.docs.map(doc => sendNotificationToUser(doc.id))
    );
    
    const successful = results.filter(r => r.status === 'fulfilled' && r.value.success).length;
    const failed = results.filter(r => r.status === 'rejected' || !r.value.success).length;
    
    const duration = Date.now() - startTime;
    console.log(`✅ Noon notifications complete: ${successful} sent, ${failed} failed (${duration}ms)`);
    
    return { totalUsers, successful, failed, duration };
  } catch (error) {
    console.error('❌ Error in noon notification batch:', error);
    throw error;
  }
});

/**
 * Scheduled Cloud Function: Send motivational notifications at 17:00pm EST
 * Runs daily at 17:00 PM Eastern Time (America/New_York timezone)
 */
exports.sendNightNotifications = onSchedule({
  schedule: '0 17 * * *',
  timeZone: 'America/New_York',
}, async (event) => {
  console.log('🌙 Starting night notification batch (5pm EST)');
  const startTime = Date.now();
  
  try {
    const usersSnapshot = await admin.firestore().collection('users').get();
    const totalUsers = usersSnapshot.size;
    console.log(`📊 Found ${totalUsers} users to notify`);
    
    const results = await Promise.allSettled(
      usersSnapshot.docs.map(doc => sendNotificationToUser(doc.id))
    );
    
    const successful = results.filter(r => r.status === 'fulfilled' && r.value.success).length;
    const failed = results.filter(r => r.status === 'rejected' || !r.value.success).length;
    
    const duration = Date.now() - startTime;
    console.log(`✅ Night notifications complete: ${successful} sent, ${failed} failed (${duration}ms)`);
    
    return { totalUsers, successful, failed, duration };
  } catch (error) {
    console.error('❌ Error in night notification batch:', error);
    throw error;
  }
});

/**
 * Firestore Trigger: Send push notification when a new chat message is created
 * This function triggers when a message is added to any chat's messages subcollection
 * and sends a push notification to the user when admin sends a message
 */
exports.sendUserNotification = onDocumentCreated('chats/{chatId}/messages/{messageId}', async (event) => {
  const snapshot = event.data;
  const { chatId, messageId } = event.params;
  
  if (!snapshot) {
    console.warn('⚠️ No data in snapshot');
    return null;
  }
  
  const messageData = snapshot.data();
  
  console.log(`💬 New message in chat ${chatId}: ${messageId}`);
  console.log(`📝 Message data:`, JSON.stringify(messageData, null, 2));
  
  const sender = messageData.sender; // "admin" or "user"
  const senderName = messageData.senderName || (sender === 'admin' ? 'Admin' : 'User');
  const message = messageData.message;
  
  if (!message) {
    console.warn('⚠️ Empty message, skipping notification');
    return null;
  }
  
  try {
    // Fetch the parent chat document to get recipient info
    const chatDoc = await admin.firestore().collection('chats').doc(chatId).get();
    
    if (!chatDoc.exists) {
      console.warn(`⚠️ Chat ${chatId} not found`);
      return null;
    }
    
    const chatData = chatDoc.data();
    let fcmToken = null;
    let recipientType = '';
    
    if (sender === 'admin') {
      // Admin sent message → notify user
      fcmToken = chatData.userFCMToken;
      recipientType = 'user';
      
      // If userFCMToken is not in chat doc, try to fetch from user document
      if (!fcmToken && chatData.userId) {
        const userDoc = await admin.firestore().collection('users').doc(chatData.userId).get();
        if (userDoc.exists) {
          fcmToken = userDoc.data().fcmToken;
        }
      }
    } else {
      // User sent message → notify admin (if admin has FCM token stored)
      // For now, we'll skip admin notifications since admins typically check the dashboard
      console.log('📱 User message - admin notification skipped (check dashboard)');
      return null;
    }
    
    if (!fcmToken) {
      console.warn(`⚠️ No FCM token found for ${recipientType} in chat ${chatId}`);
      return null;
    }
    
    // Truncate message if too long for notification
    const truncatedMessage = message.length > 100 
      ? message.substring(0, 97) + '...' 
      : message;
    
    // Build the push notification
    const notification = {
      notification: {
        title: `💬 ${senderName}`,
        body: truncatedMessage
      },
      data: {
        type: 'chat_message',
        chatId: chatId,
        messageId: messageId,
        sender: sender,
        senderName: senderName,
        timestamp: Date.now().toString()
      },
      token: fcmToken,
      apns: {
        payload: {
          aps: {
            sound: 'default',
            badge: 1,
            contentAvailable: true,
            'mutable-content': 1
          }
        }
      }
    };
    
    const response = await admin.messaging().send(notification);
    console.log(`✅ Push notification sent for chat message: ${response}`);
    
    return { success: true, messageId: response };
    
  } catch (error) {
    console.error(`❌ Error sending chat message notification:`, error);
    
    // Handle invalid/expired tokens gracefully
    if (error.code === 'messaging/invalid-registration-token' || 
        error.code === 'messaging/registration-token-not-registered') {
      console.warn(`⚠️ Invalid FCM token for chat ${chatId}, consider cleaning up`);
      
      // Optionally clear the invalid token from the chat document
      try {
        await admin.firestore().collection('chats').doc(chatId).update({
          userFCMToken: admin.firestore.FieldValue.delete()
        });
        console.log(`🧹 Cleared invalid FCM token from chat ${chatId}`);
      } catch (cleanupError) {
        console.warn(`⚠️ Could not clear invalid token:`, cleanupError.message);
      }
    }
    
    return { success: false, error: error.message };
  }
});
