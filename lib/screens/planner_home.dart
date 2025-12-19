import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/task_card.dart';
import '../widgets/add_task_dialog.dart';

class PlannerHome extends StatefulWidget {
  const PlannerHome({Key? key}) : super(key: key);

  @override
  _PlannerHomeState createState() => _PlannerHomeState();
}

class _PlannerHomeState extends State<PlannerHome> {
  // Sütun verileri
  List<PlannerColumn> columns = [
    PlannerColumn(title: "Yapılacak Projeler", tasks: []),
    PlannerColumn(title: "Devam Edenler", tasks: []),
    PlannerColumn(title: "Tamamlananlar", tasks: []),
  ];

  @override
  void initState() {
    super.initState();
    // Örnek Başlangıç Verisi
    columns[0].tasks.add(
          Task(
            id: "1",
            title: "Mobil uygulama taslağı hazırlanacak",
            assignees: ["EB", "MA"],
            startDate: DateTime.now(),
            dueDate: DateTime.now().add(const Duration(days: 2)),
            isCompleted: false,
          ),
        );

    columns[0].tasks.add(
          Task(
            id: "2",
            title: "API entegrasyonu yapılacak",
            assignees: ["MY"],
            startDate: DateTime.now(),
            dueDate: DateTime.now().add(const Duration(days: 5)),
            isCompleted: false,
          ),
        );

    columns[1].tasks.add(
          Task(
            id: "3",
            title: "Veritabanı tasarımı",
            assignees: ["AG", "EB"],
            startDate: DateTime.now().subtract(const Duration(days: 1)),
            dueDate: DateTime.now().add(const Duration(days: 3)),
            isCompleted: false,
          ),
        );
  }

  void _addNewTask(int columnIndex, Task newTask) {
    setState(() {
      columns[columnIndex].tasks.add(newTask);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Yazılım Proje Grup 34"),
        backgroundColor: const Color(0xFFA81616), // ISTUN Kırmızısı
        actions: [
          IconButton(icon: const Icon(Icons.group_add), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Container(
        color: const Color(0xFFF3F2F1), // Planner arkaplan rengi
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          scrollDirection: Axis.horizontal, // YATAY KAYDIRMA
          itemCount: columns.length,
          itemBuilder: (context, index) {
            return _buildColumn(columns[index], index);
          },
        ),
      ),
    );
  }

  Widget _buildColumn(PlannerColumn column, int columnIndex) {
    return Container(
      width: 300, // Sütun genişliği
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sütun Başlığı ve Sayaç
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  column.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "${column.tasks.length}",
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // Görev Ekle Butonu
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AddTaskDialog(
                  onTaskAdded: (newTask) => _addNewTask(columnIndex, newTask),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              color: Colors.grey[50],
              child: const Row(
                children: [
                  Icon(Icons.add, color: Color(0xFF6264A7)), // Teams mavisi
                  SizedBox(width: 8),
                  Text(
                    "Görev ekle",
                    style: TextStyle(
                      color: Color(0xFF6264A7),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Divider(height: 1),

          // Görev Listesi (Dikey)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: column.tasks.length,
              itemBuilder: (context, taskIndex) {
                final task = column.tasks[taskIndex];
                return TaskCard(
                  task: task,
                  onToggle: () {
                    setState(() {
                      task.isCompleted = !task.isCompleted;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
