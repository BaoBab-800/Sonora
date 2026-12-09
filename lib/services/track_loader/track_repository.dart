import 'package:hive/hive.dart';

import 'package:sonora/data/player_controller/track.dart';

class TrackRepository {
  final Box<Track> _box;
  TrackRepository(this._box);

  Future<void> saveAll(List<Track> tracks) async {
    final map = {for (final t in tracks) t.id: t};
    final removedIds = _box.keys
        .whereType<String>()
        .where((id) => !map.containsKey(id))
        .toList();
    if (removedIds.isNotEmpty) await _box.deleteAll(removedIds);
    await _box.putAll(map);
  }

  Track? getById(String id) => _box.get(id);

  List<Track> getAll() => _box.values.toList();
}
