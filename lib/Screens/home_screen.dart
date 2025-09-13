import 'package:flutter/material.dart';
import 'package:taskyy/Screens/Login_screen.dart';
import 'package:taskyy/Screens/task_details_screen.dart';
import 'package:taskyy/firebase/firebase_Tasks.dart';
import 'package:taskyy/wedgits/bottomwidget.dart';
import 'package:taskyy/wedgits/task_item_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routename = "home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _refreshTasks() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refreshTasks,
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.03),

              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    Image.asset("assets/images/Group 10.png"),
                    Spacer(flex: 1),

                    InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          LoginScreen.routename,

                          (Route<dynamic> route) => false,
                        );
                      },
                      child: Row(
                        children: [
                          Image.asset("assets/images/logout.png"),
                          SizedBox(width: 5), // مسافة بسيطة بين الصورة والنص
                          Text("Log out", style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: FutureBuilder(
                  future: FirebaseTasks.getAllTasks(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      var tasks = snapshot.data!;
                      if (tasks.isEmpty) {
                        return _homeScreenEmpty(context);
                      } else {
                        return ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 10),
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context)
                                    .pushNamed(
                                      TaskDetails.routename,
                                      arguments: tasks[index],
                                    )
                                    .then((_) => _refreshTasks());
                              },
                              child: taskItemWidget(task: tasks[index]),
                            );
                          },
                        );
                      }
                    } else if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    } else {
                      return const Center(child: CircularProgressIndicator());
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: const Color(0xff24252c),
        child: Icon(Icons.add, size: 30),
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => const ShowModalWidget(),
          );
          _refreshTasks();
        },
      ),
    );
  }

  Widget _homeScreenEmpty(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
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
      ),
    );
  }
}
