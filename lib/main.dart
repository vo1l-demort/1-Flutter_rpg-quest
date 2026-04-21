import 'package:flutter/material.dart';

void main() {
  runApp(const QuestLogApp());
}

class QuestLogApp extends StatelessWidget {
  const QuestLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RPG Quest Log',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2C2C2C),
          foregroundColor: Color(0xFFFFD700), 
          centerTitle: true,
        ),
      ),
      home: const QuestListScreen(),
    );
  }
}

class Quest {
  final String title;
  final String description;
  final String reward;

  Quest({required this.title, required this.description, required this.reward});
}

class QuestListScreen extends StatelessWidget {
  const QuestListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Quest> activeQuests = [
      Quest(
        title: "Здолати боса (ЛР №9)",
        description: "Написати код на Flutter, використати Row та Column.",
        reward: "100 XP",
      ),
      Quest(
        title: "Зібрати лут",
        description: "Сходити в магазин за енергетиком та снеками для кодингу.",
        reward: "50 Gold",
      ),
      Quest(
        title: "Захист артефакту",
        description: "Запушити готовий проєкт на GitHub та оформити звіт.",
        reward: "Ранг 'Студент+'",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '📜 Активні Квести',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: activeQuests.length,
        itemBuilder: (context, index) {
          return QuestCard(quest: activeQuests[index]);
        },
      ),
    );
  }
}

class QuestCard extends StatelessWidget {
  final Quest quest;

  const QuestCard({super.key, required this.quest});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3A3A),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFFFD700), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  quest.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "🎁 ${quest.reward}",
                  style: const TextStyle(
                    color: Color(0xFFFFD700),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            quest.description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}