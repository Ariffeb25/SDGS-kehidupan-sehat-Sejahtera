class AktivitasSehat {
  final int? id;
  final String namaAktivitas;
  final int durasiMenit;
  final String? catatan;
  final DateTime tanggal;

  const AktivitasSehat({
    this.id,
    required this.namaAktivitas,
    required this.durasiMenit,
    this.catatan,
    required this.tanggal,
  });

  factory AktivitasSehat.fromMap(Map<String, dynamic> m) => AktivitasSehat(
    id: m['id'] as int,
    namaAktivitas: m['nama_aktivitas'] as String,
    durasiMenit: m['durasi_menit'] as int,
    catatan: m['catatan'] as String?,
    tanggal: DateTime.parse(m['tanggal'] as String),
  );

  // user_id TIDAK dikirim: diisi otomatis oleh default auth.uid()
  Map<String, dynamic> toMap() => {
    'nama_aktivitas': namaAktivitas,
    'durasi_menit': durasiMenit,
    'catatan': catatan,
    'tanggal': tanggal.toIso8601String().substring(0, 10),
  };
}
