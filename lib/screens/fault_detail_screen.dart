import 'package:flutter/material.dart';
import '../models/fault_model.dart';

class FaultDetailScreen extends StatefulWidget {
  const FaultDetailScreen({super.key});

  @override
  State<FaultDetailScreen> createState() => _FaultDetailScreenState();
}

class _FaultDetailScreenState extends State<FaultDetailScreen> {
  String? selectedStatus;

  @override
  Widget build(BuildContext context) {
    final Fault fault = ModalRoute.of(context)!.settings.arguments as Fault;

    selectedStatus ??= fault.status; // default selected value

    return Scaffold(
      appBar: AppBar(title: Text("Fault ID: ${fault.id}")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${fault.name}", style: const TextStyle(fontSize: 16)),
            Text("Phone: ${fault.phone}", style: const TextStyle(fontSize: 16)),
            Text(
              "Category: ${fault.category}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text("Description:", style: const TextStyle(fontSize: 16)),
            Text(fault.description, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 20),

            const Text("Update Status:", style: TextStyle(fontSize: 16)),

            DropdownButton<String>(
              value: selectedStatus,
              items: const [
                DropdownMenuItem(value: "New", child: Text("New")),
                DropdownMenuItem(
                  value: "In Progress",
                  child: Text("In Progress"),
                ),
                DropdownMenuItem(value: "Resolved", child: Text("Resolved")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedStatus = value;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                fault.status = selectedStatus!;
                Navigator.pop(context); // return to list screen
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
