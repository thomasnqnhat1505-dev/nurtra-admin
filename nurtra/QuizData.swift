//
//  QuizData.swift
//  nurtra
//
//  Created by AI Assistant on 11/26/25.
//

import SwiftUI

struct QuizQuestion: Identifiable {
    let id = UUID()
    let question: String
    let options: [String]
    let correctAnswerIndex: Int
    let explanation: String
}

struct Quiz: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let questions: [QuizQuestion]
    let iconName: String
    let gradientColors: [Color]
}

struct QuizData {
    // Quiz 1: After lessons 1-3 (What is Binge Eating, Feelings, Speed of Eating)
    static let quiz1 = Quiz(
        title: "Understanding Binge Eating - Quiz",
        description: "Test your knowledge from the first 3 lessons",
        questions: [
            QuizQuestion(
                question: "What are the two core features that define a binge?",
                options: [
                    "Eating quickly and feeling guilty afterward",
                    "Excessive amount eaten and loss of control",
                    "Eating alone and hiding food wrappers",
                    "Eating forbidden foods and compensating later"
                ],
                correctAnswerIndex: 1,
                explanation: "The two core features are: the amount eaten is viewed as excessive, and there is a distinct sense of loss of control at the time."
            ),
            QuizQuestion(
                question: "How do the feelings typically change during a binge episode?",
                options: [
                    "Start negative, become positive",
                    "Remain consistently negative throughout",
                    "Start with pleasure or relief, quickly turn to disgust",
                    "Remain neutral with no emotional change"
                ],
                correctAnswerIndex: 2,
                explanation: "Episodes may start with pleasurable feelings or relief, but these are quickly replaced by disgust and revulsion."
            ),
            QuizQuestion(
                question: "Why is food typically consumed rapidly during a binge?",
                options: [
                    "To enjoy the taste more fully",
                    "To minimize awareness and get it over with quickly",
                    "Because of extreme physical hunger",
                    "To maximize calorie absorption"
                ],
                correctAnswerIndex: 1,
                explanation: "The speed serves to minimize awareness of what's happening and get it over with quickly - it's a dissociative response."
            ),
            QuizQuestion(
                question: "What best describes the eating pattern during a binge?",
                options: [
                    "Slow, mindful, and deliberate",
                    "Rapid, mechanical, and barely chewed",
                    "Normal speed with careful attention",
                    "Varies greatly from person to person"
                ],
                correctAnswerIndex: 1,
                explanation: "Food is typically consumed rapidly, often mechanically, and barely chewed during a binge episode."
            ),
            QuizQuestion(
                question: "What is the most important takeaway about binge eating?",
                options: [
                    "It's a sign of weakness",
                    "It's different from everyday overeating and involves loss of control",
                    "It only happens to certain types of people",
                    "It can be cured with more willpower"
                ],
                correctAnswerIndex: 1,
                explanation: "Binge eating is different from everyday overindulgence - it involves a specific psychological experience of losing control, not just eating a large meal."
            )
        ],
        iconName: "checkmark.seal.fill",
        gradientColors: [.blue, .purple]
    )
    
    // Quiz 2: After lessons 4-6 (Agitation, Trance, Secrecy)
    static let quiz2 = Quiz(
        title: "Binge Behaviors - Quiz",
        description: "Test your knowledge from lessons 4-6",
        questions: [
            QuizQuestion(
                question: "What physical behaviors might someone show during a binge?",
                options: [
                    "Sitting calmly and eating slowly",
                    "Pacing, restlessness, and desperation to find food",
                    "Exercising while eating",
                    "Sleeping or resting"
                ],
                correctAnswerIndex: 1,
                explanation: "During a binge, people may pace around, feel restless, and show desperation to find food - this agitation is driven by psychological need."
            ),
            QuizQuestion(
                question: "What is the 'trance-like state' during binges?",
                options: [
                    "A form of meditation",
                    "Altered consciousness where behavior feels automatic",
                    "A state of heightened awareness",
                    "A sign of physical illness"
                ],
                correctAnswerIndex: 1,
                explanation: "Many describe a 'trance-like' state where behavior feels automatic - the mind dissociates to protect itself from shame and guilt."
            ),
            QuizQuestion(
                question: "Why do binges almost always occur in secret?",
                options: [
                    "To save money on food",
                    "Because of deep shame and fear of judgment",
                    "To avoid sharing food with others",
                    "Because binge foods are expensive"
                ],
                correctAnswerIndex: 1,
                explanation: "Secrecy is driven by deep shame, fear of judgment, and believing others wouldn't understand."
            ),
            QuizQuestion(
                question: "What is the most important message about secretive binge behaviors?",
                options: [
                    "They should be kept private forever",
                    "They indicate moral weakness",
                    "Sharing with someone safe can be healing",
                    "They will go away on their own"
                ],
                correctAnswerIndex: 2,
                explanation: "Breaking the silence and sharing your struggle with someone safe can be incredibly healing. You deserve support, not judgment."
            )
        ],
        iconName: "eye.circle.fill",
        gradientColors: [.purple, .indigo]
    )
    
    // Quiz 3: After lessons 7-9 (Loss of Control, Frequency, Foods)
    static let quiz3 = Quiz(
        title: "Control and Patterns - Quiz",
        description: "Test your knowledge from lessons 7-9",
        questions: [
            QuizQuestion(
                question: "What is THE defining feature of binge eating?",
                options: [
                    "Eating large amounts of food",
                    "Loss of control",
                    "Eating forbidden foods",
                    "Feeling guilty afterward"
                ],
                correctAnswerIndex: 1,
                explanation: "Loss of control is THE defining feature that separates binge eating from simply overeating."
            ),
            QuizQuestion(
                question: "What matters more than binge frequency for diagnosis?",
                options: [
                    "The exact number of calories consumed",
                    "The time of day binges occur",
                    "Impact on quality of life and level of distress",
                    "Whether you vomit afterward"
                ],
                correctAnswerIndex: 2,
                explanation: "Clinicians focus more on impact on quality of life, level of distress, and functional impairment - not just strict numbers."
            ),
            QuizQuestion(
                question: "What foods are typically binged on?",
                options: [
                    "Only carbohydrates",
                    "Only sugary foods",
                    "Foods you're trying to avoid (forbidden foods)",
                    "Only protein-rich foods"
                ],
                correctAnswerIndex: 2,
                explanation: "Binges typically consist of foods you're trying to AVOID - your 'forbidden foods' that you've labeled as 'bad' or 'off-limits'."
            ),
            QuizQuestion(
                question: "Is 'carbohydrate craving' a real cause of binges?",
                options: [
                    "Yes, it's the main cause",
                    "No, it's a myth - binges are high in both fat and sugar",
                    "Yes, but only for some people",
                    "Yes, but only at night"
                ],
                correctAnswerIndex: 1,
                explanation: "'Carbohydrate craving' is a myth. Binges are usually high in BOTH fat and sugar - it's not about one nutrient type."
            )
        ],
        iconName: "hand.raised.slash.fill",
        gradientColors: [.red, .pink]
    )
    
    // Quiz 4: After lessons 10-12 (Size, Hunger Trigger, Rule Breaking)
    static let quiz4 = Quiz(
        title: "Triggers and Amounts - Quiz",
        description: "Test your knowledge from lessons 10-12",
        questions: [
            QuizQuestion(
                question: "What is an 'objective binge' in terms of calories?",
                options: [
                    "500-700 calories",
                    "1,000-2,000 calories on average",
                    "3,000-4,000 calories always",
                    "Any amount that feels like too much"
                ],
                correctAnswerIndex: 1,
                explanation: "An average objective binge contains 1,000 to 2,000 calories, though some are much larger."
            ),
            QuizQuestion(
                question: "What is a 'subjective binge'?",
                options: [
                    "A binge that only happens in your imagination",
                    "When the amount is small but you feel out of control",
                    "A binge that others don't notice",
                    "A binge that doesn't cause weight gain"
                ],
                correctAnswerIndex: 1,
                explanation: "Subjective binges occur when the amount is actually small, but you still feel out of control and experience distress."
            ),
            QuizQuestion(
                question: "How does undereating lead to binge eating?",
                options: [
                    "It doesn't - they're unrelated",
                    "It slows metabolism only",
                    "It creates physiological pressure that eventually 'bursts'",
                    "It only affects mood, not eating"
                ],
                correctAnswerIndex: 2,
                explanation: "Undereating and strict rules create physiological pressure. Eventually, the 'dam bursts' - leading to a binge."
            ),
            QuizQuestion(
                question: "What is 'all-or-nothing thinking' in relation to binges?",
                options: [
                    "Eating everything or eating nothing",
                    "Breaking a rule leads to 'I've blown it, might as well continue'",
                    "Only eating foods you love or hate",
                    "Exercising intensely or not at all"
                ],
                correctAnswerIndex: 1,
                explanation: "Breaking a strict dietary rule triggers 'all-or-nothing' thinking: 'I ate one cookie, so I've already blown it. I might as well eat the whole box.'"
            )
        ],
        iconName: "chart.bar.fill",
        gradientColors: [.green, .mint]
    )
    
    // Quiz 5: After lessons 13-15 (Emotions, Other Triggers, Bulimia)
    static let quiz5 = Quiz(
        title: "Emotional Triggers & Disorders - Quiz",
        description: "Test your knowledge from lessons 13-15",
        questions: [
            QuizQuestion(
                question: "Which emotions are powerful binge triggers?",
                options: [
                    "Only happiness and excitement",
                    "Depression, anxiety, boredom, loneliness",
                    "Only anger",
                    "Emotions don't trigger binges"
                ],
                correctAnswerIndex: 1,
                explanation: "Adverse moods like depression, tension, boredom, loneliness, and anger are among the most powerful triggers."
            ),
            QuizQuestion(
                question: "Why can alcohol trigger binges?",
                options: [
                    "It increases hunger hormones only",
                    "It lowers inhibitions and impairs judgment",
                    "It causes dehydration",
                    "It doesn't trigger binges"
                ],
                correctAnswerIndex: 1,
                explanation: "Alcohol can trigger binges by lowering inhibitions, impairing judgment, reducing self-control, and increasing appetite."
            ),
            QuizQuestion(
                question: "What are the three key features of bulimia nervosa?",
                options: [
                    "Bingeing, purging, and low weight",
                    "Bingeing, extreme weight control, and overevaluation of shape/weight",
                    "Restricting, exercising, and body checking",
                    "Vomiting, laxatives, and fasting"
                ],
                correctAnswerIndex: 1,
                explanation: "Bulimia requires: recurrent objective binges, extreme weight control behaviors, and overevaluation of shape/weight (the core feature)."
            ),
            QuizQuestion(
                question: "What is 'overevaluation' in eating disorders?",
                options: [
                    "Thinking you're better than others",
                    "Judging self-worth almost entirely by weight and shape",
                    "Overestimating calorie content",
                    "Believing you eat more than you do"
                ],
                correctAnswerIndex: 1,
                explanation: "Overevaluation means judging your self-worth almost exclusively by your weight, shape, and ability to control eating - this is the CORE feature."
            )
        ],
        iconName: "heart.circle.fill",
        gradientColors: [.blue, .purple]
    )
    
    // Quiz 6: After lessons 16-18 (Anorexia, BED, Transdiagnostic)
    static let quiz6 = Quiz(
        title: "Eating Disorders Types - Quiz",
        description: "Test your knowledge from lessons 16-18",
        questions: [
            QuizQuestion(
                question: "What distinguishes anorexia nervosa from other eating disorders?",
                options: [
                    "Only the amount of bingeing",
                    "Significantly low body weight and intense fear of weight gain",
                    "Only the type of compensatory behaviors",
                    "The frequency of eating"
                ],
                correctAnswerIndex: 1,
                explanation: "Anorexia nervosa is defined by significantly low body weight (e.g., BMI below 18.5) achieved through restriction, and intense fear of weight gain."
            ),
            QuizQuestion(
                question: "What is the key difference between bulimia and binge eating disorder?",
                options: [
                    "The amount of food consumed",
                    "The frequency of binges",
                    "BED has no extreme compensatory behaviors like vomiting",
                    "BED only affects women"
                ],
                correctAnswerIndex: 2,
                explanation: "Binge eating disorder involves recurrent binge eating WITHOUT extreme compensatory behaviors like vomiting, laxatives, or excessive exercise."
            ),
            QuizQuestion(
                question: "Why is the 'transdiagnostic' view helpful?",
                options: [
                    "It eliminates all diagnostic categories",
                    "It recognizes shared mechanisms across eating disorders",
                    "It makes diagnosis easier",
                    "It focuses only on weight"
                ],
                correctAnswerIndex: 1,
                explanation: "The transdiagnostic view recognizes that eating disorders share core features and maintaining mechanisms, making treatment more effective."
            ),
            QuizQuestion(
                question: "What is most common in eating disorder presentations?",
                options: [
                    "Pure anorexia nervosa",
                    "Pure bulimia nervosa",
                    "Mixed or atypical presentations",
                    "Pure binge eating disorder"
                ],
                correctAnswerIndex: 2,
                explanation: "Most eating disorder cases don't fit neatly into one category. 'Mixed' or 'atypical' presentations are actually the MOST common."
            )
        ],
        iconName: "arrow.triangle.swap",
        gradientColors: [.purple, .blue]
    )
    
    // Quiz 7: After lessons 19-21 (Dieting, Vomiting, Laxatives)
    static let quiz7 = Quiz(
        title: "Dieting & Compensatory Behaviors - Quiz",
        description: "Test your knowledge from lessons 19-21",
        questions: [
            QuizQuestion(
                question: "What role does dieting play in binge eating?",
                options: [
                    "It helps prevent binges",
                    "It's unrelated to binges",
                    "It's a key CAUSE of binge eating, not just a response",
                    "It only matters for weight loss"
                ],
                correctAnswerIndex: 2,
                explanation: "Dieting plays a KEY role in CAUSING binge eating - it's not just a response to bingeing, it's often the root cause."
            ),
            QuizQuestion(
                question: "How effective is vomiting at removing calories?",
                options: [
                    "100% effective",
                    "About 75% effective",
                    "Only about 50% effective",
                    "0% effective"
                ],
                correctAnswerIndex: 2,
                explanation: "Vomiting retrieves only about HALF the calories consumed. The other half is still absorbed. It's not an effective 'solution.'"
            ),
            QuizQuestion(
                question: "Why don't laxatives work for weight control?",
                options: [
                    "They're too expensive",
                    "They act on the lower intestine, but calories absorb in the upper intestine",
                    "They only work for some people",
                    "They work but are dangerous"
                ],
                correctAnswerIndex: 1,
                explanation: "Laxatives act on the LOWER intestine, but calorie absorption happens in the UPPER intestine. They only cause temporary fluid loss."
            ),
            QuizQuestion(
                question: "What is the counterintuitive truth about stopping binges?",
                options: [
                    "You need to restrict more",
                    "You need to exercise more",
                    "You often need to EAT MORE, not less",
                    "You need more willpower"
                ],
                correctAnswerIndex: 2,
                explanation: "To stop bingeing, you often need to EAT MORE, not less. This feels scary but is essential for breaking the restriction-binge cycle."
            )
        ],
        iconName: "xmark.circle.fill",
        gradientColors: [.red, .orange]
    )
    
    // Quiz 8: After lessons 22-24 (Overevaluation, Body Checking, Feeling Fat)
    static let quiz8 = Quiz(
        title: "Body Image & Self-Worth - Quiz",
        description: "Test your knowledge from lessons 22-24",
        questions: [
            QuizQuestion(
                question: "Why is overevaluation destructive?",
                options: [
                    "It makes you exercise too much",
                    "It makes self-esteem unstable and dependent on weight",
                    "It causes you to eat more",
                    "It's not actually destructive"
                ],
                correctAnswerIndex: 1,
                explanation: "When self-worth depends on weight, any weight gain equals personal failure, self-esteem becomes unstable, and life becomes very small."
            ),
            QuizQuestion(
                question: "What is body checking?",
                options: [
                    "Medical examinations",
                    "Repetitive behaviors to monitor your body (weighing, mirror scrutiny)",
                    "Checking for illness",
                    "Measuring food portions"
                ],
                correctAnswerIndex: 1,
                explanation: "Body checking includes repetitive behaviors like frequent weighing, mirror scrutiny, pinching body parts, and comparing to others."
            ),
            QuizQuestion(
                question: "How does body checking affect you?",
                options: [
                    "It helps maintain control",
                    "It magnifies perceived flaws and increases distress",
                    "It improves body image",
                    "It has no effect"
                ],
                correctAnswerIndex: 1,
                explanation: "Intense scrutiny magnifies perceived flaws, makes you see things that aren't there, increases distress, and fuels more checking."
            ),
            QuizQuestion(
                question: "What does 'feeling fat' really mean?",
                options: [
                    "You've gained weight",
                    "You're mislabeling other emotions as physical fatness",
                    "You need to diet",
                    "Your clothes are too tight"
                ],
                correctAnswerIndex: 1,
                explanation: "'Feeling fat' is mislabeling other emotions (boredom, anxiety, loneliness) as physical fatness. It's emotional, not physical."
            )
        ],
        iconName: "person.crop.circle.badge.questionmark",
        gradientColors: [.purple, .pink]
    )
    
    // Quiz 9: After lessons 25-27 (Weight Fluctuation, Physical Effects, Vomiting Effects)
    static let quiz9 = Quiz(
        title: "Physical Health Facts - Quiz",
        description: "Test your knowledge from lessons 25-27",
        questions: [
            QuizQuestion(
                question: "How much does weight naturally fluctuate daily?",
                options: [
                    "0 pounds - weight is stable",
                    "1-3 pounds due to hydration and food",
                    "5-7 pounds",
                    "10+ pounds"
                ],
                correctAnswerIndex: 1,
                explanation: "Weight naturally fluctuates 1-3 pounds daily (sometimes more) due to hydration, food in digestive system, and hormones - not body fat."
            ),
            QuizQuestion(
                question: "What causes the most dangerous physical effects of vomiting?",
                options: [
                    "Dental damage",
                    "Throat soreness",
                    "Electrolyte imbalances affecting the heart",
                    "Swollen cheeks"
                ],
                correctAnswerIndex: 2,
                explanation: "Electrolyte imbalances (especially low potassium) can cause irregular heartbeat and cardiac arrest - this is the most dangerous effect."
            ),
            QuizQuestion(
                question: "What happens to your body when you stop purging?",
                options: [
                    "Immediate weight gain that doesn't stop",
                    "Electrolytes normalize, swelling reduces, body heals",
                    "Nothing changes",
                    "Metabolism stops working"
                ],
                correctAnswerIndex: 1,
                explanation: "When you stop purging, electrolytes normalize, swelling reduces, heart rhythm stabilizes - your body is resilient and can recover."
            ),
            QuizQuestion(
                question: "What is the truth about daily weighing?",
                options: [
                    "It's necessary for health",
                    "It helps prevent weight gain",
                    "It causes unnecessary anxiety by misinterpreting normal fluctuations",
                    "Everyone should do it"
                ],
                correctAnswerIndex: 2,
                explanation: "Frequent weighing causes unnecessary anxiety, misinterprets normal fluctuations, and can trigger restriction or binges."
            )
        ],
        iconName: "heart.text.square.fill",
        gradientColors: [.red, .pink]
    )
    
    // Quiz 10: After lessons 28-30 (Why Develop, Cultural Pressure, Perpetuating Cycle)
    static let quiz10 = Quiz(
        title: "Causes & Maintenance - Quiz",
        description: "Test your knowledge from lessons 28-30",
        questions: [
            QuizQuestion(
                question: "What's the difference between developmental and maintaining factors?",
                options: [
                    "They're the same thing",
                    "Developmental = why it starts, Maintaining = why it continues",
                    "Developmental is genetic, maintaining is environmental",
                    "There is no difference"
                ],
                correctAnswerIndex: 1,
                explanation: "Developmental factors explain why the problem starts, while maintaining factors explain why it persists - they're often different."
            ),
            QuizQuestion(
                question: "How does cultural pressure contribute to eating disorders?",
                options: [
                    "It doesn't - eating disorders are purely biological",
                    "It promotes unrealistic thinness and weight-based worth",
                    "It only affects teenagers",
                    "It only affects Western countries"
                ],
                correctAnswerIndex: 1,
                explanation: "Western culture promotes unrealistic thinness, photoshopped images, and weight-based worth - creating fertile ground for eating disorders."
            ),
            QuizQuestion(
                question: "What drives the perpetuating cycle of binge eating?",
                options: [
                    "Lack of willpower",
                    "Food addiction",
                    "Strict dieting → bingeing → compensating → guilt → more dieting",
                    "Genetic factors only"
                ],
                correctAnswerIndex: 2,
                explanation: "The vicious cycle: strict dieting creates pressure → binge occurs → compensatory behaviors → adverse mood → more strict dieting."
            ),
            QuizQuestion(
                question: "What is essential for breaking the binge-restrict cycle?",
                options: [
                    "More restriction",
                    "More willpower",
                    "Interrupting the cycle at multiple points (stop restricting, address emotions, stop compensating)",
                    "Just waiting it out"
                ],
                correctAnswerIndex: 2,
                explanation: "To break free, you must interrupt the cycle at multiple points: stop restricting, address emotions differently, and stop compensatory behaviors."
            )
        ],
        iconName: "arrow.triangle.2.circlepath",
        gradientColors: [.orange, .red]
    )
    
    // Quiz 11: After lesson 31 (Is Binge Eating an Addiction) - Final quiz
    static let quiz11 = Quiz(
        title: "Addiction & Recovery - Final Quiz",
        description: "Test your knowledge from the final lesson",
        questions: [
            QuizQuestion(
                question: "Is binge eating a food addiction?",
                options: [
                    "Yes, definitely",
                    "No - it's driven by restriction and emotions, not addiction",
                    "Only for some people",
                    "Only for sugar"
                ],
                correctAnswerIndex: 1,
                explanation: "Research shows binge eating is NOT addiction - it's driven by restriction and emotions. Treatment involves NORMALIZING eating, not eliminating foods."
            ),
            QuizQuestion(
                question: "How do binge eaters differ from addicts in their relationship with food?",
                options: [
                    "They're exactly the same",
                    "Addicts SEEK their substance, binge eaters try to AVOID food",
                    "Binge eaters use food more frequently",
                    "There is no difference"
                ],
                correctAnswerIndex: 1,
                explanation: "Unlike addicts who seek their substance, binge eaters have a strong drive to AVOID food (dieting) - this avoidance actually DRIVES the behavior."
            ),
            QuizQuestion(
                question: "What does the evidence say about 'forbidden foods'?",
                options: [
                    "They should be permanently eliminated",
                    "Any food can be binged on if it's forbidden - it's about restriction, not the food itself",
                    "Only certain foods cause binges",
                    "Sugar is uniquely addictive"
                ],
                correctAnswerIndex: 1,
                explanation: "Research shows bingeing is driven by RESTRICTION. Any food can be binged on if it's forbidden - it's not about the food's addictive properties."
            ),
            QuizQuestion(
                question: "What does recovery from binge eating involve?",
                options: [
                    "Complete abstinence from certain foods",
                    "More willpower and discipline",
                    "No forbidden foods, normalizing eating, and true food freedom",
                    "Just eating less"
                ],
                correctAnswerIndex: 2,
                explanation: "Recovery means no forbidden foods, no abstinence required, learning to eat all foods normally, and achieving true food freedom."
            )
        ],
        iconName: "sparkles",
        gradientColors: [.green, .blue]
    )
    
    // Array of all quizzes for easy access
    static let allQuizzes = [quiz1, quiz2, quiz3, quiz4, quiz5, quiz6, quiz7, quiz8, quiz9, quiz10, quiz11]
}

