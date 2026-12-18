import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/aktivitas_sehat.dart';

class AktivitasRepository {
  final SupabaseClient _client = Supabase.instance.client;
  static const _table = 'aktivitas_sehat';

  // RLS otomatis hanya mengembalikan baris milik user yang login
  Future<List<AktivitasSehat>> getAll() async {
    final rows = await _client
        .from(_table)
        .select()
        .order('tanggal', ascending: false)
        .order('id', ascending: false);
    return rows.map<AktivitasSehat>(AktivitasSehat.fromMap).toList();
  }

  Future<void> create(AktivitasSehat a) => _client.from(_table).insert(a.toMap());

  Future<void> update(AktivitasSehat a) =>
      _client.from(_table).update(a.toMap()).eq('id', a.id!);

  Future<void> delete(int id) => _client.from(_table).delete().eq('id', id);
}
