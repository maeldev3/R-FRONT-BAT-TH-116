class ImageInfo {
  final int id;
  final String imageableType;
  final int imageableId;
  final String filename;
  final String path;
  final int size;
  final String mimeType;
  final String url;
  final int status;
  final String type;
  final DateTime createdAt;
  final DateTime updatedAt;

  ImageInfo({
    required this.id,
    required this.imageableType,
    required this.imageableId,
    required this.filename,
    required this.path,
    required this.size,
    required this.mimeType,
    required this.url,
    required this.status,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ImageInfo.fromJson(Map<String, dynamic> json) {
    return ImageInfo(
      id: json['id'],
      imageableType: json['imageable_type'],
      imageableId: json['imageable_id'],
      filename: json['filename'],
      path: json['path'],
      size: json['size'],
      mimeType: json['mime_type'],
      url: json['url'],
      status: json['status'],
      type: json['type'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  // Override toString() for better readability
  @override
  String toString() {
    return 'ImageInfo(id: $id, filename: $filename, url: $url, type: $type, status: $status)';
  }
}
