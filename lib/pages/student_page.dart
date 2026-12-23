import 'package:classwork3/models/student_model.dart';
import 'package:flutter/material.dart';

class ListViewPage extends StatefulWidget {
  const ListViewPage({super.key});

  @override
  State<ListViewPage> createState() => ListViewState();
}

class ListViewState extends State<ListViewPage> {
  final gap = const SizedBox(height: 8);
  final items = [
    const DropdownMenuItem(value: 'kathmandu', child: Text("Kathmandu")),
    const DropdownMenuItem(value: 'pokhara', child: Text("Pokhara")),
    const DropdownMenuItem(value: "chitwan", child: Text("Chitwan")),
  ];
  List<Student> lstStudents = [];
  String? selectedCity;
  //controllers
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
  void deleteStudent(Student student) {
    setState(() {
      lstStudents.remove(student);
    });
  }

  final _gap = SizedBox(height: 8);
  @override
  // void initState(){
  //   super.initState();
  // }
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            "Student Details",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          TextFormField(
            controller: _fnameController,
            decoration: const InputDecoration(
              labelText: "Enter Fname",
              border: OutlineInputBorder(),
            ),
          ),
          _gap,
          TextFormField(
            controller: _lnameController,
            decoration: const InputDecoration(
              labelText: "Enter Lname",
              border: OutlineInputBorder(),
            ),
          ),
          _gap,
          DropdownButtonFormField(
            items: items,
            onChanged: (value) {
              setState(() {
                selectedCity = value;
              });
            },
            decoration: const InputDecoration(
              labelText: "Select City",
              border: OutlineInputBorder(),
            ),
          ),
          gap,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Student student = Student(
                  fname: _fnameController.text.trim(),
                  lname: _lnameController.text.trim(),
                  city: selectedCity!,
                );
                setState(() {
                  lstStudents.add(student);
                });
              },
              child: const Text("Add Student"),
            ),
          ),
          gap,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (lstStudents.isEmpty) return;
                showModalBottomSheet(
                  context: context,
                  builder: (context) => ListView.builder(
                    itemCount: lstStudents.length,
                    itemBuilder: (context, index) {
                      final student = lstStudents[index];
                      return ListTile(
                        title: Text('${student.fname} ${student.lname}'),
                        subtitle: Text(student.city),
                      );
                    },
                  ),
                );
              },
              child: const Text("View Student"),
            ),
          ),
          gap,
          //displah student details in listview
          lstStudents.isEmpty
              ? const Text("NO DATA")
              : Expanded(
                  child: ListView.builder(
                    itemCount: lstStudents.length,
                    itemBuilder: (context, index) {
                      final student = lstStudents[index];
                      return ListTile(
                        title: Text('${student.fname} ${student.lname}'),
                        subtitle: Text(student.city),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => deleteStudent(student),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }
}
