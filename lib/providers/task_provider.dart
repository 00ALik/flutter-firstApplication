// lib/providers/task_provider.dart

import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  // القائمة الرئيسية للمهام
 
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'تعلم Flutter',
      description: 'شغل المشروع التعليمي وراجع الWidgets الأساسية.',
      category: 'Learning',
      isCompleted: false,
    ),
    Task(
      id: '2',
      title: 'قراءة عن Provider',
      description: 'فهم ChangeNotifier و notifyListeners.',
      category: 'Learning',
      isCompleted: true,
    ),
    Task(
      id: '3',
      title: 'بناء HomeScreen',
      description: 'عرض قائمة المهام + checkbox للتبديل.',
      category: 'Coding',
      isCompleted: false,
    ),
  ];


  // Getter للقراءة بس (ما نعطي الصفحة صلاحية تعديل المصفوفة مباشرة)
  List<Task> get tasks => List.unmodifiable(_tasks);

  // إحصائيات بسيطة - مفيدة للدashboard
  int get totalTasks => _tasks.length;
  int get completedTasks =>
      _tasks.where((task) => task.isCompleted).length;
  int get pendingTasks =>
      _tasks.where((task) => !task.isCompleted).length;

  // لإضافة مهمة جديدة
  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners(); // مهم جداً: حتى الـ UI يعرف يتحدث
  }

  // لتحديث مهمة موجودة
  void updateTask(String id, Task updated) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = updated;
      notifyListeners();
    }
  }

  // لتغيير حالة الإكمال (مثلاً checkbox أو سويتش)
  void toggleComplete(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final current = _tasks[index];
      _tasks[index] = current.copyWith(
        isCompleted: !current.isCompleted,
      );
      notifyListeners();
    }
  }

  // لحذف مهمة
  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  // لجلب مهمة وحده (مفيد لصفحة التفاصيل)
  Task? getById(String id) {
    try {
      return _tasks.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  // 👉 خطوة مستقبلية:
  // هنا بعدين راح نضيف:
  // - تحميل المهام من التخزين المحلي (loadFromStorage)
  // - حفظ المهام بعد أي تعديل (saveToStorage)
}