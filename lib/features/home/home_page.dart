import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/task.dart';
import 'package:flutter_application_1/providers/task_provider.dart';
import 'package:provider/provider.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // نجيب ال provider
    final taskProvider = Provider.of<TaskProvider>(context);
    final tasks = taskProvider.tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
      ),
      body: Column(
        children: [
          // ====== القسم العلوي (الإحصائيات) ======
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: _StatsHeader(
              total: taskProvider.totalTasks,
              done: taskProvider.completedTasks,
              pending: taskProvider.pendingTasks,
            ),
          ),

          const Divider(height: 1),

          // ====== القائمة ======
          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text(
                      'لا توجد مهام بعد 😴',
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return _TaskTile(
                        task: task,
                        onToggle: () {
                          taskProvider.toggleComplete(task.id);
                        },
                        onDelete: () {
                          taskProvider.deleteTask(task.id);
                        },
                        onTap: () {
                          // هنا بعدين نوديه على صفحة التفاصيل
                          // Navigator.push...
                        },
                      );
                    },
                  ),
          ),
        ],
      ),

      // ====== زر إضافة مهمة جديدة ======
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // الخطوة الجاية: نفتح صفحة إضافة مهمة
          // Navigator.push(...);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// ويدجت صغيرة تبين الإحصائيات
class _StatsHeader extends StatelessWidget {
  final int total;
  final int done;
  final int pending;

  const _StatsHeader({
    required this.total,
    required this.done,
    required this.pending,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatCard(
          label: 'Total',
          value: total.toString(),
          color: Colors.blueGrey.shade50,
        ),
        const SizedBox(width: 8),
        _StatCard(
          label: 'Done',
          value: done.toString(),
          color: Colors.green.shade50,
        ),
        const SizedBox(width: 8),
        _StatCard(
          label: 'Pending',
          value: pending.toString(),
          color: Colors.orange.shade50,
        ),
      ],
    );
  }
}

/// ويدجت لكل صندوق إحصائية
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ويدجت عنصر مهمة داخل الليستة
class _TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const _TaskTile({
    required this.task,
    required this.onToggle,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Checkbox(
        value: task.isCompleted,
        onChanged: (_) => onToggle(),
      ),
      title: Text(
        task.title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          decoration:
              task.isCompleted ? TextDecoration.lineThrough : null,
          color: task.isCompleted ? Colors.grey : Colors.black,
        ),
      ),
      subtitle: Text(
        task.category,
        style: TextStyle(
          color: task.isCompleted ? Colors.grey : Colors.black54,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline),
        onPressed: onDelete,
      ),
    );
  }
}