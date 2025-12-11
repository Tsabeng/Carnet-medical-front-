import 'package:flutter/material.dart';

class PatientAccessPage extends StatefulWidget {
  const PatientAccessPage({super.key});

  @override
  _PatientAccessPageState createState() => _PatientAccessPageState();
}

class _PatientAccessPageState extends State<PatientAccessPage> {
  final _accessCodeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Accès Patient')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.qr_code_scanner, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            Text(
              'Accéder à votre carnet médical',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Entrez le code unique fourni par votre médecin',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _accessCodeController,
                decoration: InputDecoration(
                  labelText: 'Code d\'accès (8 caractères)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.vpn_key),
                ),
                maxLength: 8,
                validator: (value) {
                  if (value!.isEmpty) return 'Code requis';
                  if (value.length != 8) return 'Code invalide';
                  return null;
                },
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _accessRecord,
                child: Text('Accéder au carnet'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextButton.icon(
              onPressed: () {
                // Scanner QR Code
              },
              icon: Icon(Icons.qr_code_scanner),
              label: Text('Scanner QR Code'),
            ),
          ],
        ),
      ),
    );
  }

  void _accessRecord() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, '/patient_dashboard', 
        arguments: _accessCodeController.text);
    }
  }
}