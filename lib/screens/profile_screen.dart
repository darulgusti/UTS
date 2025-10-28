import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Data profil awal
  String fullName = "John Doe";  // Ganti dengan data yang sesuai
  String email = "johndoe@example.com";  // Ganti dengan data yang sesuai

  // Controller untuk TextField edit
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool _isEditing = false;  // Menandakan apakah kita dalam mode edit

  // Fungsi untuk mengaktifkan mode edit
  void _startEditing() {
    setState(() {
      _isEditing = true;
    });
    _fullNameController.text = fullName;
    _emailController.text = email;
  }

  // Fungsi untuk menyimpan perubahan
  void _saveChanges() {
    setState(() {
      fullName = _fullNameController.text;
      email = _emailController.text;
      _isEditing = false;
    });
  }

  // Fungsi untuk membatalkan perubahan
  void _cancelEditing() {
    setState(() {
      _isEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil Pengguna',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2196F3), Color(0xFF21CBF3)],  // Biru ke Putih
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profil Picture (Optional)
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue,
                  child: Icon(
                    Icons.account_circle,
                    size: 80,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Card untuk menampilkan data profil
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                margin: EdgeInsets.zero,  // Menghilangkan margin pada kiri dan kanan
                child: Container(
                  width: double.infinity,  // Agar Card memenuhi lebar layar
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,  // Menyelaraskan text ke kiri
                    children: [
                      const SizedBox(height: 12),
                      // Nama Lengkap
                      Text(
                        'Nama Lengkap:',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.left,  // Teks rata kiri
                      ),
                      const SizedBox(height: 8),
                      // Tampilkan atau Edit Nama Lengkap
                      _isEditing
                          ? TextField(
                              controller: _fullNameController,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Nama Lengkap',
                              ),
                            )
                          : Text(
                              fullName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                      const SizedBox(height: 24),

                      // Email
                      Text(
                        'Email:',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.left,  // Teks rata kiri
                      ),
                      const SizedBox(height: 8),
                      // Tampilkan atau Edit Email
                      _isEditing
                          ? TextField(
                              controller: _emailController,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Email',
                              ),
                            )
                          : Text(
                              email,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Tombol Edit Profil
              _isEditing
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: _saveChanges,
                          child: const Text('Simpan Perubahan'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: _cancelEditing,
                          child: const Text('Batal'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ],
                    )
                  : ElevatedButton(
                      onPressed: _startEditing,
                      child: const Text('Edit Profil'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
              const SizedBox(height: 20),
              // Tombol Logout
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/');
                },
                child: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
