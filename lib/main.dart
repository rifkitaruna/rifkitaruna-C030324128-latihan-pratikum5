import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pertemuan 5',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      ),

      
      themeMode: ThemeMode.system,
      home: ProfilPage(),
    );
  }
}

class ProfilPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profil Saya'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // FOTO PROFIL (AMAN - TANPA ASSET)
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/sample.jpeg'),
),
              
            SizedBox(height: 16),

            // NAMA
            Text(
              'C030324087 - M. Rifki Taruna',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            // BIO
            Text(
              'Flutter Developer | Tech Enthusiast\nMahasiswa Teknik Informatika Poliban',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),

            SizedBox(height: 24),

            // INFO
            _buildInfoCard(
              icon: Icons.email,
              title: 'Email',
              value: 'rifkitaruna5@gmail.com',
            ),
            SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.phone,
              title: 'Telepon',
              value: '+62 831-5933-0945',
            ),
            SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.location_on,
              title: 'Lokasi',
              value: 'Banjarmasin, Indonesia',
            ),
            SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.web,
              title: 'Website',
              value: 'www.C030324128.com',
            ),
            SizedBox(height: 12),

            _buildInfoCard(
              icon: FontAwesomeIcons.instagram,
              title: 'Instagram',
              value: '@rifqiitaruna',
            ),

            SizedBox(height: 24),

            // BUTTON
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.edit),
                    label: Text('Edit Profil'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.logout),
                    label: Text('Logout'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}