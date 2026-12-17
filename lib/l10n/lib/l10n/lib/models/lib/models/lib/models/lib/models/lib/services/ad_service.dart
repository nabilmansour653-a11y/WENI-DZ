
import '../models/ad.dart';

class AdService {
  final List<Ad> _ads = [];

  List<Ad> get allAds => List.unmodifiable(_ads);

  List<Ad> get verifiedAds =>
      _ads.where((ad) => ad.isVerified).toList();

  void addAd(Ad ad) {
    _ads.add(ad);
  }

  bool removeAd(String id) {
    final index = _ads.indexWhere((ad) => ad.id == id);

    if (index == -1) return false;

    _ads.removeAt(index);
    return true;
  }

  List<Ad> searchAds(String query) {
    final value = query.trim().toLowerCase();

    if (value.isEmpty) return allAds;

    return _ads.where((ad) {
      return ad.title.toLowerCase().contains(value) ||
          ad.description.toLowerCase().contains(value) ||
          ad.category.toLowerCase().contains(value) ||
          ad.location.toLowerCase().contains(value);
    }).toList();
  }

  List<Ad> filterByType(AdType type) {
    return _ads.where((ad) => ad.type == type).toList();
  }

  List<Ad> filterByLocation(String location) {
    return _ads
        .where((ad) => ad.location == location)
        .toList();
  }
}
