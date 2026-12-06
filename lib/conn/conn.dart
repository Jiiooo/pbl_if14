const _base = 'https://exploreperjalanan.com/des/pblif14/koneksi_flutter';

final Uri iconicPlacesUrl = Uri.parse('$_base/get_iconic.php');
final Uri categoriesUrl = Uri.parse('$_base/read_category.php');

Uri destinationsUrl(String categoryId) => Uri.parse(
  '$_base/read_destinations.php',
).replace(queryParameters: {'id_category': categoryId});
