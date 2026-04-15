import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker/models/project.dart';
import 'package:time_tracker/provider/time_entry_provider.dart';
import 'package:time_tracker/widgets/add_project_dialog.dart';

class ProjectManagementScreen extends StatelessWidget {
  const ProjectManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Manage Projects',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF673AB7),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Consumer<TimeEntryProvider>(
        builder: (context, provider, _) {
          if (provider.projects.isEmpty) {
            return const Center(
              child: Text('No projects yet. Tap + to add one.'),
            );
          }
          return ListView.builder(
            itemCount: provider.projects.length,
            itemBuilder: (context, index) {
              final project = provider.projects[index];
              return ListTile(
                title: Text(project.name),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => provider.deleteProject(project.id),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFC107),
        onPressed: () async {
          final name = await showDialog<String>(
            context: context,
            builder: (_) => const AddProjectDialog(),
          );
          if (name != null && name.isNotEmpty) {
            Provider.of<TimeEntryProvider>(context, listen: false).addProject(
              Project(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: name,
              ),
            );
          }
        },
        tooltip: 'Add Project',
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
