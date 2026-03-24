import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {"name": "Police", "number": "100"},
    {"name": "Fire", "number": "101"},
    {"name": "Ambulance / Emergency", "number": "108"},
    {"name": "Women Helpline", "number": "1091"},
    {"name": "Child Helpline", "number": "1098"},
    {"name": "Road Accident Emergency", "number": "1033"},
    {"name": "Senior Citizen Helpline", "number": "14567"},
    {"name": "Poison Control", "number": "1066"},
    {"name": "Blood Bank Helpline", "number": "104"},
    {"name": "Mental Health Helpline", "number": "18005990019"},
    {"name": "Disaster Management / Relief", "number": "108"},
    {"name": "Unified Emergency", "number": "112"},
  ];

  void _callNumber(String number) async {
    final Uri url = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      print("Cannot call $number");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Emergency App"),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: Colors.white,
              margin: EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.redAccent,
                  child: Icon(Icons.phone, color: Colors.white),
                ),
                title: Text(
                  contacts[index]['name']!,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.red[900]),
                ),
                subtitle: Text(
                  contacts[index]['number']!,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[800]),
                ),
                trailing: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () => _callNumber(contacts[index]['number']!),
                  icon: Icon(Icons.call, color: Colors.white),
                  label: Text(
                    "Call",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}