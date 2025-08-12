import 'package:flutter/material.dart';
import '../core/api_client.dart';

class AppointmentsList extends StatelessWidget {
  const AppointmentsList({Key? key}) : super(key: key);

  Future<List<dynamic>> _fetchAppointments() async {
    return await ApiClient.get("citas");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Listado de Citas")),
      body: FutureBuilder<List<dynamic>>(
        future: _fetchAppointments(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final appointments = snapshot.data!;
          return ListView.builder(
            itemCount: appointments.length,
            itemBuilder: (context, index) {
              final apt = appointments[index];
              return ListTile(
                title: Text("${apt['reason']}"),
                subtitle: Text("Doctor: ${apt['doctorId']} - Paciente: ${apt['patientId']}"),
              );
            },
          );
        },
      ),
    );
  }
}
