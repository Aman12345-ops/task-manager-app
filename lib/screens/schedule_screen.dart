import 'package:flutter/material.dart';

class ScheduleItem {
  String title;
  DateTime date;

  ScheduleItem(this.title, this.date);
}

class ScheduleScreen extends StatefulWidget {
  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  List<ScheduleItem> schedules = [];

  void addSchedule() async {
    TextEditingController controller = TextEditingController();

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Add Schedule"),
          content: TextField(controller: controller),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  schedules.add(
                      ScheduleItem(controller.text, pickedDate));
                });
                Navigator.pop(context);
              },
              child: Text("Add"),
            )
          ],
        ),
      );
    }
  }

  List<ScheduleItem> getToday() {
    return schedules.where((s) {
      return s.date.day == DateTime.now().day;
    }).toList();
  }

  List<ScheduleItem> getUpcoming() {
    return schedules.where((s) {
      return s.date.isAfter(DateTime.now());
    }).toList();
  }

  Widget buildList(List<ScheduleItem> list) {
    if (list.isEmpty) {
      return Center(child: Text("No schedule", style: TextStyle(color: Colors.black)));
    }

    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (_, i) {
        return Card(
          margin: EdgeInsets.all(8),
          child: ListTile(
            leading: Icon(Icons.event, color: Colors.indigo),
            title: Text(list[i].title),
            subtitle: Text("${list[i].date.day}/${list[i].date.month}"),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Schedule"),
          bottom: TabBar(
            tabs: [
              Tab(text: "Today"),
              Tab(text: "Upcoming"),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: addSchedule,
          child: Icon(Icons.add),
        ),
        body: TabBarView(
          children: [
            buildList(getToday()),
            buildList(getUpcoming()),
          ],
        ),
      ),
    );
  }
}