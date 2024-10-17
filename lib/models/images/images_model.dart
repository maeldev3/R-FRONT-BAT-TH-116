// class ImageModel {
//   final int id;
//   final String imageableType;
//   final int imageableId;
//   final String filename;
//   final String path;
//   final int size;
//   final String mimeType;
//   final String url;
//   final int status;

//   ImageModel({
//     required this.id,
//     required this.imageableType,
//     required this.imageableId,
//     required this.filename,
//     required this.path,
//     required this.size,
//     required this.mimeType,
//     required this.url,
//     required this.status,
//   });

//   factory ImageModel.fromJson(Map<String, dynamic> json) {
//     return ImageModel(
//       id: json['id'],
//       imageableType: json['imageable_type'],
//       imageableId: json['imageable_id'],
//       filename: json['filename'],
//       path: json['path'],
//       size: json['size'],
//       mimeType: json['mime_type'],
//       url: json['url'],
//       status: json['status'],
//     );
//   }
// }

// class ImageModel {
//   final int id;
//   final String imageableType;
//   final int imageableId;
//   final String filename;
//   final String path;
//   final int size;
//   final String mimeType;
//   final String url;
//   final int status;

//   ImageModel({
//     required this.id,
//     required this.imageableType,
//     required this.imageableId,
//     required this.filename,
//     required this.path,
//     required this.size,
//     required this.mimeType,
//     required this.url,
//     required this.status,
//   });

//   factory ImageModel.fromJson(Map<String, dynamic> json) {
//     return ImageModel(
//       id: json['id'],
//       imageableType: json['imageable_type'],
//       imageableId: json['imageable_id'],
//       filename: json['filename'],
//       path: json['path'],
//       size: json['size'],
//       mimeType: json['mime_type'],
//       url: json['url'],
//       status: json['status'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'imageable_type': imageableType,
//       'imageable_id': imageableId,
//       'filename': filename,
//       'path': path,
//       'size': size,
//       'mime_type': mimeType,
//       'url': url,
//       'status': status,
//     };
//   }
// }

class GarageImage {
  final String url;

  GarageImage({required this.url});

  factory GarageImage.fromJson(Map<String, dynamic> json) {
    return GarageImage(
      url: json['url'],
    );
  }

  // Méthode toJson pour convertir l'image en JSON
  Map<String, dynamic> toJson() {
    return {
      'url': url,
    };
  }
}
