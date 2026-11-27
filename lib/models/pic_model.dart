class PicModel {
  final String id;
  final String author;
  final int imageHeight;
  final int imageWidth;
  final String imageUrl;
  final String downloadUrl;

  PicModel({
    required this.id,
    required this.author,
    required this.imageHeight,
    required this.imageWidth,
    required this.imageUrl,
    required this.downloadUrl,
  });

  factory PicModel.fromJson(Map<String, dynamic> json) {
    return PicModel(
      id: json['id']?.toString() ?? '',
      author: json['author'] ?? '',
      imageHeight: json['height'] ?? 0,
      imageWidth: json['width'] ?? 0,
      imageUrl: json['url'] ?? '',
      downloadUrl: json['download_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'author': author,
      'height': imageHeight,
      'width': imageWidth,
      'url': imageUrl,
      'download_url': downloadUrl,
    };
  }
}