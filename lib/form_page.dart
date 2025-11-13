import 'package:flutter/material.dart';
import 'result_page.dart'; // Impor halaman hasil

class FormPage extends StatefulWidget {
  const FormPage({Key? key}) : super(key: key);

  @override
  _FormPageState createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  // GlobalKey untuk mengidentifikasi Form kita
  final _formKey = GlobalKey<FormState>(); //

  // ========================================================
  // STATE MANAGEMENT MENGGUNAKAN setState()
  // Kita simpan data input di dalam variabel state, bukan controller
  String _nama = '';
  String _email = '';
  String _umur = '';
  String _jurusan = '';
  final List<String> _jurusanOptions = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Ilmu Komputer',
    'Teknik Elektro',
    'Manajemen',
  ];
  // ========================================================

  // Fungsi untuk dipanggil saat tombol "Kirim" ditekan
  void _submitForm() {
    // validasi() akan memicu validator di setiap TextFormField
    if (_formKey.currentState!.validate()) { //
      // Jika form valid, kita panggil save() pada Form
      // Ini akan memicu onSaved di setiap field
      _formKey.currentState!.save();

      // Pindah ke Halaman 3 (ResultPage) sambil membawa data
      // Data diambil dari variabel state
      Navigator.push( //
        context,
        MaterialPageRoute(
          builder: (context) => ResultPage( //
            nama: _nama,
            email: _email,
            umur: _umur,
            jurusan: _jurusan,
          ),
        ),
      );
    }
  }

  // Reset semua field di form (state + Form widget)
  void _resetForm() {
    _formKey.currentState?.reset();
    setState(() {
      _nama = '';
      _email = '';
      _umur = '';
      _jurusan = '';
    });
  }

  // Tampilkan dialog konfirmasi sebelum mereset
  Future<void> _confirmReset() async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Konfirmasi'),
        content: Text('Reset semua field pada form?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      _resetForm();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Form Input Data'), //
      ),
      // Gunakan Form widget untuk validasi
      body: Form(
        key: _formKey,
        child: Padding( //
          padding: const EdgeInsets.all(16.0),
          child: Column( //
            children: [
              // Field 1: Nama
              TextFormField( //
                decoration: InputDecoration(labelText: 'Nama'), //
                // Saat data diubah, panggil setState() 
                onSaved: (String? value) {
                  setState(() {
                    _nama = value ?? '';
                  });
                },
                validator: (value) { //
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong'; // Aturan 1
                  }
                  if (value.length < 3) {
                    return 'Nama minimal 3 karakter'; // Aturan 2
                  }
                  return null;
                },
              ),
              // Field 2: Email
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'), //
                keyboardType: TextInputType.emailAddress,
                // Saat data diubah, panggil setState() 
                onSaved: (String? value) {
                  setState(() {
                    _email = value ?? '';
                  });
                },
                validator: (value) { //
                  if (value == null || value.isEmpty) {
                    return 'Email tidak boleh kosong'; // Aturan 1
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'Format email tidak valid'; // Aturan 2
                  }
                  return null;
                },
              ),
              // Field 3: Umur
              TextFormField(
                decoration: InputDecoration(labelText: 'Umur'), //
                keyboardType: TextInputType.number,
                // Saat data diubah, panggil setState() 
                onSaved: (String? value) {
                  setState(() {
                    _umur = value ?? '';
                  });
                },
                validator: (value) { //
                  if (value == null || value.isEmpty) {
                    return 'Umur tidak boleh kosong'; // Aturan 1
                  }
                  if (int.tryParse(value) == null) {
                    return 'Umur harus berupa angka'; // Aturan 2
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),
              // Field 4: Jurusan (Dropdown)
              DropdownButtonFormField<String>(
                decoration: InputDecoration(labelText: 'Jurusan'),
                items: _jurusanOptions
                    .map((j) => DropdownMenuItem<String>(
                          value: j,
                          child: Text(j),
                        ))
                    .toList(),
                value: _jurusan.isEmpty ? null : _jurusan,
                onChanged: (String? value) {
                  setState(() {
                    _jurusan = value ?? '';
                  });
                },
                onSaved: (String? value) {
                  setState(() {
                    _jurusan = value ?? '';
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Jurusan tidak boleh kosong';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: _submitForm,
                    child: Text('Kirim'),
                  ),
                  OutlinedButton(
                    onPressed: _confirmReset,
                    child: Text('Reset'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}