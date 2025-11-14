import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/utils/custom_colors.dart';
import 'package:todoapp/view/dialogBox.dart';
import 'package:todoapp/controller/provider.dart';
import 'package:todoapp/view/todo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void createNewTask(BuildContext context) {
    final provider = context.read<ToDoProvider>();

    showDialog(
      context: context,
      builder: (context) {
        return Dialogbox(
          titleController: provider.titleController,
          descController: provider.descController,
          onSave: () {
            provider.addTask();
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Task Added',
                  style: GoogleFonts.poppins(color: black),
                ),
                backgroundColor: darkPink,
                duration: const Duration(seconds: 2),
              ),
            );
          },
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ToDoProvider>();
    final todoList = provider.todoList;

    return Scaffold(
      backgroundColor: const Color.fromRGBO(245, 238, 230, 1),
      drawer: Drawer(
        backgroundColor: const Color(0xFFF7DDE7),
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: darkPink,
              ),
              child: Center(
                child: Text(
                  "",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Colors.black87),
              title: Text("Home", style: GoogleFonts.poppins()),
              onTap: () => Navigator.pop(context),
            ),

            ListTile(
              leading: const Icon(Icons.person, color: Colors.black87),
              title: Text("Profile", style: GoogleFonts.poppins()),
            ),

            ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.black87),
              title: Text("About App", style: GoogleFonts.poppins()),
            ),

          ],
        ),
      ),

      // 🔹 AppBar
      appBar: AppBar(
        title: Text(
          "📝 TODO APP ",
          style: GoogleFonts.poppins(
              fontSize: 24, fontWeight: FontWeight.bold, color: black),
        ),
        centerTitle: true,
        backgroundColor: darkPink,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, size: 26),
            onPressed: () {},
          ),
          
        ],
      ),

      // 🔹 Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFFD77FA1),
        onPressed: () => createNewTask(context),
        icon: Icon(Icons.add, color: black),
        label: Text(
          'Add Task',
          style: GoogleFonts.montserrat(
              color: black, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),

      // 🔹 Body
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ⭐ ALL TASKS HEADING
            Text(
              "All Tasks",
              style: GoogleFonts.poppins(
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 18),

            // ⭐ SEARCH BAR (UI ONLY — NO FUNCTIONALITY)
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Colors.black87),
                  hintText: "Search tasks...",
                  hintStyle: GoogleFonts.poppins(
                    color: Colors.black54,
                    fontSize: 15,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ⭐ TASK LIST STARTS BELOW
            Expanded(
              child: todoList.isEmpty
                  ? Center(
                      child: Text(
                        "No tasks yet! Tap + to add a task.",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: black,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: todoList.length,
                      itemBuilder: (context, index) {
                        final task = todoList[index];

                        return ToDoTile(
                          title: task[0],
                          description: task[1],
                          taskCompleted: task[2],
                          
                          onChanged: (value) => provider.toggleTask(index),

                          deleteFunction: () {
                            provider.deleteTask(index);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Task deleted',
                                  style:
                                      GoogleFonts.montserrat(color: black),
                                ),
                                backgroundColor: const Color(0xFFD77FA1),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                            
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
