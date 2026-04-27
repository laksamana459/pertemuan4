import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Function(String summary, List<Map<String, String>> experiences) onSave;

  const BerandaPage({super.key, required this.onSave});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final _summaryController = TextEditingController();
  final _roleController = TextEditingController();
  final _companyController = TextEditingController();
  final _periodController = TextEditingController();
  final _descController = TextEditingController();

  List<Map<String, String>> _experiences = [];

  void _addExperience() {
    if (_roleController.text.isEmpty ||
        _companyController.text.isEmpty ||
        _periodController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Harap isi Role, Company, dan Period!")),
      );
      return;
    }

    setState(() {
      _experiences.add({
        'role': _roleController.text,
        'company': _companyController.text,
        'period': _periodController.text,
        'description': _descController.text,
      });
      _roleController.clear();
      _companyController.clear();
      _periodController.clear();
      _descController.clear();
    });
  }

  void _removeExperience(int index) {
    setState(() {
      _experiences.removeAt(index);
    });
  }

  void _saveData() {
    if (_summaryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Summary tidak boleh kosong!")),
      );
      return;
    }

    SimpleAlertDialog.show(
      context,
      assetImagepath: AnimatedImage.confirm,
      buttonsColor: Colors.green,
      title: AlertTitleText("Simpan Data?"),
      content: AlertContentText("Data akan ditampilkan di halaman Profile"),
      onConfirmButtonPressed: (ctx) {
        widget.onSave(_summaryController.text, _experiences);
        CherryToast.success(
          inheritThemeColors: true,
          title: Text("Data berhasil disimpan!"),
          borderRadius: 0,
        ).show(context);
        Navigator.pop(context);
      },
    );
  }

  @override
  void dispose() {
    _summaryController.dispose();
    _roleController.dispose();
    _companyController.dispose();
    _periodController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Beranda"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===== SUMMARY =====
            Row(
              children: [
                Icon(Icons.person_outline, color: Colors.blueAccent, size: 20),
                SizedBox(width: 8),
                Text(
                  "Summary",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2D3436),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                controller: _summaryController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Tuliskan ringkasan profil kamu...",
                  hintStyle: TextStyle(color: Colors.black38, fontSize: 13),
                  contentPadding: EdgeInsets.all(16),
                  border: InputBorder.none,
                ),
              ),
            ),

            SizedBox(height: 28),

            // ===== EXPERIENCE =====
            Row(
              children: [
                Icon(Icons.work_outline, color: Colors.blueAccent, size: 20),
                SizedBox(width: 8),
                Text(
                  "Experience",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2D3436),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _roleController,
                    decoration: InputDecoration(
                      labelText: "Role / Jabatan",
                      labelStyle: TextStyle(fontSize: 13, color: Colors.black45),
                      prefixIcon: Icon(Icons.badge_outlined, color: Colors.blueAccent, size: 20),
                      filled: true,
                      fillColor: Color(0xFFF5F6FA),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.blueAccent, width: 1.5),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _companyController,
                    decoration: InputDecoration(
                      labelText: "Nama Perusahaan",
                      labelStyle: TextStyle(fontSize: 13, color: Colors.black45),
                      prefixIcon: Icon(Icons.business_outlined, color: Colors.blueAccent, size: 20),
                      filled: true,
                      fillColor: Color(0xFFF5F6FA),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.blueAccent, width: 1.5),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _periodController,
                    decoration: InputDecoration(
                      labelText: "Periode (contoh: 2020 - 2022)",
                      labelStyle: TextStyle(fontSize: 13, color: Colors.black45),
                      prefixIcon: Icon(Icons.calendar_today_outlined, color: Colors.blueAccent, size: 20),
                      filled: true,
                      fillColor: Color(0xFFF5F6FA),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.blueAccent, width: 1.5),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _descController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: "Deskripsi (opsional)",
                      labelStyle: TextStyle(fontSize: 13, color: Colors.black45),
                      prefixIcon: Icon(Icons.notes_outlined, color: Colors.blueAccent, size: 20),
                      filled: true,
                      fillColor: Color(0xFFF5F6FA),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.blueAccent, width: 1.5),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _addExperience,
                      icon: Icon(Icons.add, color: Colors.blueAccent),
                      label: Text(
                        "Tambah Experience",
                        style: TextStyle(color: Colors.blueAccent),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.blueAccent),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16),

            // List experience yang sudah ditambahkan
            if (_experiences.isNotEmpty) ...[
              Text(
                "Experience yang ditambahkan:",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 8),
              ..._experiences.asMap().entries.map((entry) {
                int index = entry.key;
                Map<String, String> exp = entry.value;
                return Container(
                  margin: EdgeInsets.only(bottom: 10),
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.blueAccent.withOpacity(0.3),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exp['role'] ?? '',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: Color(0xFF2D3436),
                              ),
                            ),
                            Text(
                              exp['company'] ?? '',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.blueAccent,
                              ),
                            ),
                            Text(
                              exp['period'] ?? '',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black38,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => _removeExperience(index),
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.redAccent,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],

            SizedBox(height: 28),

            // ===== TOMBOL SIMPAN =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _saveData,
                icon: Icon(Icons.save_outlined, color: Colors.white),
                label: Text(
                  "Simpan ke Profile",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                ),
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}