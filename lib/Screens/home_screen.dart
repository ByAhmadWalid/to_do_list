import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/TaskProvider.dart';
import '../widgets/task_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);
    final controller = TextEditingController();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            Container(
              height: 150,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('myImages/header.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 24.0,),
                    child: Text(
                      "TO DO",
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      provider.isDark ? Icons.sunny : Icons.nightlight_round,
                      color: Colors.white,
                      size: 28,
                    ),
                    onPressed: provider.toggleTheme,
                  ),
                ],
              ),
            ),


            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        decoration: const InputDecoration(
                          hintText: "Add a new task...",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add, color: Colors.blue),
                      onPressed: () {
                        provider.addTask(controller.text);
                        controller.clear();
                      },
                    ),
                  ],
                ),
              ),
            ),


            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: provider.filteredTasks.length,
                          itemBuilder: (context, i) {
                            return TaskItem(
                              index: i,
                              task: provider.filteredTasks[i],
                            );
                          },
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${provider.filteredTasks.length} Items result"),
                          TextButton(
                            onPressed: provider.clearCompleted,
                            child: const Text(
                              "Clear Completed",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),


            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _filterBtn(context, provider, FilterOption.all, "All"),
                  _filterBtn(context, provider, FilterOption.incomplete, "Active"),
                  _filterBtn(context, provider, FilterOption.completed, "Completed"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterBtn(BuildContext context, TaskProvider prov, FilterOption option, String text) {
    final selected = prov.filter == option;

    return GestureDetector(
      onTap: () => prov.changeFilter(option),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade600),
        ),
        child: Text(
          text,
          style: TextStyle(color: selected ? Colors.white : Colors.grey),
        ),
      ),
    );
  }
}
