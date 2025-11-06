class WallpaperModel {
  final int id;
  final String img;
  final String title;
  final String desc;
  final String text;

  WallpaperModel({
    required this.id,
    required this.img,
    required this.title,
    required this.desc,
    required this.text,
  });
}

 List<WallpaperModel> wallpaperModelList = [
   WallpaperModel(
     id: 1,
     title: 'Nature',
     img: 'assets/images/nature.jpg',
     desc: 'Mountains, Forest and Landscapes',
     text: '3 wallpapers'
   ),
   WallpaperModel(
       id: 2,
       title: 'Abstract',
       img: 'assets/images/abstract.jpg',
       desc: 'Modern Geometric and artistic design',
       text: '4 wallpapers'
   ),
   WallpaperModel(
       id: 3,
       title: 'Urban',
       img: 'assets/images/urban.jpg',
       desc: 'Cities, architecture and street',
       text: '6 wallpapers'
   ),
   WallpaperModel(
       id: 4,
       title: 'Space',
       img: 'assets/images/comos.jpg',
       desc: 'Cosmos, planets, and galaxies',
       text: '3 wallpapers'
   ),
   WallpaperModel(
       id: 5,
       title: 'Minimalist',
       img: 'assets/images/coffee.jpg',
       desc: 'Clean, simple, and elegant',
       text: '6 wallpapers'
   ),
   WallpaperModel(
       id: 6,
       title: 'Animals',
       img: 'assets/images/fox.jpg',
       desc: 'Wildlife and nature photography',
       text: '4 wallpapers'
   )
 ];
