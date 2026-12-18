import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/aktivitas_sehat.dart';
import '../repositories/aktivitas_repository.dart';

class AktivitasFormPage extends StatefulWidget {
  final AktivitasSehat? existing; // null = tambah, ada = edit
  const AktivitasFormPage({super.key, this.existing});

  @override
  State<AktivitasFormPage> createState() => _AktivitasFormPageState();
}

class _AktivitasFormPageState extends State<AktivitasFormPage> {
  final _repo = AktivitasRepository();
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaCtrl;
  late final TextEditingController _durasiCtrl;
  late final TextEditingController _catatanCtrl;
  late DateTime _tanggal;
  bool _saving = false;

  static const _quickDurations = [15, 30, 45, 60];

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _namaCtrl = TextEditingController(text: e?.namaAktivitas ?? '');
    _durasiCtrl = TextEditingController(text: e?.durasiMenit.toString() ?? '');
    _catatanCtrl = TextEditingController(text: e?.catatan ?? '');
    _tanggal = e?.tanggal ?? DateTime.now();
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _durasiCtrl.dispose();
    _catatanCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _tanggal,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (d != null) setState(() => _tanggal = d);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final data = AktivitasSehat(
      id: widget.existing?.id,
      namaAktivitas: _namaCtrl.text.trim(),
      durasiMenit: int.parse(_durasiCtrl.text.trim()),
      catatan: _catatanCtrl.text.trim().isEmpty ? null : _catatanCtrl.text.trim(),
      tanggal: _tanggal,
    );
    try {
      if (widget.existing == null) {
        await _repo.create(data);
      } else {
        await _repo.update(data);
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Ubah Aktivitas' : 'Tambah Aktivitas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _namaCtrl,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Nama aktivitas',
                      hintText: 'Mis. Jogging, Bersepeda, Yoga',
                      prefixIcon: Icon(Icons.fitness_center_rounded),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _durasiCtrl,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Durasi (menit)',
                      hintText: 'Mis. 30',
                      prefixIcon: Icon(Icons.timer_outlined),
                    ),
                    validator: (v) {
                      final n = int.tryParse(v ?? '');
                      return (n == null || n <= 0)
                          ? 'Masukkan angka > 0'
                          : null;
                    },
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: _quickDurations.map((m) {
                      return ActionChip(
                        label: Text('$m mnt'),
                        onPressed: () =>
                            setState(() => _durasiCtrl.text = m.toString()),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _catatanCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Catatan (opsional)',
                      hintText: 'Tambahkan detail singkat...',
                      prefixIcon: Icon(Icons.notes_rounded),
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 14),
                  InkWell(
                    onTap: _pickDate,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_rounded,
                            color: Color(0xFF0D9488),
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tanggal Aktivitas',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  DateFormat('dd MMM yyyy').format(_tanggal),
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: Color(0xFF94A3B8),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: _saving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Simpan'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
