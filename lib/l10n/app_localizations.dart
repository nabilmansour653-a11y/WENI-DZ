
class AppLocalizations {
  final String language;

  AppLocalizations(this.language);

  bool get isArabic => language == 'ar';

  String get appName => 'WENI DZ';

  String get slogan => isArabic
      ? 'بيع - شراء - تبادل - بكل سهولة'
      : 'Vendre - Acheter - Échanger - Facilement';

  String get sell => isArabic ? 'بيع' : 'Vendre';
  String get buy => isArabic ? 'شراء' : 'Acheter';
  String get exchange => isArabic ? 'تبادل' : 'Échanger';

  String get search => isArabic
      ? 'ابحث عن منتج أو خدمة...'
      : 'Rechercher un produit ou service...';

  String get categories =>
      isArabic ? 'الأقسام الرئيسية' : 'Catégories principales';

  String get neighborhood =>
      isArabic ? 'الحومة' : 'Quartier';

  String get trustedAds =>
      isArabic ? 'الإعلانات الموثوقة' : 'Annonces vérifiées';

  String get fashion =>
      isArabic ? 'الأناقة والإكسسوارات' : 'Mode et accessoires';

  String get electronics =>
      isArabic ? 'الإلكترونيات' : 'Électronique';

  String get home =>
      isArabic ? 'المنزل' : 'Maison';

  String get cars =>
      isArabic ? 'السيارات' : 'Véhicules';

  String get realEstate =>
      isArabic ? 'العقارات' : 'Immobilier';
}
