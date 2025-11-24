import 'package:flutter/material.dart';
import '../db/fault_db.dart';
import '../models/fault_model.dart';

class BookFaultScreen extends StatefulWidget {
  const BookFaultScreen({super.key});

  @override
  State<BookFaultScreen> createState() => _BookFaultScreenState();
}

class _BookFaultScreenState extends State<BookFaultScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  void saveFault() {
    final fault = Fault(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text,
      phone: phoneController.text,
      category: categoryController.text,
      description: descriptionController.text,
      photoPath: "",
      status: "New",
    );

    FaultDB.faults.add(fault);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Fault Booked Successfully")));

    Navigator.pop(context); // go back to home or list
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Book a Fault")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(labelText: "Phone"),
              keyboardType: TextInputType.phone,
            ),
            TextField(
              controller: categoryController,
              decoration: const InputDecoration(labelText: "Category"),
            ),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: "Description"),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: saveFault, child: const Text("Submit")),
          ],
        ),
      ),
    );
  }
}
