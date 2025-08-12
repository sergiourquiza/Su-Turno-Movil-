import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../models/doctor.dart';
import '../models/patient.dart';




class AppointmentForm extends StatefulWidget {
  const AppointmentForm({Key? key}) : super(key: key);

  @override
  State<AppointmentForm> createState() => _AppointmentFormState();
}

class _AppointmentFormState extends State<AppointmentForm> {
  final _formKey = GlobalKey<FormState>();
  String? selectedDoctorId;
  String? selectedPatientId;
  DateTime? selectedDateTime;
  String reason = "";
  int duration = 30;
  String notes = "";

  List<Doctor> doctors = [];
  List<Patient> patients = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final doctorsData = await ApiClient.get("citas/doctors");
      final patientsData = await ApiClient.get("citas/patients");

      print('doctorsData: $doctorsData');
      print('patientsData: $patientsData');

      setState(() {
        doctors = (doctorsData as List)
            .map<Doctor>((d) => Doctor.fromJson(d))
            .toList();
        patients = (patientsData as List)
            .map<Patient>((p) => Patient.fromJson(p))
            .toList();
      });
    } catch (e, stacktrace) {
      print('Error loading data: $e');
      print(stacktrace);
    }
  }


  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || selectedDateTime == null) return;

    final body = {
      "patientId": selectedPatientId,
      "doctorId": selectedDoctorId,
      "dateTime": selectedDateTime!.toUtc().toIso8601String(),
      "reason": reason,
      "duration": duration,
      "notes": notes
    };

    await ApiClient.post("citas", body);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Cita creada exitosamente")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registrar Cita")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                value: selectedDoctorId,
                hint: const Text("Seleccione doctor"),
                items: doctors.map((d) {
                  return DropdownMenuItem(value: d.id, child: Text(d.name));
                }).toList(),
                onChanged: (val) => setState(() => selectedDoctorId = val),
                validator: (val) => val == null ? "Seleccione un doctor" : null,
              ),
              DropdownButtonFormField<String>(
                value: selectedPatientId,
                hint: const Text("Seleccione paciente"),
                items: patients.map((p) {
                  return DropdownMenuItem(value: p.id, child: Text(p.fullName));
                }).toList(),
                onChanged: (val) => setState(() => selectedPatientId = val),
                validator: (val) => val == null ? "Seleccione un paciente" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Motivo"),
                onChanged: (val) => reason = val,
                validator: (val) => val!.isEmpty ? "Ingrese un motivo" : null,
              ),
              ElevatedButton(
                onPressed: () async {
                  final date = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                    initialDate: DateTime.now(),
                  );
                  if (date != null) {
                    final time = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (time != null) {
                      setState(() {
                        selectedDateTime = DateTime(
                            date.year, date.month, date.day, time.hour, time.minute);
                      });
                    }
                  }
                },
                child: Text(selectedDateTime == null
                    ? "Seleccionar fecha y hora"
                    : selectedDateTime.toString()),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Notas"),
                onChanged: (val) => notes = val,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: const Text("Crear cita"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
