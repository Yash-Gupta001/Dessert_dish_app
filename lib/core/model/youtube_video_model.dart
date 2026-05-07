class YouTubeVideo {
  final String title;
  final String videoUrl;
  final String thumbnailUrl;

  const YouTubeVideo({
    required this.title,
    required this.videoUrl,
    required this.thumbnailUrl,
  });
}

class VideoData {
  static const List<YouTubeVideo> dessertVideos = [
    YouTubeVideo(
      title: 'Choclate Cake',
      videoUrl: 'https://youtu.be/2XBvw_Ty-C0?si=Q-OnAtqdsGAQ9v0_',
      thumbnailUrl: 'https://www.shutterstock.com/image-photo/chocolate-cake-berries-600nw-394680466.jpg',
    ),

    YouTubeVideo(
      title: 'Strawberry Cake',
      videoUrl: 'https://youtu.be/MimTIyPbvVk?si=uW4cdHnjSASQSrMD',
      thumbnailUrl: 'https://images.unsplash.com/photo-1622621746668-59fb299bc4d7?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8c3RyYXdiZXJyeSUyMGNha2V8ZW58MHx8MHx8fDA%3D',
    ),

    YouTubeVideo(
      title: 'Chocolate Donuts',
      videoUrl: 'https://youtu.be/2csH1iROMK8?si=CajzwsfQCcdzPJ74',
      thumbnailUrl: 'https://t3.ftcdn.net/jpg/05/67/67/74/360_F_567677492_n4ig3xZYStM3tOuteqvs4rYFOfCgZAHI.jpg',
    ),

    YouTubeVideo(
      title: 'Cream Cupcakes',
      videoUrl: 'https://youtu.be/NOoVxIweTw0?si=aulj2Vx0zvr7tBr0',
      thumbnailUrl: 'https://i.pinimg.com/736x/ec/87/1f/ec871f5c4eab588460614a23ec583d0a.jpg',
    ),

    YouTubeVideo(
      title: 'Macaroons',
      videoUrl: 'https://youtu.be/ytpL6X_bpdA?si=a0njxsRlKFfFpyzE',
      thumbnailUrl: 'https://cdn.pixabay.com/photo/2024/03/22/16/47/ai-generated-8650096_640.jpg',
    ),

    YouTubeVideo(
      title: 'Lemon Cheesecake',
      videoUrl: 'https://youtu.be/c0AK3KA4828?si=7CyNDlmLiCYZRGNd',
      thumbnailUrl: 'https://img.freepik.com/free-photo/homemade-newyork-cheesecake-with-lemon-mint-healthy-organic-dessert-top-view_114579-9384.jpg',
    ),

    YouTubeVideo(
      title: 'Fruit Pie',
      videoUrl: 'https://youtu.be/Jrla4pYcavk?si=iGxJZvgZT20tke3H',
      thumbnailUrl: 'https://www.joyofbaking.com/images/facebook/fruittart.jpg',
    ),
  ];
}