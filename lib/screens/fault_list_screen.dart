import 'package:flutter/material.dart';
import '../db/fault_db.dart';
import '../models/fault_model.dart';

class FaultListScreen extends StatefulWidget {
  const FaultListScreen({super.key});

  @override
  State<FaultListScreen> createState() => _FaultListScreenState();
}

class _FaultListScreenState extends State<FaultListScreen> {
  @override
  Widget build(BuildContext context) {
    List<Fault> faults = FaultDB.faults;

    return Scaffold(
      appBar: AppBar(title: const Text("Fault List")),
      body: faults.isEmpty
          ? const Center(
              child: Text(
                "No faults booked yet",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: faults.length,
              itemBuilder: (context, index) {
                final fault = faults[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(fault.category),
                    subtitle: Text("Status: ${fault.status}"),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/faultDetail',
                        arguments: fault,
                      ).then((_) {
                        setState(() {}); // Refresh list after detail update
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
