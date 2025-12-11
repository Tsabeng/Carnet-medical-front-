import 'package:flutter/material.dart';

class MedicalRecordDetailPage extends StatefulWidget {
  final Map<String, dynamic> patient;

  const MedicalRecordDetailPage({super.key, required this.patient});

  @override
  _MedicalRecordDetailPageState createState() => _MedicalRecordDetailPageState();
}

class _MedicalRecordDetailPageState extends State<MedicalRecordDetailPage> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.patient['name']),
          bottom: TabBar(
            tabs: const [
              Tab(icon: Icon(Icons.person), text: 'Profil'),
              Tab(icon: Icon(Icons.medical_services), text: 'Médical'),
              Tab(icon: Icon(Icons.medication), text: 'Ordonnances'),
              Tab(icon: Icon(Icons.history), text: 'Historique'),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () {
                // Modifier le carnet
              },
            ),
            IconButton(
              icon: Icon(Icons.add),
              onPressed: () {
                Navigator.pushNamed(context, '/add_medical_entry');
              },
            ),
          ],
        ),
        body: TabBarView(
          children: [
            _buildProfileTab(),
            _buildMedicalTab(),
            _buildPrescriptionsTab(),
            _buildHistoryTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue[100],
                  child: Icon(Icons.person, size: 50, color: Colors.blue),
                ),
                SizedBox(height: 20),
                Text(widget.patient['name'],
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text('Code: ${widget.patient['code']}',
                  style: TextStyle(color: Colors.grey)),
                SizedBox(height: 20),
                _infoRow('Date de naissance', '15/05/1980'),
                _infoRow('Genre', 'Homme'),
                _infoRow('Téléphone', '+33 6 12 34 56 78'),
                _infoRow('Adresse', '123 Rue de Paris, 75001 Paris'),
                _infoRow('Groupe sanguin', 'O+'),
                _infoRow('Allergies', 'Pénicilline, Arachides'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMedicalTab() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Antécédents médicaux',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text('• Hypertension artérielle (depuis 2015)'),
                Text('• Diabète type 2 (depuis 2018)'),
                SizedBox(height: 20),
                Text('Traitements en cours',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text('• Metformine 500mg - 2x/jour'),
                Text('• Lisinopril 10mg - 1x/jour'),
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Dernières consultations',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                _consultationItem('15/01/2024', 'Consultation routine'),
                _consultationItem('10/12/2023', 'Suivi diabète'),
                _consultationItem('25/11/2023', 'Analyses sanguines'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPrescriptionsTab() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ordonnances actives',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                _prescriptionItem(
                  'Metformine 500mg',
                  '2 comprimés par jour',
                  'Valable jusqu\'au 15/06/2024'
                ),
                _prescriptionItem(
                  'Lisinopril 10mg',
                  '1 comprimé le matin',
                  'Valable jusqu\'au 15/06/2024'
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: () {
            // Nouvelle ordonnance
          },
          icon: Icon(Icons.add),
          label: Text('Nouvelle ordonnance'),
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 50),
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryTab() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Text('2024', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        _historyItem('15/01/2024', 'Consultation routine', 'Dr. Dupont'),
        _historyItem('10/12/2023', 'Suivi diabète', 'Dr. Dupont'),
        SizedBox(height: 20),
        Text('2023', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        _historyItem('25/11/2023', 'Analyses sanguines', 'Labo Central'),
        _historyItem('15/10/2023', 'Radio pulmonaire', 'Dr. Martin'),
      ],
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          Expanded(
            flex: 3,
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _consultationItem(String date, String reason) {
    return ListTile(
      leading: Icon(Icons.medical_services, color: Colors.blue),
      title: Text(reason),
      subtitle: Text(date),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // Voir détails consultation
      },
    );
  }

  Widget _prescriptionItem(String medication, String dosage, String validity) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(medication, style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text(dosage),
            SizedBox(height: 5),
            Text(validity, style: TextStyle(
              fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _historyItem(String date, String event, String by) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(date, style: TextStyle(
              fontWeight: FontWeight.bold, color: Colors.blue)),
            SizedBox(height: 5),
            Text(event, style: TextStyle(fontSize: 16)),
            SizedBox(height: 5),
            Text('Par: $by', style: TextStyle(
              fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}