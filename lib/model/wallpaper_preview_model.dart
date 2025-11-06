class WallpaperPreviewModel {
  final int id;
  final String image;
  final String title;
  final String desc;
  final String category; // Add category to filter wallpapers

  WallpaperPreviewModel(
      this.id, {
        required this.image,
        required this.title,
        required this.desc,
        required this.category, // Add this
      });
}

List<WallpaperPreviewModel> wallpaperPreviewList = [
  WallpaperPreviewModel(
    1,
    image: 'assets/images/nature1.jpg',
    title: 'Nature 1',
    desc: 'Nature',
    category: 'Nature', // Add category
  ),
  WallpaperPreviewModel(
    2,
    image: 'assets/images/nature2.jpg',
    title: 'Nature 2',
    desc: 'Nature',
    category: 'Nature',
  ),
  WallpaperPreviewModel(
    3,
    image: 'assets/images/nature3.jpg',
    title: 'Nature 3',
    desc: 'Nature',
    category: 'Nature',
  ),
  WallpaperPreviewModel(
    2,
    image: 'assets/images/nature4.jpg',
    title: 'Nature 4',
    desc: 'Nature',
    category: 'Nature',
  ),
  WallpaperPreviewModel(
    2,
    image: 'assets/images/nature5.jpg',
    title: 'Nature 5',
    desc: 'Nature',
    category: 'Nature',
  ),
  WallpaperPreviewModel(
    2,
    image: 'assets/images/nature6.jpg',
    title: 'Nature 6',
    desc: 'Nature',
    category: 'Nature',
  ),
  // Add more for other categories like 'Abstract', 'Urban', etc.
  WallpaperPreviewModel(
    1,
    image: 'assets/images/abstract.jpg',
    title: 'Abstract',
    desc: 'Abstract',
    category: 'Abstract',
  ),
  WallpaperPreviewModel(
    2,
    image: 'assets/images/abstract2.jpg',
    title: 'Abstract 2',
    desc: 'Abstract',
    category: 'Abstract',
  ),
  WallpaperPreviewModel(
    3,
    image: 'assets/images/abstract3.jpg',
    title: 'Abstract 3',
    desc: 'Abstract',
    category: 'Abstract',
  ),
  WallpaperPreviewModel(
    3,
    image: 'assets/images/abstract4.jpg',
    title: 'Abstract 4',
    desc: 'Abstract',
    category: 'Abstract',
  ),
  WallpaperPreviewModel(
    3,
    image: 'assets/images/abstract5.jpg',
    title: 'Abstract 5',
    desc: 'Abstract',
    category: 'Abstract',
  ),
  WallpaperPreviewModel(
    3,
    image: 'assets/images/abstract6.jpg',
    title: 'Abstract 6',
    desc: 'Abstract',
    category: 'Abstract',
  ),
  //urban
  WallpaperPreviewModel(
    1,
    image: 'assets/images/urban.jpg',
    title: 'Abstract 6',
    desc: 'Abstract',
    category: 'Urban',
  ),
  WallpaperPreviewModel(
    2,
    image: 'assets/images/urban2.jpg',
    title: 'Abstract 6',
    desc: 'Abstract',
    category: 'Urban',
  ),
  WallpaperPreviewModel(
    3,
    image: 'assets/images/urban3.jpg',
    title: 'Abstract 6',
    desc: 'Abstract',
    category: 'Urban',
  ),
  WallpaperPreviewModel(
    4,
    image: 'assets/images/urban4.jpg',
    title: 'Abstract 6',
    desc: 'Abstract',
    category: 'Urban',
  ),
  WallpaperPreviewModel(
    5,
    image: 'assets/images/urban5.jpg',
    title: 'Abstract 6',
    desc: 'Abstract',
    category: 'Urban',
  ),
  WallpaperPreviewModel(
    6,
    image: 'assets/images/urban6.jpg',
    title: 'Abstract 6',
    desc: 'Abstract',
    category: 'Urban',
  ),



];