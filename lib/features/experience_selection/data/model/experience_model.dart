import 'package:equatable/equatable.dart';

class Experience extends Equatable {
  final int id;
  final String name;
  final String imageUrl;
  final String iconUrl;

  const Experience({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.iconUrl,
  });

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      id: json['id'],
      name: json['name'],
      // The images show a stamp with text AND an icon.
      // Let's assume 'image_url' is the main visual (stamp bg)
      // and 'icon_url' is the center icon.
      // The prompt says "use image_url as background"
      // Let's assume `image_url` is the whole stamp graphic.
      imageUrl: json['image_url'],
      iconUrl: json['icon_url'],
    );
  }

  @override
  List<Object?> get props => [id, name, imageUrl, iconUrl];
}
