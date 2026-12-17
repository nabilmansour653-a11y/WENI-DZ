
import '../models/neighborhood.dart';

class NeighborhoodService {
  final List<Neighborhood> _neighborhoods = [];

  List<Neighborhood> get allNeighborhoods =>
      List.unmodifiable(_neighborhoods);

  void addNeighborhood(Neighborhood neighborhood) {
    final exists = _neighborhoods.any(
      (item) => item.id == neighborhood.id,
    );

    if (!exists) {
      _neighborhoods.add(neighborhood);
    }
  }

  Neighborhood? findById(String id) {
    for (final neighborhood in _neighborhoods) {
      if (neighborhood.id == id) {
        return neighborhood;
      }
    }
    return null;
  }

  List<Neighborhood> search(String query) {
    final value = query.trim().toLowerCase();

    if (value.isEmpty) return allNeighborhoods;

    return _neighborhoods.where((item) {
      return item.name.toLowerCase().contains(value) ||
          item.wilaya.toLowerCase().contains(value) ||
          item.municipality.toLowerCase().contains(value);
    }).toList();
  }

  bool removeNeighborhood(String id) {
    return _neighborhoods.removeWhere(
      (item) => item.id == id,
    ) > 0;
  }
}
