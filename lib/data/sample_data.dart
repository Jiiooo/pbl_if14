// Offline sample content, shown when the original project server cannot be
// reached. Coordinates are approximate.
import 'models.dart';

const sampleCategories = [
  Category(id: 'landmark', name: 'Landmarks'),
  Category(id: 'religion', name: 'Places of worship'),
  Category(id: 'beach', name: 'Beaches'),
  Category(id: 'history', name: 'History'),
];

const _barelang = Destination(
  id: 'barelang',
  name: 'Barelang Bridge',
  address: 'Barelang, Batam, Riau Islands',
  description:
      'A chain of six bridges linking Batam, Rempang and Galang '
      'islands. The first span is one of the best known sights in Batam, '
      'especially around sunset.',
  latitude: 0.9800,
  longitude: 104.0410,
);

const _welcome = Destination(
  id: 'welcome',
  name: 'Welcome to Batam Sign',
  address: 'Batam Center, Batam, Riau Islands',
  description:
      'Large white letters on a green hillside overlooking Batam '
      'Center, a popular photo stop for first-time visitors.',
  latitude: 1.1255,
  longitude: 104.0580,
  asset: 'assets/images/bg1.png',
);

const _vihara = Destination(
  id: 'vihara',
  name: 'Maha Vihara Duta Maitreya',
  address: 'Sei Panas, Batam, Riau Islands',
  description:
      'A large Maitreya Buddhist temple complex that welcomes '
      'visitors. Dress modestly and keep quiet inside the prayer halls.',
  latitude: 1.1300,
  longitude: 104.0400,
);

const _mosque = Destination(
  id: 'mosque',
  name: 'Batam Grand Mosque',
  address: 'Batam Center, Batam, Riau Islands',
  description:
      'The city mosque in Batam Center, recognisable by its '
      'pyramid-shaped roof and separate minaret.',
  latitude: 1.1275,
  longitude: 104.0530,
);

const _melur = Destination(
  id: 'melur',
  name: 'Melur Beach',
  address: 'Galang, Batam, Riau Islands',
  description:
      'A sandy beach on Galang island, reached by driving across '
      'the Barelang bridges.',
  latitude: 0.8300,
  longitude: 104.1200,
);

const _campVietnam = Destination(
  id: 'camp',
  name: 'Vietnam Refugee Camp',
  address: 'Galang Island, Batam, Riau Islands',
  description:
      'The former camp that sheltered Vietnamese refugees from 1979 '
      'to 1996. Several buildings and memorials can still be visited.',
  latitude: 0.7500,
  longitude: 104.2100,
);

const sampleIconic = [_welcome, _barelang, _vihara, _campVietnam];

const sampleDestinations = <String, List<Destination>>{
  'landmark': [_welcome, _barelang],
  'religion': [_vihara, _mosque],
  'beach': [_melur],
  'history': [_campVietnam],
};
