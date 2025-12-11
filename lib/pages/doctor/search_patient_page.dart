import 'package:flutter/material.dart';

class SearchPatientPage extends StatefulWidget {
  const SearchPatientPage({super.key});

  @override
  _SearchPatientPageState createState() => _SearchPatientPageState();
}

class _SearchPatientPageState extends State<SearchPatientPage> {
  final _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  List<Map<String, dynamic>> _allPatients = [
    {'name': 'Jean Martin', 'code': 'AB123CDE', 'birthDate': '15/05/1980'},
    {'name': 'Marie Curie', 'code': 'XY987ZWT', 'birthDate': '07/11/1992'},
    // ... autres patients
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rechercher un patient'),
        actions: [
          IconButton(
            icon: Icon(Icons.fingerprint),
            onPressed: () {
              Navigator.pushNamed(context, '/fingerprint_scanner');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Nom, prénom ou code patient...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: _searchResults.isEmpty && _searchController.text.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    itemCount: _searchResults.length,
                    itemBuilder: (context, index) {
                      final patient = _searchResults[index];
                      return Card(
                        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: ListTile(
                          leading: CircleAvatar(child: Icon(Icons.person)),
                          title: Text(patient['name']),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Code: ${patient['code']}'),
                              Text('Naissance: ${patient['birthDate']}'),
                            ],
                          ),
                          trailing: Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            Navigator.pushNamed(
                              context, 
                              '/medical_record_detail',
                              arguments: patient
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.search, size: 100, color: Colors.grey[300]),
        SizedBox(height: 20),
        Text(
          'Rechercher un patient',
          style: TextStyle(fontSize: 20, color: Colors.grey),
        ),
        SizedBox(height: 10),
        Text(
          'Entrez un nom, prénom ou code patient',
          style: TextStyle(color: Colors.grey),
        ),
        SizedBox(height: 30),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.pushNamed(context, '/fingerprint_scanner');
          },
          icon: Icon(Icons.fingerprint),
          label: Text('Scanner empreinte digitale'),
        ),
      ],
    );
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _searchResults = [];
      } else {
        _searchResults = _allPatients
            .where((patient) =>
                patient['name'].toLowerCase().contains(query.toLowerCase()) ||
                patient['code'].toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
}