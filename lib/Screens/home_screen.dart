import 'package:flutter/material.dart';
import 'package:taskyy/Screens/tasks_screen.dart';
import 'package:taskyy/firebase/firebase_Tasks.dart';
import 'package:taskyy/wedgits/bottomwidget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routename = "home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.03),

            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Image.asset("assets/images/Group 10.png"),
                  Spacer(flex: 1),
                  Image.asset("assets/images/logout.png"),
                  Text(" Log out", style: TextStyle(color: Colors.red)),
                ],
              ),
            ),

            FutureBuilder(
              future: FirebaseTasks.getAllTasks(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  if (snapshot.data!.isEmpty) {
                    return _homeScreenEmpty(context);
                  } else {
                    var tasks = snapshot.data;
                    return Expanded(
                      child: ListView.builder(
                        itemCount: tasks!.length,
                        itemBuilder: (context, index) {
                          return taskItemWidget(
                            title: tasks[index].title,
                            dateTime: tasks[index].date,
                            priority: tasks[index].priority,
                            isDone: tasks[index].isDone,
                          );
                        },
                      ),
                    );
                  }
                } else if (snapshot.hasError)
                  return SnackBar(content: Text("Error "));
                else {
                  return const CircularProgressIndicator();
                }
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: const Color(0xff24252c),
        child: Icon(Icons.add, size: 30),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => const ShowModalWidget(),
          );
        },
      ),
    );
  }

  Widget _homeScreenEmpty(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.05),
        Image.asset("assets/images/welcome-logo.png"),
        SizedBox(height: MediaQuery.of(context).size.height * 0.03),
        Text(
          "What do you want to do today?",
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 15,
            color: Colors.grey,
          ),
        ),
        Text(
          "Tap + to add your tasks",
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
