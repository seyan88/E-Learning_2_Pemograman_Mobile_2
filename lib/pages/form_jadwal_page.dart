import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../LOGIC/api_service.dart';
import '../LOGIC/models.dart';

class FormJadwalPage extends StatefulWidget {
  final User user;
  final List<Kategori> kategoriList;
  final Jadwal? jadwal;

  const FormJadwalPage({
    Key? key,
    required this.user,
    required this.kategoriList,
    this.jadwal,
  }) : super(key: key);

  @override
  State<FormJadwalPage> createState() => _FormJadwalPageState();
}

class _FormJadwalPageState extends State<FormJadwalPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _catatanController = TextEditingController();

  int? _selectedKategori;
  DateTime? _tanggalMulai;
  DateTime? _tanggalAkhir;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.jadwal != null) {
      _judulController.text = widget.jadwal!.judulJadwal;
      _catatanController.text = widget.jadwal!.catatan;
      _selectedKategori = widget.jadwal!.idKategori;
      _tanggalMulai = DateTime.parse(widget.jadwal!.tanggalMulai);
      _tanggalAkhir = DateTime.parse(widget.jadwal!.tanggalAkhir);
    }
  }

  @override
  void dispose() {
    _judulController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isMulai) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isMulai
          ? (_tanggalMulai ?? DateTime.now())
          : (_tanggalAkhir ?? _tanggalMulai ?? DateTime.now()),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        if (isMulai) {
          _tanggalMulai = DateTime(
            picked.year,
            picked.month,
            picked.day,
            _tanggalMulai?.hour ?? 0,
            _tanggalMulai?.minute ?? 0,
            _tanggalMulai?.second ?? 0,
          );

          if (_tanggalAkhir != null &&
              _tanggalAkhir!.isBefore(_tanggalMulai!)) {
            _tanggalAkhir = null;
          }
        } else {
          _tanggalAkhir = DateTime(
            picked.year,
            picked.month,
            picked.day,
            _tanggalAkhir?.hour ?? 0,
            _tanggalAkhir?.minute ?? 0,
            _tanggalAkhir?.second ?? 0,
          );
        }
      });
    }
  }

  Future<void> _selectTime(BuildContext context, bool isMulai) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        isMulai
            ? (_tanggalMulai ?? DateTime.now())
            : (_tanggalAkhir ?? DateTime.now()),
      ),
    );

    if (picked != null) {
      setState(() {
        if (isMulai && _tanggalMulai != null) {
          _tanggalMulai = DateTime(
            _tanggalMulai!.year,
            _tanggalMulai!.month,
            _tanggalMulai!.day,
            picked.hour,
            picked.minute,
            0,
          );
        } else if (!isMulai && _tanggalAkhir != null) {
          _tanggalAkhir = DateTime(
            _tanggalAkhir!.year,
            _tanggalAkhir!.month,
            _tanggalAkhir!.day,
            picked.hour,
            picked.minute,
            0,
          );
        }
      });
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Pilih Tanggal';
    return DateFormat('yyyy-MM-dd').format(date);
  }

  String _formatDateTime(DateTime? date) {
    if (date == null) return '';
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedKategori == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih kategori terlebih dahulu'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (_tanggalMulai == null || _tanggalAkhir == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lengkapi tanggal mulai dan akhir'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final jadwal = Jadwal(
      id: widget.jadwal?.id,
      judulJadwal: _judulController.text.trim(),
      idKategori: _selectedKategori!,
      catatan: _catatanController.text.trim(),
      tanggalMulai: _formatDateTime(_tanggalMulai),
      tanggalAkhir: _formatDateTime(_tanggalAkhir),
      idUser: widget.user.idUser,
    );

    final result = widget.jadwal == null
        ? await ApiService.insertJadwal(jadwal)
        : await ApiService.updateJadwal(jadwal);

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (result['status'] == 'success') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.jadwal == null
              ? 'Jadwal berhasil ditambahkan'
              : 'Jadwal berhasil diupdate'),
        ),
      );
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['message'] ?? 'Gagal menyimpan jadwal'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.jadwal != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Jadwal' : 'Tambah Jadwal'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _judulController,
              decoration: InputDecoration(
                labelText: 'Judul Jadwal',
                prefixIcon: const Icon(Icons.title),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) =>
                  value == null || value.isEmpty ? 'Judul tidak boleh kosong' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              value: _selectedKategori,
              decoration: InputDecoration(
                labelText: 'Kategori',
                prefixIcon: const Icon(Icons.category),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: widget.kategoriList.map((kategori) {
                return DropdownMenuItem(
                  value: kategori.id,
                  child: Text(kategori.namaKategori),
                );
              }).toList(),
              onChanged: (value) => setState(() => _selectedKategori = value),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _catatanController,
              decoration: InputDecoration(
                labelText: 'Catatan',
                prefixIcon: const Icon(Icons.note),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _selectDate(context, true),
                    icon: const Icon(Icons.calendar_today),
                    label: Text(_formatDate(_tanggalMulai)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _selectDate(context, false),
                    icon: const Icon(Icons.calendar_today),
                    label: Text(_formatDate(_tanggalAkhir)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _selectTime(context, true),
                    icon: const Icon(Icons.access_time),
                    label: const Text('Jam Mulai'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _selectTime(context, false),
                    icon: const Icon(Icons.access_time),
                    label: const Text('Jam Akhir'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _submit,
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : Text(isEdit ? 'Update Jadwal' : 'Simpan Jadwal'),
            ),
          ],
        ),
      ),
    );
  }
}
