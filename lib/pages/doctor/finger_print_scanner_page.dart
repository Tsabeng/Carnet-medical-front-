import 'package:flutter/material.dart';

class FingerprintScannerPage extends StatefulWidget {
  const FingerprintScannerPage({super.key});

  @override
  _FingerprintScannerPageState createState() => _FingerprintScannerPageState();
}

class _FingerprintScannerPageState extends State<FingerprintScannerPage> {
  bool _isScanning = false;
  String _status = 'Prêt à scanner';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Scanner empreinte')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue[50],
                border: Border.all(color: Colors.blue, width: 3),
              ),
              child: Icon(
                Icons.fingerprint,
                size: 100,
                color: _isScanning ? Colors.blue : Colors.grey,
              ),
            ),
            SizedBox(height: 30),
            Text(
              _status,
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            if (_isScanning)
              CircularProgressIndicator(),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _isScanning ? null : _startScan,
              child: Text(_isScanning ? 'Scan en cours...' : 'Démarrer le scan'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {
                // Retour à la recherche manuelle
                Navigator.pop(context);
              },
              child: Text('Recherche manuelle'),
            ),
          ],
        ),
      ),
    );
  }

  void _startScan() async {
    setState(() {
      _isScanning = true;
      _status = 'Scan en cours...';
    });

    // Simuler le scan d'empreinte
    await Future.delayed(Duration(seconds: 3));

    // Simuler un patient trouvé
    final foundPatient = {
      'name': 'Jean Martin',
      'code': 'AB123CDE',
      'birthDate': '15/05/1980'
    };

    setState(() {
      _isScanning = false;
      _status = 'Patient trouvé!';
    });

    // Afficher les résultats
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Patient identifié'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nom: ${foundPatient['name']}'),
            Text('Code: ${foundPatient['code']}'),
            Text('Date de naissance: ${foundPatient['birthDate']}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('ANNULER'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Fermer dialog
              Navigator.pushReplacementNamed(
                context,
                '/medical_record_detail',
                arguments: foundPatient,
              );
            },
            child: Text('VOIR LE CARNET'),
          ),
        ],
      ),
    );
  }
}