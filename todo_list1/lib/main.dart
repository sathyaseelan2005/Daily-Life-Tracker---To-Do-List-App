import 'package:flutter/material.dart';

void main() => runApp(MainApp());

class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Daily Life Tracker",
      debugShowCheckedModeBanner: false,
      home: UserDetailsPage(),
    );
  }
}

// =================== USER INFO PAGE ===================
class UserDetailsPage extends StatefulWidget {
  @override
  State<UserDetailsPage> createState() => _UserDetailsPageState();
}

class _UserDetailsPageState extends State<UserDetailsPage> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  String? selectedGender;
  List<String> suggestions = [];

  final List<String> emojiTips = [
    "💧 Drink Water",
    "🧘 Meditate",
    "🚶 Walk Daily",
    "🥗 Eat Greens",
    "📖 Read a Book",
    "😴 Sleep Early"
  ];

  void updateSuggestions(String value) {
    int? age = int.tryParse(value);
    if (age == null) {
      setState(() => suggestions = []);
      return;
    }

    List<String> newSuggestions = [];
    if (age < 13) {
      newSuggestions = [
        "🍎 Eat 2 fruits daily",
        "🚴 Play outdoors 1 hr",
        "🛌 Sleep 10 hrs",
      ];
    } else if (age < 26) {
      newSuggestions = [
        "💧 Drink 3L water",
        "🧘 Meditate 10 mins",
        "😴 Sleep 8–10 hrs",
      ];
    } else if (age < 46) {
      newSuggestions = [
        "🏃 30 min workout",
        "🥗 Eat greens & fiber",
        "🛏️ Sleep before 10:30 PM",
      ];
    } else {
      newSuggestions = [
        "🚶 Walk 30 mins daily",
        "🧠 Brain puzzles",
        "💧 Stay hydrated (2.5L)",
      ];
    }

    setState(() => suggestions = newSuggestions);
  }

  void onSubmit() {
    final name = nameController.text.trim();
    final age = int.tryParse(ageController.text.trim());

    if (name.isEmpty || age == null || selectedGender == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Please complete all fields")));
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DailyLifeTracker(
          userName: name,
          userAge: age,
          gender: selectedGender!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade200, Colors.teal.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "💡 Healthy Habits You Can Try",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.teal.shade900,
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: emojiTips.length,
                  itemBuilder: (context, index) => Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      emojiTips[index],
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  separatorBuilder: (_, __) => SizedBox(width: 8),
                ),
              ),
              SizedBox(height: 25),
              Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(children: [
                    Text(
                      "👤 Enter Your Details",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade800,
                      ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person),
                        labelText: "Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                      ),
                    ),
                    SizedBox(height: 15),
                    TextField(
                      controller: ageController,
                      keyboardType: TextInputType.number,
                      onChanged: updateSuggestions,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.cake),
                        labelText: "Age",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                      ),
                    ),
                    SizedBox(height: 15),
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.transgender),
                        labelText: "Gender",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                      ),
                      items: ["Male", "Female", "Other"].map((gender) {
                        return DropdownMenuItem(
                            value: gender, child: Text(gender));
                      }).toList(),
                      onChanged: (val) => setState(() => selectedGender = val!),
                    ),
                    SizedBox(height: 25),
                    if (suggestions.isNotEmpty) ...[
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "🔎 Suggestions for Age ${ageController.text}",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                      SizedBox(height: 8),
                      ...suggestions.map((tip) => Container(
                            margin: EdgeInsets.symmetric(vertical: 4),
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.teal.shade100,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle_outline,
                                    color: Colors.teal),
                                SizedBox(width: 10),
                                Expanded(child: Text(tip)),
                              ],
                            ),
                          )),
                      SizedBox(height: 20),
                    ],
                    ElevatedButton.icon(
                      icon: Icon(Icons.arrow_forward),
                      label: Text("Continue"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: onSubmit,
                    )
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =================== MAIN TASK TRACKER ===================
class DailyLifeTracker extends StatefulWidget {
  final String userName;
  final int userAge;
  final String gender;

  DailyLifeTracker({
    required this.userName,
    required this.userAge,
    required this.gender,
  });

  @override
  State<DailyLifeTracker> createState() => _DailyLifeTrackerState();
}

class _DailyLifeTrackerState extends State<DailyLifeTracker> {
  final taskController = TextEditingController();
  List<String> tasks = [];

  final List<String> defaultTasks = [
    "🛌 Wake up by 6:30 AM",
    "💧 Drink 1 glass of water",
    "🍽️ Eat a healthy breakfast",
    "🧘 Meditate 10 minutes",
    "📒 Plan your day",
    "📖 Read 5 pages of a book",
    "🚶 Evening walk or light exercise",
    "📵 30 mins no screen before bed",
    "🛏️ Sleep by 10:30 PM",
  ];

  @override
  void initState() {
    super.initState();
    tasks = [...defaultTasks];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🌞 Hello, ${widget.userName}"),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            tooltip: "Edit Info",
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => UserDetailsPage()),
              );
            },
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade100, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "📝 Your Daily Tasks",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: InputDecoration(
                      hintText: "➕ Add a task",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  onPressed: () {
                    if (taskController.text.trim().isNotEmpty) {
                      setState(() {
                        tasks.add("📌 ${taskController.text.trim()}");
                        taskController.clear();
                      });
                    }
                  },
                  child: Text("Add"),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: tasks.isEmpty
                  ? Center(
                      child: Text("😴 No tasks yet..."),
                    )
                  : ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(tasks[index]),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  tasks.removeAt(index);
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}
