import 'package:flutter/material.dart';

class PatientDashboard extends StatefulWidget {
  final String accessCode;

  const PatientDashboard({super.key, required this.accessCode});

  @override
  _PatientDashboardState createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mon Carnet Médical'),
        actions: [
          IconButton(
            icon: Icon(Icons.qr_code),
            onPressed: () {
              // Afficher QR Code
            },
          ),
        ],
      ),
      body: _getCurrentPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services),
            label: 'Santé',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medication),
            label: 'Traitements',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _getCurrentPage() {
    switch (_currentIndex) {
      case 0: return _buildHomePage();
      case 1: return _buildHealthPage();
      case 2: return _buildTreatmentsPage();
      case 3: return _buildProfilePage();
      default: return Container();
    }
  }

  Widget _buildHomePage() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bienvenue,',
                  style: TextStyle(fontSize: 18, color: Colors.grey)),
                SizedBox(height: 5),
                Text('Jean Martin',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 20),
                Text('Votre code d\'accès:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(widget.accessCode,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 3,
                      )),
                  ),
                ),
                SizedBox(height: 10),
                Text('Partagez ce code avec les professionnels de santé',
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          children: [
            _dashboardCard('Informations personnelles', Icons.person, Colors.blue),
            _dashboardCard('Antécédents médicaux', Icons.history, Colors.green),
            _dashboardCard('Ordonnances', Icons.medication, Colors.orange),
            _dashboardCard('Analyses récentes', Icons.biotech, Colors.purple),
          ],
        ),
        SizedBox(height: 20),
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Dernière consultation',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                ListTile(
                  leading: Icon(Icons.calendar_today, color: Colors.blue),
                  title: Text('15 janvier 2024'),
                  subtitle: Text('Dr. Dupont - Consultation routine'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHealthPage() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Informations vitales',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 20),
                _vitalInfo('Groupe sanguin', 'O+'),
                _vitalInfo('Allergies', 'Pénicilline, Arachides'),
                _vitalInfo('Maladies chroniques', 'Hypertension, Diabète type 2'),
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
                Text('Dernières analyses',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                _analysisItem('Glycémie', '1.2 g/L', '10/12/2023'),
                _analysisItem('Cholestérol', '1.8 g/L', '10/12/2023'),
                _analysisItem('Créatinine', '12 mg/L', '10/12/2023'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTreatmentsPage() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Traitements actuels',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                _treatmentItem('Metformine 500mg', '2x/jour', 'jusqu\'au 15/06/2024'),
                _treatmentItem('Lisinopril 10mg', '1x/jour', 'jusqu\'au 15/06/2024'),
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
                Text('Vaccinations',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                _vaccineItem('COVID-19', '3 doses', 'Dernière: 15/03/2023'),
                _vaccineItem('Grippe', '1 dose', 'Dernière: 10/10/2023'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfilePage() {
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
                Text('Jean Martin',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text('Né le 15/05/1980'),
                SizedBox(height: 20),
                _profileInfo('Téléphone', '+33 6 12 34 56 78'),
                _profileInfo('Adresse', '123 Rue de Paris, 75001 Paris'),
                _profileInfo('Médecin traitant', 'Dr. Dupont'),
                _profileInfo('Code patient', widget.accessCode),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // Exporter les données
                  },
                  child: Text('Exporter mes données'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _dashboardCard(String title, IconData icon, Color color) {
    return Card(
      child: InkWell(
        onTap: () {
          // Navigation vers la page correspondante
        },
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: color),
              SizedBox(height: 10),
              Text(title, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  Widget _vitalInfo(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(child: Text(label, style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _analysisItem(String name, String value, String date) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Row(
          children: [
            Icon(Icons.biotech, color: Colors.blue),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(value),
                ],
              ),
            ),
            Text(date, style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _treatmentItem(String medication, String dosage, String duration) {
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
            Text(duration, style: TextStyle(
              fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _vaccineItem(String name, String doses, String lastDate) {
    return ListTile(
      leading: Icon(Icons.medical_services, color: Colors.green),
      title: Text(name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(doses),
          Text(lastDate, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _profileInfo(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(label, style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text(value)),
        ],
      ),
    );
  }
}