//
//  LessonData.swift
//  nurtra
//
//  Created by AI Assistant on 11/26/25.
//

import SwiftUI

struct Lesson: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let duration: String
    let chapter: String
    let iconName: String
    let gradientColors: [Color]
    let slides: [StorySlide]
}

struct LessonData {
    static let allLessons: [Lesson] = [
        // CHAPTER 1: Understanding Binge Eating
        Lesson(
            title: "What is Binge Eating?",
            description: "Understanding the core features that define a binge episode",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "book.fill",
            gradientColors: [.blue, .purple],
            slides: [
                StorySlide(
                    title: "What Does Binge Mean?",
                    content: "While 'binge' historically referred to drinking bouts, it now commonly describes uncontrolled eating.\n\nResearchers identify two core features:\n• The amount eaten is excessive\n• A distinct sense of loss of control",
                    backgroundColor: Color.blue,
                    icon: "questionmark.circle.fill"
                ),
                StorySlide(
                    title: "It's Not Just Overeating",
                    content: "Binge eating is different from everyday overindulgence.\n\nIt involves a specific psychological experience of losing control, not just eating a large meal.",
                    backgroundColor: Color.indigo,
                    icon: "exclamationmark.triangle.fill"
                ),
                StorySlide(
                    title: "The Two Key Features",
                    content: "1. Excessive Amount: The quantity of food consumed is viewed as abnormally large\n\n2. Loss of Control: A distinct feeling that you cannot stop or control what or how much you're eating",
                    backgroundColor: Color.purple,
                    icon: "list.bullet.circle.fill"
                ),
                StorySlide(
                    title: "Remember",
                    content: "Understanding what defines a binge is the first step toward recognizing patterns and seeking help.\n\nYou're not alone in this experience.",
                    backgroundColor: Color.blue.opacity(0.8),
                    icon: "heart.fill"
                )
            ]
        ),
        
        Lesson(
            title: "The Feelings During a Binge",
            description: "Explore the emotional journey from start to finish",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "heart.text.square.fill",
            gradientColors: [.pink, .red],
            slides: [
                StorySlide(
                    title: "How It Starts",
                    content: "Binge episodes often begin with pleasurable feelings or a sense of relief.\n\nIt might feel like comfort or escape from stress.",
                    backgroundColor: Color.pink,
                    icon: "sparkles"
                ),
                StorySlide(
                    title: "The Shift",
                    content: "These initial feelings are quickly replaced by:\n• Disgust\n• Revulsion\n• Shame\n• Self-criticism\n\nThe pleasure disappears rapidly.",
                    backgroundColor: Color.red.opacity(0.8),
                    icon: "arrow.down.circle.fill"
                ),
                StorySlide(
                    title: "The Emotional Cycle",
                    content: "This emotional rollercoaster is a hallmark of binge eating.\n\nUnderstanding this pattern helps you recognize it when it's happening.",
                    backgroundColor: Color.orange,
                    icon: "repeat.circle.fill"
                ),
                StorySlide(
                    title: "You Can Break Free",
                    content: "Recognizing these emotional patterns is powerful.\n\nWith awareness, you can interrupt the cycle before it takes hold.",
                    backgroundColor: Color.pink.opacity(0.7),
                    icon: "hands.sparkles.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Speed of Eating During Binges",
            description: "Why binges happen so quickly and mechanically",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "timer",
            gradientColors: [.orange, .yellow],
            slides: [
                StorySlide(
                    title: "Rapid Consumption",
                    content: "During a binge, food is typically consumed:\n• Very rapidly\n• Often mechanically\n• Barely chewed\n\nIt's not about savoring or enjoying.",
                    backgroundColor: Color.orange,
                    icon: "bolt.fill"
                ),
                StorySlide(
                    title: "Why So Fast?",
                    content: "The speed serves a purpose:\n• Minimize awareness of what's happening\n• Get it over with quickly\n• Avoid fully experiencing the act\n\nIt's a dissociative response.",
                    backgroundColor: Color.yellow.opacity(0.8),
                    icon: "questionmark.circle.fill"
                ),
                StorySlide(
                    title: "The Mechanical Nature",
                    content: "Many describe it as:\n• Automatic\n• Robotic\n• Like being on autopilot\n\nThe mind disconnects from the body.",
                    backgroundColor: Color.orange.opacity(0.7),
                    icon: "gearshape.fill"
                ),
                StorySlide(
                    title: "Mindful Eating Helps",
                    content: "Slowing down and being present with food is a key recovery tool.\n\nPractice eating slowly, even outside of challenging moments.",
                    backgroundColor: Color.yellow,
                    icon: "leaf.fill"
                )
            ]
        ),
        
        Lesson(
            title: "The Agitation & Desperation",
            description: "Understanding the frantic search for food",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "figure.walk.motion",
            gradientColors: [.red, .orange],
            slides: [
                StorySlide(
                    title: "Physical Agitation",
                    content: "During a binge episode, you might:\n• Pace around\n• Feel restless\n• Experience intense urgency\n• Show desperation to find food",
                    backgroundColor: Color.red,
                    icon: "figure.walk.circle.fill"
                ),
                StorySlide(
                    title: "Extreme Behaviors",
                    content: "The desperation can lead to:\n• Taking food from others\n• Eating from the trash\n• Hiding food for later\n• Driving to stores late at night",
                    backgroundColor: Color.orange,
                    icon: "exclamationmark.triangle.fill"
                ),
                StorySlide(
                    title: "It's Not About Hunger",
                    content: "This agitation is driven by psychological need, not physical hunger.\n\nIt's a compulsion that feels overwhelming in the moment.",
                    backgroundColor: Color.red.opacity(0.7),
                    icon: "brain.head.profile"
                ),
                StorySlide(
                    title: "You're Not Weak",
                    content: "These behaviors don't reflect your character or willpower.\n\nThey're symptoms of a treatable condition.",
                    backgroundColor: Color.orange.opacity(0.8),
                    icon: "heart.circle.fill"
                )
            ]
        ),
        
        Lesson(
            title: "The Trance-Like State",
            description: "Understanding altered consciousness during binges",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "eye.slash.fill",
            gradientColors: [.purple, .indigo],
            slides: [
                StorySlide(
                    title: "Altered Consciousness",
                    content: "Many people describe binges as:\n• A 'trance-like' state\n• Feeling automatic\n• Being on autopilot\n• Not fully present",
                    backgroundColor: Color.purple,
                    icon: "cloud.fog.fill"
                ),
                StorySlide(
                    title: "Distraction Tactics",
                    content: "Common ways to avoid awareness:\n• Watching TV while eating\n• Scrolling on phone\n• Reading\n• Any activity to numb the mind",
                    backgroundColor: Color.indigo,
                    icon: "tv.fill"
                ),
                StorySlide(
                    title: "Why This Happens",
                    content: "The mind dissociates to protect itself from:\n• Shame\n• Guilt\n• Full awareness of the behavior\n\nIt's a coping mechanism.",
                    backgroundColor: Color.purple.opacity(0.8),
                    icon: "shield.fill"
                ),
                StorySlide(
                    title: "Building Awareness",
                    content: "Recovery involves gently bringing awareness back.\n\nPractice mindfulness in small, safe moments first.",
                    backgroundColor: Color.indigo.opacity(0.7),
                    icon: "eye.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Secrecy & Shame",
            description: "Why binges happen in hiding",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "lock.fill",
            gradientColors: [.gray, .black],
            slides: [
                StorySlide(
                    title: "Always in Secret",
                    content: "Binges almost always occur:\n• Alone\n• In private\n• Hidden from others\n• Often with elaborate planning",
                    backgroundColor: Color.gray,
                    icon: "lock.circle.fill"
                ),
                StorySlide(
                    title: "The Subterfuge",
                    content: "Common secretive behaviors:\n• Hiding food wrappers\n• Eating leftovers alone\n• Waiting until everyone sleeps\n• Disposing of evidence carefully",
                    backgroundColor: Color(white: 0.3),
                    icon: "eye.slash.fill"
                ),
                StorySlide(
                    title: "The Weight of Shame",
                    content: "Secrecy is driven by:\n• Deep shame\n• Fear of judgment\n• Feeling like you're the only one\n• Believing others wouldn't understand",
                    backgroundColor: Color.gray.opacity(0.7),
                    icon: "cloud.rain.fill"
                ),
                StorySlide(
                    title: "Breaking the Silence",
                    content: "Sharing your struggle with someone safe can be incredibly healing.\n\nYou deserve support, not judgment.",
                    backgroundColor: Color.blue,
                    icon: "person.2.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Loss of Control Explained",
            description: "The defining feature of binge eating",
            duration: "3 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "hand.raised.slash.fill",
            gradientColors: [.red, .pink],
            slides: [
                StorySlide(
                    title: "The Core Experience",
                    content: "Loss of control is THE defining feature of binge eating.\n\nIt's what separates a binge from simply overeating.",
                    backgroundColor: Color.red,
                    icon: "exclamationmark.circle.fill"
                ),
                StorySlide(
                    title: "Two Types of Awareness",
                    content: "Some feel loss of control:\n• BEFORE eating starts (anticipatory)\n\nOthers realize it:\n• SUDDENLY, upon seeing how much they've eaten",
                    backgroundColor: Color.pink,
                    icon: "clock.arrow.circlepath"
                ),
                StorySlide(
                    title: "What It Feels Like",
                    content: "Common descriptions:\n• 'I can't stop myself'\n• 'It's like someone else is controlling me'\n• 'I know I should stop but I can't'\n• 'I'm watching myself do it'",
                    backgroundColor: Color.red.opacity(0.8),
                    icon: "quote.bubble.fill"
                ),
                StorySlide(
                    title: "It's Not Willpower",
                    content: "This isn't about being weak or lacking discipline.\n\nIt's a psychological response that can be understood and treated.",
                    backgroundColor: Color.pink.opacity(0.7),
                    icon: "heart.fill"
                ),
                StorySlide(
                    title: "Regaining Control",
                    content: "Recovery is about:\n• Understanding triggers\n• Building new responses\n• Practicing self-compassion\n\nControl can be restored.",
                    backgroundColor: Color.blue,
                    icon: "hands.sparkles.fill"
                )
            ]
        ),
        
        Lesson(
            title: "How Often Do Binges Happen?",
            description: "Understanding frequency and patterns",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "calendar",
            gradientColors: [.teal, .cyan],
            slides: [
                StorySlide(
                    title: "Diagnostic Criteria",
                    content: "Clinical diagnosis typically requires:\n• At least once a week\n• Over a 3-month period\n\nBut frequency varies widely.",
                    backgroundColor: Color.teal,
                    icon: "calendar.circle.fill"
                ),
                StorySlide(
                    title: "What Really Matters",
                    content: "Clinicians focus more on:\n• Impact on quality of life\n• Level of distress\n• Functional impairment\n\nNot just strict numbers.",
                    backgroundColor: Color.cyan,
                    icon: "heart.text.square.fill"
                ),
                StorySlide(
                    title: "Your Experience Counts",
                    content: "Even if you binge less frequently, if it's causing distress and affecting your life, it matters.\n\nYou deserve help regardless of frequency.",
                    backgroundColor: Color.teal.opacity(0.8),
                    icon: "checkmark.seal.fill"
                ),
                StorySlide(
                    title: "Patterns Vary",
                    content: "Some people binge:\n• Daily\n• Weekly\n• In clusters (several days, then none)\n\nAll patterns are valid experiences.",
                    backgroundColor: Color.cyan.opacity(0.7),
                    icon: "chart.line.uptrend.xyaxis"
                )
            ]
        ),
        
        Lesson(
            title: "What Foods Are Binged On?",
            description: "Understanding food choices during binges",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "fork.knife",
            gradientColors: [.brown, .orange],
            slides: [
                StorySlide(
                    title: "Forbidden Foods",
                    content: "Binges typically consist of foods you're trying to AVOID.\n\nThey're your 'forbidden foods' - the ones you've labeled as 'bad' or 'off-limits'.",
                    backgroundColor: Color.brown,
                    icon: "hand.raised.slash.fill"
                ),
                StorySlide(
                    title: "The Carb Myth",
                    content: "'Carbohydrate craving' is a myth.\n\nBinges are usually high in BOTH:\n• Fat\n• Sugar\n\nIt's not about one nutrient type.",
                    backgroundColor: Color.orange,
                    icon: "xmark.circle.fill"
                ),
                StorySlide(
                    title: "It's Personal",
                    content: "What you binge on depends on:\n• What YOU restrict\n• What YOU label as forbidden\n• Your personal food rules\n\nIt varies by individual.",
                    backgroundColor: Color.brown.opacity(0.7),
                    icon: "person.fill"
                ),
                StorySlide(
                    title: "The Restriction Connection",
                    content: "The more you restrict a food, the more likely you are to binge on it.\n\nThis is key to understanding recovery.",
                    backgroundColor: Color.orange.opacity(0.8),
                    icon: "link.circle.fill"
                )
            ]
        ),
        
        Lesson(
            title: "How Much is Consumed?",
            description: "Understanding objective vs subjective binges",
            duration: "3 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "chart.bar.fill",
            gradientColors: [.green, .mint],
            slides: [
                StorySlide(
                    title: "Objective Binges",
                    content: "An average 'objective binge' contains:\n• 1,000 to 2,000 calories\n• Though some are much larger\n\nThis is genuinely a large amount of food.",
                    backgroundColor: Color.green,
                    icon: "chart.bar.xaxis"
                ),
                StorySlide(
                    title: "Subjective Binges",
                    content: "These occur when:\n• The amount is actually small\n• BUT you still feel out of control\n• AND experience distress\n\nThe feeling matters more than the amount.",
                    backgroundColor: Color.mint,
                    icon: "brain.head.profile"
                ),
                StorySlide(
                    title: "Why Subjective Binges Happen",
                    content: "If you've labeled even small amounts as 'too much,' eating them can trigger:\n• Loss of control feelings\n• Guilt and shame\n• The same psychological distress",
                    backgroundColor: Color.green.opacity(0.7),
                    icon: "exclamationmark.bubble.fill"
                ),
                StorySlide(
                    title: "Both Are Valid",
                    content: "Whether objective or subjective, if you're experiencing:\n• Loss of control\n• Distress\n• Impairment\n\nYour experience is real and deserves attention.",
                    backgroundColor: Color.mint.opacity(0.8),
                    icon: "checkmark.circle.fill"
                ),
                StorySlide(
                    title: "Size Doesn't Define Severity",
                    content: "The impact on your life and well-being matters more than the exact amount consumed.\n\nDon't minimize your experience.",
                    backgroundColor: Color.green,
                    icon: "heart.fill"
                )
            ]
        ),
        
        // CHAPTER 1: Triggers
        Lesson(
            title: "Hunger as a Trigger",
            description: "How undereating drives binge eating",
            duration: "3 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "exclamationmark.triangle.fill",
            gradientColors: [.red, .yellow],
            slides: [
                StorySlide(
                    title: "The Dam Bursting Effect",
                    content: "Undereating and strict rules create physiological pressure.\n\nEventually, the 'dam bursts' - leading to a binge.",
                    backgroundColor: Color.red,
                    icon: "drop.fill"
                ),
                StorySlide(
                    title: "Your Body Fights Back",
                    content: "When you restrict food:\n• Hunger hormones increase\n• Metabolism slows\n• Cravings intensify\n• Thoughts about food dominate\n\nYour body is trying to survive.",
                    backgroundColor: Color.orange,
                    icon: "figure.arms.open"
                ),
                StorySlide(
                    title: "The Restriction-Binge Cycle",
                    content: "1. Restrict food\n2. Become extremely hungry\n3. Willpower depletes\n4. Binge occurs\n5. Feel guilty → restrict more\n\nThe cycle continues.",
                    backgroundColor: Color.yellow,
                    icon: "arrow.triangle.2.circlepath.circle.fill"
                ),
                StorySlide(
                    title: "Breaking the Cycle",
                    content: "The solution isn't more restriction.\n\nIt's eating regularly and adequately to prevent extreme hunger.",
                    backgroundColor: Color.orange.opacity(0.8),
                    icon: "fork.knife.circle.fill"
                ),
                StorySlide(
                    title: "Regular Eating Helps",
                    content: "Eating at regular intervals:\n• Stabilizes blood sugar\n• Reduces cravings\n• Prevents extreme hunger\n• Makes control easier",
                    backgroundColor: Color.green,
                    icon: "clock.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Rule Breaking as a Trigger",
            description: "Understanding all-or-nothing thinking",
            duration: "3 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "exclamationmark.octagon.fill",
            gradientColors: [.purple, .pink],
            slides: [
                StorySlide(
                    title: "The Rule-Breaking Trigger",
                    content: "Breaking a strict dietary rule often triggers a binge.\n\nEven a small 'slip' can spiral out of control.",
                    backgroundColor: Color.purple,
                    icon: "xmark.shield.fill"
                ),
                StorySlide(
                    title: "All-or-Nothing Thinking",
                    content: "The thought pattern:\n'I ate one cookie, so I've already blown it. I might as well eat the whole box.'\n\nThis is black-and-white thinking.",
                    backgroundColor: Color.pink,
                    icon: "circle.lefthalf.filled"
                ),
                StorySlide(
                    title: "The 'What the Hell' Effect",
                    content: "Researchers call this the 'what the hell effect':\n\nOnce you perceive you've failed, you abandon all restraint completely.",
                    backgroundColor: Color.purple.opacity(0.8),
                    icon: "tornado"
                ),
                StorySlide(
                    title: "Why This Happens",
                    content: "Rigid rules create:\n• No middle ground\n• Perfect or failure mindset\n• Inability to course-correct\n• Catastrophic thinking",
                    backgroundColor: Color.pink.opacity(0.7),
                    icon: "exclamationmark.triangle.fill"
                ),
                StorySlide(
                    title: "The Gray Area",
                    content: "Recovery means learning:\n• Flexibility\n• Self-compassion\n• 'Good enough' thinking\n• Getting back on track without drama",
                    backgroundColor: Color.indigo,
                    icon: "heart.circle.fill"
                ),
                StorySlide(
                    title: "One Cookie ≠ Failure",
                    content: "Eating one 'forbidden' food doesn't ruin anything.\n\nYou can simply continue with your next meal normally.",
                    backgroundColor: Color.green,
                    icon: "checkmark.seal.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Emotions as Triggers",
            description: "How feelings drive binge eating",
            duration: "3 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "heart.circle.fill",
            gradientColors: [.blue, .purple],
            slides: [
                StorySlide(
                    title: "Powerful Emotional Triggers",
                    content: "Adverse moods are among the most powerful triggers:\n• Depression\n• Anxiety/Tension\n• Boredom\n• Loneliness\n• Anger",
                    backgroundColor: Color.blue,
                    icon: "cloud.rain.fill"
                ),
                StorySlide(
                    title: "Emotional Eating vs Bingeing",
                    content: "While many people eat for comfort, binge eating is:\n• More intense\n• Involves loss of control\n• Followed by severe distress\n• Part of a larger pattern",
                    backgroundColor: Color.purple,
                    icon: "arrow.up.right.circle.fill"
                ),
                StorySlide(
                    title: "Food as Emotion Regulator",
                    content: "Bingeing temporarily:\n• Numbs feelings\n• Provides distraction\n• Offers comfort\n• Creates a 'time out' from emotions",
                    backgroundColor: Color.blue.opacity(0.8),
                    icon: "pause.circle.fill"
                ),
                StorySlide(
                    title: "The Rebound Effect",
                    content: "But after the binge:\n• Original emotions return\n• PLUS guilt and shame\n• PLUS physical discomfort\n\nYou end up feeling worse.",
                    backgroundColor: Color.red,
                    icon: "arrow.down.circle.fill"
                ),
                StorySlide(
                    title: "Learning New Coping",
                    content: "Recovery involves finding healthier ways to:\n• Process emotions\n• Self-soothe\n• Tolerate discomfort\n• Ask for support",
                    backgroundColor: Color.green,
                    icon: "leaf.fill"
                ),
                StorySlide(
                    title: "Emotions Won't Destroy You",
                    content: "Feelings are temporary and survivable.\n\nYou can learn to ride them out without turning to food.",
                    backgroundColor: Color.cyan,
                    icon: "wave.3.right.circle.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Other Common Triggers",
            description: "Alcohol, free time, and hormonal factors",
            duration: "2 min",
            chapter: "Chapter 1: Understanding Binge Eating",
            iconName: "list.bullet.circle.fill",
            gradientColors: [.orange, .red],
            slides: [
                StorySlide(
                    title: "Alcohol as a Trigger",
                    content: "Drinking alcohol can trigger binges by:\n• Lowering inhibitions\n• Impairing judgment\n• Reducing self-control\n• Increasing appetite",
                    backgroundColor: Color.orange,
                    icon: "wineglass.fill"
                ),
                StorySlide(
                    title: "Unstructured Time",
                    content: "Long stretches of unplanned time are risky:\n• Boredom sets in\n• No distractions\n• Easy access to food\n• Time to ruminate",
                    backgroundColor: Color.red,
                    icon: "clock.badge.questionmark.fill"
                ),
                StorySlide(
                    title: "Feeling Fat",
                    content: "'Feeling fat' is actually a misinterpretation of other negative emotions.\n\nIt often triggers restriction, which leads to bingeing.",
                    backgroundColor: Color.brown,
                    icon: "figure.stand"
                ),
                StorySlide(
                    title: "Premenstrual Tension",
                    content: "Hormonal changes before menstruation can:\n• Increase cravings\n• Lower mood\n• Reduce impulse control\n• Trigger body dissatisfaction",
                    backgroundColor: Color.pink,
                    icon: "calendar.badge.clock"
                ),
                StorySlide(
                    title: "Know Your Triggers",
                    content: "Identifying YOUR specific triggers is crucial.\n\nKeep a journal to spot patterns and plan ahead.",
                    backgroundColor: Color.blue,
                    icon: "book.closed.fill"
                )
            ]
        ),
        
        // CHAPTER 2: Eating Disorders
        Lesson(
            title: "Understanding Bulimia Nervosa",
            description: "The three key features of bulimia",
            duration: "3 min",
            chapter: "Chapter 2: Eating Disorders",
            iconName: "heart.slash.fill",
            gradientColors: [.red, .orange],
            slides: [
                StorySlide(
                    title: "Bulimia Nervosa Defined",
                    content: "Bulimia nervosa requires three key features:\n1. Recurrent objective binges\n2. Extreme weight control behaviors\n3. Overevaluation of shape/weight",
                    backgroundColor: Color.red,
                    icon: "list.number"
                ),
                StorySlide(
                    title: "Feature 1: Binge Eating",
                    content: "Recurrent episodes of:\n• Eating large amounts\n• Feeling out of control\n• Typically at least once per week\n• Over several months",
                    backgroundColor: Color.orange,
                    icon: "1.circle.fill"
                ),
                StorySlide(
                    title: "Feature 2: Compensatory Behaviors",
                    content: "Extreme attempts to control weight:\n• Self-induced vomiting\n• Laxative misuse\n• Diuretic misuse\n• Excessive exercise\n• Severe fasting",
                    backgroundColor: Color.red.opacity(0.8),
                    icon: "2.circle.fill"
                ),
                StorySlide(
                    title: "Feature 3: Overevaluation",
                    content: "Judging self-worth almost entirely by:\n• Body weight\n• Body shape\n• Ability to control eating\n\nThis is the CORE feature.",
                    backgroundColor: Color.pink,
                    icon: "3.circle.fill"
                ),
                StorySlide(
                    title: "Body Weight",
                    content: "People with bulimia nervosa generally maintain:\n• Normal body weight\n• Or slightly above/below normal\n\nWeight varies but isn't extremely low.",
                    backgroundColor: Color.orange.opacity(0.7),
                    icon: "figure.stand"
                ),
                StorySlide(
                    title: "It's Treatable",
                    content: "Bulimia nervosa is a serious but treatable condition.\n\nRecovery is absolutely possible with proper support.",
                    backgroundColor: Color.green,
                    icon: "heart.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Understanding Anorexia Nervosa",
            description: "Low weight and intense fear of gaining weight",
            duration: "2 min",
            chapter: "Chapter 2: Eating Disorders",
            iconName: "figure.walk",
            gradientColors: [.blue, .purple],
            slides: [
                StorySlide(
                    title: "Anorexia Nervosa Defined",
                    content: "Key features:\n• Significantly low body weight (e.g., BMI below 18.5)\n• Achieved through restriction\n• Intense fear of weight gain\n• Terror of becoming fat",
                    backgroundColor: Color.blue,
                    icon: "figure.stand"
                ),
                StorySlide(
                    title: "Binge-Eating Type",
                    content: "About one-third of people with anorexia also binge.\n\nUsually on small amounts (subjective binges), but still experience loss of control.",
                    backgroundColor: Color.purple,
                    icon: "fork.knife"
                ),
                StorySlide(
                    title: "The Weight Paradox",
                    content: "Despite being underweight:\n• Fear of weight gain intensifies\n• Body image distortion worsens\n• Restriction becomes more rigid\n\nThe mind doesn't match reality.",
                    backgroundColor: Color.blue.opacity(0.8),
                    icon: "eye.trianglebadge.exclamationmark.fill"
                ),
                StorySlide(
                    title: "Medical Seriousness",
                    content: "Anorexia nervosa has the highest mortality rate of any psychiatric disorder.\n\nProfessional help is essential.",
                    backgroundColor: Color.red,
                    icon: "cross.case.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Binge Eating Disorder",
            description: "Bingeing without compensatory behaviors",
            duration: "2 min",
            chapter: "Chapter 2: Eating Disorders",
            iconName: "person.fill",
            gradientColors: [.green, .teal],
            slides: [
                StorySlide(
                    title: "Binge Eating Disorder",
                    content: "Characterized by:\n• Recurrent binge eating\n• WITHOUT extreme compensatory behaviors\n• No regular vomiting, laxatives, or excessive exercise",
                    backgroundColor: Color.green,
                    icon: "person.crop.circle.fill"
                ),
                StorySlide(
                    title: "Broader Demographics",
                    content: "Binge eating disorder affects:\n• More men than other eating disorders\n• Broader age range\n• More diverse populations\n\nIt's the most common eating disorder.",
                    backgroundColor: Color.teal,
                    icon: "person.3.fill"
                ),
                StorySlide(
                    title: "Weight Considerations",
                    content: "Often (but not always) associated with:\n• Overweight\n• Obesity\n• Weight cycling\n• History of dieting",
                    backgroundColor: Color.green.opacity(0.8),
                    icon: "chart.line.uptrend.xyaxis"
                ),
                StorySlide(
                    title: "Just as Serious",
                    content: "Binge eating disorder causes significant:\n• Psychological distress\n• Physical health problems\n• Quality of life impairment\n\nIt deserves proper treatment.",
                    backgroundColor: Color.teal.opacity(0.7),
                    icon: "heart.text.square.fill"
                )
            ]
        ),
        
        Lesson(
            title: "The Transdiagnostic View",
            description: "Why strict labels aren't always helpful",
            duration: "3 min",
            chapter: "Chapter 2: Eating Disorders",
            iconName: "arrow.triangle.swap",
            gradientColors: [.purple, .blue],
            slides: [
                StorySlide(
                    title: "Beyond Labels",
                    content: "Most eating disorder cases don't fit neatly into one category.\n\n'Mixed' or 'atypical' presentations are actually the MOST common.",
                    backgroundColor: Color.purple,
                    icon: "square.stack.3d.up.fill"
                ),
                StorySlide(
                    title: "Shared Core Features",
                    content: "All eating disorders share:\n• Overvaluation of shape/weight\n• Disturbed eating patterns\n• Body image concerns\n• Similar psychological mechanisms",
                    backgroundColor: Color.blue,
                    icon: "link.circle.fill"
                ),
                StorySlide(
                    title: "Diagnosis Migration",
                    content: "People often move between diagnoses over time:\n• Anorexia → Bulimia\n• Bulimia → Binge eating disorder\n• Back and forth\n\nThe labels shift, but the struggle continues.",
                    backgroundColor: Color.purple.opacity(0.8),
                    icon: "arrow.left.arrow.right.circle.fill"
                ),
                StorySlide(
                    title: "Transdiagnostic Treatment",
                    content: "Modern treatment approaches target:\n• The shared underlying mechanisms\n• Not just the specific diagnosis\n\nThis is often more effective.",
                    backgroundColor: Color.cyan,
                    icon: "target"
                ),
                StorySlide(
                    title: "Your Experience Matters",
                    content: "Whether you fit a textbook diagnosis or not, if you're struggling with food, weight, and body image:\n\nYou deserve help.",
                    backgroundColor: Color.green,
                    icon: "heart.fill"
                )
            ]
        ),
        
        // CHAPTER 4: Psychological Aspects
        Lesson(
            title: "Dieting: The Problem, Not the Solution",
            description: "How dieting causes binge eating",
            duration: "3 min",
            chapter: "Chapter 4: Psychological Aspects",
            iconName: "xmark.circle.fill",
            gradientColors: [.red, .orange],
            slides: [
                StorySlide(
                    title: "The Dieting Paradox",
                    content: "Dieting plays a KEY role in CAUSING binge eating.\n\nIt's not just a response to bingeing - it's often the root cause.",
                    backgroundColor: Color.red,
                    icon: "exclamationmark.triangle.fill"
                ),
                StorySlide(
                    title: "Three Forms of Dieting",
                    content: "1. Delaying eating (fasting)\n2. Restricting overall calories\n3. Avoiding specific 'forbidden' foods\n\nAll three increase binge risk.",
                    backgroundColor: Color.orange,
                    icon: "list.number"
                ),
                StorySlide(
                    title: "The Calorie Trap",
                    content: "Many restrict to:\n• 1,000-1,200 calories daily\n• Far below what the body needs\n• Creates unsustainable hunger\n• Sets up binge-restrict cycle",
                    backgroundColor: Color.red.opacity(0.8),
                    icon: "flame.fill"
                ),
                StorySlide(
                    title: "Strict vs Flexible",
                    content: "STRICT dieting involves:\n• Rigid rules\n• No exceptions\n• Any deviation = failure\n• All-or-nothing thinking\n\nThis rigidity drives binges.",
                    backgroundColor: Color.brown,
                    icon: "lock.fill"
                ),
                StorySlide(
                    title: "The Solution",
                    content: "Recovery requires:\n• STOPPING restrictive dieting\n• Eating regularly and adequately\n• Eliminating food rules\n• Building flexibility",
                    backgroundColor: Color.green,
                    icon: "leaf.fill"
                ),
                StorySlide(
                    title: "Counterintuitive Truth",
                    content: "To stop bingeing, you often need to EAT MORE, not less.\n\nThis feels scary but is essential.",
                    backgroundColor: Color.blue,
                    icon: "lightbulb.fill"
                )
            ]
        ),
        
        Lesson(
            title: "The Truth About Vomiting",
            description: "Why purging doesn't work and causes harm",
            duration: "3 min",
            chapter: "Chapter 4: Psychological Aspects",
            iconName: "drop.triangle.fill",
            gradientColors: [.red, .pink],
            slides: [
                StorySlide(
                    title: "Self-Induced Vomiting",
                    content: "Many people with bulimia use vomiting to try to 'undo' eating.\n\nBut it doesn't work the way you think.",
                    backgroundColor: Color.red,
                    icon: "xmark.circle.fill"
                ),
                StorySlide(
                    title: "Only Half Effective",
                    content: "Vomiting retrieves only about HALF the calories consumed.\n\nThe other half is still absorbed.\n\nIt's not an effective 'solution.'",
                    backgroundColor: Color.pink,
                    icon: "50.circle.fill"
                ),
                StorySlide(
                    title: "It Makes Things Worse",
                    content: "Vomiting actually ENCOURAGES larger binges by:\n• Relieving anxiety about calories\n• Reducing physical fullness\n• Creating false sense of control",
                    backgroundColor: Color.red.opacity(0.8),
                    icon: "arrow.up.circle.fill"
                ),
                StorySlide(
                    title: "Physical Damage",
                    content: "Regular vomiting causes:\n• Dental erosion (irreversible)\n• Swollen salivary glands\n• Throat damage\n• Electrolyte imbalances\n• Heart problems",
                    backgroundColor: Color.orange,
                    icon: "cross.case.fill"
                ),
                StorySlide(
                    title: "Breaking Free",
                    content: "Stopping purging is essential for recovery.\n\nYes, it's scary. But with support, it's possible.",
                    backgroundColor: Color.green,
                    icon: "heart.fill"
                ),
                StorySlide(
                    title: "You Won't Gain Weight",
                    content: "When you stop purging AND stop bingeing (by eating regularly), most people's weight stabilizes.\n\nThe fear is worse than reality.",
                    backgroundColor: Color.blue,
                    icon: "equal.circle.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Laxatives Don't Work",
            description: "The truth about laxative misuse",
            duration: "2 min",
            chapter: "Chapter 4: Psychological Aspects",
            iconName: "pills.fill",
            gradientColors: [.brown, .orange],
            slides: [
                StorySlide(
                    title: "How Laxatives Actually Work",
                    content: "Laxatives act on the LOWER intestine.\n\nBut calorie absorption happens in the UPPER intestine.\n\nThey're useless for weight control.",
                    backgroundColor: Color.brown,
                    icon: "arrow.down.circle.fill"
                ),
                StorySlide(
                    title: "Only Fluid Loss",
                    content: "Laxatives cause:\n• Temporary fluid loss\n• Dehydration\n• NOT fat loss\n\nThe 'weight loss' is water, which returns immediately.",
                    backgroundColor: Color.orange,
                    icon: "drop.fill"
                ),
                StorySlide(
                    title: "Dangerous Side Effects",
                    content: "Regular laxative misuse causes:\n• Severe dehydration\n• Electrolyte imbalances\n• Dependency (bowel stops working normally)\n• Permanent bowel damage",
                    backgroundColor: Color.red,
                    icon: "exclamationmark.triangle.fill"
                ),
                StorySlide(
                    title: "Stopping Laxatives",
                    content: "When you stop:\n• Temporary fluid retention occurs\n• Weight may increase briefly\n• This is WATER, not fat\n• It normalizes within days",
                    backgroundColor: Color.blue,
                    icon: "clock.arrow.circlepath"
                ),
                StorySlide(
                    title: "They're Not Helping",
                    content: "Laxatives don't prevent weight gain from binges.\n\nThey only create the illusion of control while damaging your body.",
                    backgroundColor: Color.green,
                    icon: "checkmark.seal.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Overevaluation: The Core Problem",
            description: "Why self-worth based on weight is destructive",
            duration: "3 min",
            chapter: "Chapter 4: Psychological Aspects",
            iconName: "scale.3d",
            gradientColors: [.purple, .pink],
            slides: [
                StorySlide(
                    title: "What is Overevaluation?",
                    content: "Judging your self-worth almost EXCLUSIVELY by:\n• Your weight\n• Your shape\n• Your ability to control eating\n\nThis is the CORE feature of eating disorders.",
                    backgroundColor: Color.purple,
                    icon: "person.crop.circle.badge.exclamationmark"
                ),
                StorySlide(
                    title: "The Narrow Lens",
                    content: "Other aspects of life become less important:\n• Relationships\n• Achievements\n• Personality\n• Talents\n\nEverything is filtered through weight/shape.",
                    backgroundColor: Color.pink,
                    icon: "eye.circle.fill"
                ),
                StorySlide(
                    title: "Why This is Destructive",
                    content: "When self-worth depends on weight:\n• Any weight gain = personal failure\n• Self-esteem becomes unstable\n• Constant anxiety about body\n• Life becomes very small",
                    backgroundColor: Color.purple.opacity(0.8),
                    icon: "exclamationmark.octagon.fill"
                ),
                StorySlide(
                    title: "The Comparison Trap",
                    content: "Overevaluation leads to:\n• Constant comparison with others\n• Never feeling 'good enough'\n• Moving goalposts (goal weight keeps dropping)\n• Impossible standards",
                    backgroundColor: Color.red,
                    icon: "arrow.down.right.circle.fill"
                ),
                StorySlide(
                    title: "Broadening Self-Worth",
                    content: "Recovery involves:\n• Identifying other sources of self-worth\n• Challenging weight-based thinking\n• Building a fuller identity\n• Valuing yourself as a whole person",
                    backgroundColor: Color.blue,
                    icon: "person.fill.checkmark"
                ),
                StorySlide(
                    title: "You Are More",
                    content: "You are so much more than:\n• A number on a scale\n• A clothing size\n• Your appearance\n\nYour worth is inherent and unchangeable.",
                    backgroundColor: Color.green,
                    icon: "heart.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Body Checking Behaviors",
            description: "How constant monitoring maintains the problem",
            duration: "2 min",
            chapter: "Chapter 4: Psychological Aspects",
            iconName: "eye.fill",
            gradientColors: [.blue, .cyan],
            slides: [
                StorySlide(
                    title: "What is Body Checking?",
                    content: "Repetitive behaviors to monitor your body:\n• Frequent weighing\n• Mirror scrutiny\n• Pinching body parts\n• Measuring body parts\n• Comparing to others",
                    backgroundColor: Color.blue,
                    icon: "eye.circle.fill"
                ),
                StorySlide(
                    title: "Why People Do It",
                    content: "Body checking feels like:\n• Staying in control\n• Preventing weight gain\n• Necessary vigilance\n\nBut it actually makes things worse.",
                    backgroundColor: Color.cyan,
                    icon: "questionmark.circle.fill"
                ),
                StorySlide(
                    title: "The Magnification Effect",
                    content: "Intense scrutiny:\n• Magnifies perceived flaws\n• Makes you see things that aren't there\n• Increases distress\n• Fuels more checking",
                    backgroundColor: Color.blue.opacity(0.8),
                    icon: "magnifyingglass.circle.fill"
                ),
                StorySlide(
                    title: "Breaking the Habit",
                    content: "Recovery involves:\n• Reducing checking frequency\n• Limiting mirror time\n• Weighing less often (or not at all)\n• Noticing urges without acting",
                    backgroundColor: Color.green,
                    icon: "hand.raised.fill"
                ),
                StorySlide(
                    title: "Freedom From Checking",
                    content: "Less checking = less anxiety.\n\nYour body doesn't change that quickly. Constant monitoring only increases distress.",
                    backgroundColor: Color.purple,
                    icon: "sparkles"
                )
            ]
        ),
        
        Lesson(
            title: "The 'Feeling Fat' Phenomenon",
            description: "Understanding this misleading sensation",
            duration: "3 min",
            chapter: "Chapter 4: Psychological Aspects",
            iconName: "cloud.fill",
            gradientColors: [.gray, .blue],
            slides: [
                StorySlide(
                    title: "What is 'Feeling Fat'?",
                    content: "'Feeling fat' is a fluctuating sensation that comes and goes throughout the day.\n\nBut fat doesn't change that quickly - so what's really happening?",
                    backgroundColor: Color.gray,
                    icon: "questionmark.bubble.fill"
                ),
                StorySlide(
                    title: "It's Not About Fat",
                    content: "'Feeling fat' is actually:\n• Mislabeling other emotions\n• A way to explain discomfort\n• Easier than identifying real feelings\n\nIt's emotional, not physical.",
                    backgroundColor: Color.blue,
                    icon: "brain.head.profile"
                ),
                StorySlide(
                    title: "What You're Really Feeling",
                    content: "When you 'feel fat,' you might actually be:\n• Bored\n• Anxious\n• Lonely\n• Sad\n• Angry\n• Overwhelmed",
                    backgroundColor: Color.purple,
                    icon: "heart.circle.fill"
                ),
                StorySlide(
                    title: "The Trigger Effect",
                    content: "'Feeling fat' often triggers:\n• Restriction\n• Body checking\n• Negative thoughts\n• Sometimes binges\n\nIt perpetuates the cycle.",
                    backgroundColor: Color.red,
                    icon: "arrow.triangle.2.circlepath"
                ),
                StorySlide(
                    title: "Decoding the Feeling",
                    content: "When you 'feel fat,' pause and ask:\n'What am I REALLY feeling right now?'\n\nName the actual emotion.",
                    backgroundColor: Color.cyan,
                    icon: "text.bubble.fill"
                ),
                StorySlide(
                    title: "Address the Real Issue",
                    content: "Once you identify the real emotion, you can address it appropriately.\n\nRestricting food won't fix loneliness or boredom.",
                    backgroundColor: Color.green,
                    icon: "checkmark.circle.fill"
                )
            ]
        ),
        
        // CHAPTER 5: Physical Aspects
        Lesson(
            title: "Weight Fluctuation is Normal",
            description: "Understanding daily weight changes",
            duration: "2 min",
            chapter: "Chapter 5: Physical Health",
            iconName: "chart.line.uptrend.xyaxis",
            gradientColors: [.green, .blue],
            slides: [
                StorySlide(
                    title: "Daily Weight Changes",
                    content: "Your weight naturally fluctuates:\n• 1-3 pounds daily\n• Sometimes more\n• This is NORMAL\n• It's not fat gain/loss",
                    backgroundColor: Color.green,
                    icon: "arrow.up.arrow.down.circle.fill"
                ),
                StorySlide(
                    title: "What Causes Fluctuations?",
                    content: "Daily weight changes are due to:\n• Hydration levels\n• Food in digestive system\n• Sodium intake\n• Hormonal changes\n• Bathroom habits",
                    backgroundColor: Color.blue,
                    icon: "drop.fill"
                ),
                StorySlide(
                    title: "Not Body Fat",
                    content: "Body fat doesn't change that quickly.\n\nTo gain 1 pound of fat requires eating 3,500 EXTRA calories.\n\nDaily changes are water and food weight.",
                    backgroundColor: Color.cyan,
                    icon: "info.circle.fill"
                ),
                StorySlide(
                    title: "Stop Daily Weighing",
                    content: "Frequent weighing:\n• Causes unnecessary anxiety\n• Misinterprets normal fluctuations\n• Triggers restriction or binges\n\nWeigh less often, or not at all.",
                    backgroundColor: Color.purple,
                    icon: "scale.3d"
                ),
                StorySlide(
                    title: "Trust the Process",
                    content: "Your body finds its natural weight when you:\n• Eat regularly\n• Stop restricting\n• Stop bingeing\n\nDaily numbers don't tell the story.",
                    backgroundColor: Color.green,
                    icon: "leaf.fill"
                )
            ]
        ),
        
        Lesson(
            title: "The Physical Effects of Bingeing",
            description: "Understanding what happens to your body",
            duration: "2 min",
            chapter: "Chapter 5: Physical Health",
            iconName: "heart.text.square.fill",
            gradientColors: [.red, .orange],
            slides: [
                StorySlide(
                    title: "Immediate Physical Effects",
                    content: "During and after a binge:\n• Extreme fullness\n• Abdominal pain\n• Breathlessness\n• Nausea\n• Fatigue",
                    backgroundColor: Color.red,
                    icon: "figure.stand"
                ),
                StorySlide(
                    title: "Rare but Serious",
                    content: "In extreme cases, bingeing can cause:\n• Gastric rupture (stomach bursting)\n• This is rare but life-threatening\n\nSeek medical help for severe pain.",
                    backgroundColor: Color.orange,
                    icon: "exclamationmark.triangle.fill"
                ),
                StorySlide(
                    title: "Weight Considerations",
                    content: "Weight varies by disorder:\n• Bulimia: Usually normal weight (due to dieting between binges)\n• Binge eating disorder: Often overweight\n\nBut not always - everyone is different.",
                    backgroundColor: Color.brown,
                    icon: "figure.arms.open"
                ),
                StorySlide(
                    title: "Physical Recovery",
                    content: "When you stop bingeing:\n• Digestive system normalizes\n• Energy levels improve\n• Physical discomfort decreases\n• Body finds its natural rhythm",
                    backgroundColor: Color.green,
                    icon: "heart.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Effects of Vomiting on Your Body",
            description: "The serious physical consequences of purging",
            duration: "3 min",
            chapter: "Chapter 5: Physical Health",
            iconName: "cross.case.fill",
            gradientColors: [.red, .pink],
            slides: [
                StorySlide(
                    title: "Dental Damage",
                    content: "Stomach acid erodes tooth enamel:\n• Irreversible damage\n• Increased cavities\n• Tooth sensitivity\n• Discoloration\n\nDentists can often tell.",
                    backgroundColor: Color.red,
                    icon: "mouth.fill"
                ),
                StorySlide(
                    title: "Salivary Gland Swelling",
                    content: "Repeated vomiting causes:\n• Swollen cheeks ('chipmunk cheeks')\n• Parotid gland enlargement\n• Visible facial changes\n\nThis can take months to resolve.",
                    backgroundColor: Color.pink,
                    icon: "face.smiling.fill"
                ),
                StorySlide(
                    title: "Throat Damage",
                    content: "Chronic vomiting causes:\n• Sore throat\n• Hoarseness\n• Difficulty swallowing\n• Esophageal tears (rare but serious)",
                    backgroundColor: Color.orange,
                    icon: "waveform.path"
                ),
                StorySlide(
                    title: "Electrolyte Imbalances",
                    content: "Vomiting depletes:\n• Potassium (hypokalemia)\n• Sodium\n• Chloride\n\nThis is the most dangerous effect.",
                    backgroundColor: Color.red.opacity(0.8),
                    icon: "drop.triangle.fill"
                ),
                StorySlide(
                    title: "Heart Problems",
                    content: "Low potassium can cause:\n• Irregular heartbeat\n• Heart palpitations\n• Cardiac arrest (in severe cases)\n\nThis can be life-threatening.",
                    backgroundColor: Color.red,
                    icon: "heart.slash.fill"
                ),
                StorySlide(
                    title: "Your Body Can Heal",
                    content: "When you stop purging:\n• Electrolytes normalize\n• Swelling reduces\n• Heart rhythm stabilizes\n\nYour body is resilient and can recover.",
                    backgroundColor: Color.green,
                    icon: "heart.fill"
                )
            ]
        ),
        
        // CHAPTER 6: Causes
        Lesson(
            title: "Why Eating Disorders Develop",
            description: "Understanding the multiple factors involved",
            duration: "3 min",
            chapter: "Chapter 6: Understanding Causes",
            iconName: "puzzlepiece.fill",
            gradientColors: [.purple, .blue],
            slides: [
                StorySlide(
                    title: "Development vs Maintenance",
                    content: "Important distinction:\n• WHY it starts (developmental factors)\n• WHY it continues (maintaining factors)\n\nThese are often different.",
                    backgroundColor: Color.purple,
                    icon: "arrow.triangle.branch"
                ),
                StorySlide(
                    title: "No Single Cause",
                    content: "Eating disorders develop from multiple factors:\n• Social/cultural\n• Biological/genetic\n• Psychological\n• Environmental\n\nIt's never just one thing.",
                    backgroundColor: Color.blue,
                    icon: "square.stack.3d.up.fill"
                ),
                StorySlide(
                    title: "It's Not Your Fault",
                    content: "You didn't choose this.\n\nEating disorders result from complex interactions of factors beyond your control.",
                    backgroundColor: Color.cyan,
                    icon: "hand.thumbsup.fill"
                ),
                StorySlide(
                    title: "But You Can Recover",
                    content: "While you didn't cause it, you CAN:\n• Learn what maintains it\n• Change those maintaining factors\n• Build recovery skills\n• Get better",
                    backgroundColor: Color.green,
                    icon: "arrow.up.right.circle.fill"
                )
            ]
        ),
        
        Lesson(
            title: "Cultural Pressure to Be Thin",
            description: "How society contributes to eating disorders",
            duration: "2 min",
            chapter: "Chapter 6: Understanding Causes",
            iconName: "photo.on.rectangle.angled",
            gradientColors: [.pink, .purple],
            slides: [
                StorySlide(
                    title: "The Thin Ideal",
                    content: "Western culture promotes:\n• Unrealistic thinness\n• Photoshopped images\n• Diet culture\n• Weight-based worth\n\nThis creates fertile ground for eating disorders.",
                    backgroundColor: Color.pink,
                    icon: "photo.fill"
                ),
                StorySlide(
                    title: "Fashion and Media",
                    content: "Fashion models and media images:\n• Represent less than 5% of population\n• Are often digitally altered\n• Set impossible standards\n• Normalize extreme thinness",
                    backgroundColor: Color.purple,
                    icon: "sparkles"
                ),
                StorySlide(
                    title: "Global Spread",
                    content: "Eating disorders are increasing in:\n• Asian countries\n• Arab countries\n• Anywhere Western media reaches\n\nIt's a cultural contagion.",
                    backgroundColor: Color.blue,
                    icon: "globe"
                ),
                StorySlide(
                    title: "Resisting the Message",
                    content: "Recovery involves:\n• Questioning cultural messages\n• Diversifying your media\n• Following body-positive accounts\n• Rejecting diet culture",
                    backgroundColor: Color.green,
                    icon: "hand.raised.fill"
                )
            ]
        ),
        
        Lesson(
            title: "The Perpetuating Cycle",
            description: "How the problem maintains itself",
            duration: "3 min",
            chapter: "Chapter 6: Understanding Causes",
            iconName: "arrow.triangle.2.circlepath",
            gradientColors: [.red, .orange],
            slides: [
                StorySlide(
                    title: "The Vicious Cycle",
                    content: "Once started, the problem maintains itself through a self-perpetuating cycle.\n\nUnderstanding this cycle is key to breaking it.",
                    backgroundColor: Color.red,
                    icon: "arrow.triangle.2.circlepath.circle.fill"
                ),
                StorySlide(
                    title: "Step 1: Strict Dieting",
                    content: "Rigid food rules and restriction create:\n• Physical hunger\n• Psychological deprivation\n• Obsessive food thoughts\n• Increased cravings",
                    backgroundColor: Color.orange,
                    icon: "1.circle.fill"
                ),
                StorySlide(
                    title: "Step 2: Binge Eating",
                    content: "The restriction becomes unsustainable:\n• Dam bursts\n• Binge occurs\n• Loss of control\n• Eating forbidden foods",
                    backgroundColor: Color.red.opacity(0.8),
                    icon: "2.circle.fill"
                ),
                StorySlide(
                    title: "Step 3: Compensatory Behaviors",
                    content: "To 'undo' the binge:\n• Vomiting\n• Laxatives\n• Excessive exercise\n• Fasting\n\nThese provide temporary relief.",
                    backgroundColor: Color.pink,
                    icon: "3.circle.fill"
                ),
                StorySlide(
                    title: "Step 4: Adverse Mood",
                    content: "After the episode:\n• Guilt and shame\n• Self-criticism\n• Feeling out of control\n• Determination to 'do better'",
                    backgroundColor: Color.purple,
                    icon: "4.circle.fill"
                ),
                StorySlide(
                    title: "Back to Step 1",
                    content: "The adverse mood leads to:\n• More strict dieting\n• Tighter rules\n• Greater restriction\n\nThe cycle continues, often worsening.",
                    backgroundColor: Color.red,
                    icon: "arrow.clockwise.circle.fill"
                ),
                StorySlide(
                    title: "Breaking the Cycle",
                    content: "To break free, you must interrupt the cycle at multiple points:\n• Stop restricting\n• Address emotions differently\n• Stop compensatory behaviors",
                    backgroundColor: Color.green,
                    icon: "xmark.circle.fill"
                )
            ]
        ),
        
        // CHAPTER 7: Addiction Model
        Lesson(
            title: "Is Binge Eating an Addiction?",
            description: "Examining the addiction model critically",
            duration: "3 min",
            chapter: "Chapter 7: Addiction & Recovery",
            iconName: "questionmark.circle.fill",
            gradientColors: [.orange, .red],
            slides: [
                StorySlide(
                    title: "The Addiction Model",
                    content: "Some claim binge eating is:\n• A biological addiction\n• To 'toxic' foods (sugar, carbs)\n• Requiring abstinence\n\nBut is this accurate?",
                    backgroundColor: Color.orange,
                    icon: "pills.fill"
                ),
                StorySlide(
                    title: "Problem 1: Food Choice",
                    content: "Unlike drug addicts who seek ONE substance, binge eaters don't binge on one 'addictive' food.\n\nThey binge on whatever they're trying to AVOID.",
                    backgroundColor: Color.red,
                    icon: "fork.knife"
                ),
                StorySlide(
                    title: "Problem 2: The Drive to Avoid",
                    content: "Addicts SEEK their substance.\n\nBinge eaters have a strong drive to AVOID food (dieting).\n\nThis avoidance actually DRIVES the behavior.",
                    backgroundColor: Color.orange.opacity(0.8),
                    icon: "hand.raised.slash.fill"
                ),
                StorySlide(
                    title: "The Restriction Connection",
                    content: "Research shows:\n• Bingeing is driven by RESTRICTION\n• Not by food's addictive properties\n• Any food can be binged on if it's forbidden",
                    backgroundColor: Color.blue,
                    icon: "chart.bar.fill"
                ),
                StorySlide(
                    title: "Why This Matters",
                    content: "If it's addiction:\n→ Abstinence is the answer\n\nIf it's restriction-driven:\n→ STOPPING restriction is the answer\n\nThe treatment is opposite.",
                    backgroundColor: Color.purple,
                    icon: "arrow.left.arrow.right"
                ),
                StorySlide(
                    title: "The Evidence-Based View",
                    content: "Current research supports:\n• Binge eating is NOT addiction\n• It's driven by restriction and emotions\n• Treatment involves NORMALIZING eating\n• Not eliminating foods",
                    backgroundColor: Color.green,
                    icon: "checkmark.seal.fill"
                ),
                StorySlide(
                    title: "Freedom From Food Rules",
                    content: "Recovery means:\n• No forbidden foods\n• No abstinence required\n• Learning to eat all foods normally\n• True food freedom",
                    backgroundColor: Color.cyan,
                    icon: "sparkles"
                )
            ]
        )
    ]
    
    // Helper function to get lessons by chapter
    static func getLessonsByChapter() -> [String: [Lesson]] {
        Dictionary(grouping: allLessons, by: { $0.chapter })
    }
}

