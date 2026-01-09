class OneComplaintResponse {
  final oneComplaint complaint;

  OneComplaintResponse({required this.complaint});

  factory OneComplaintResponse.fromJson(Map<String, dynamic> json) {
    return OneComplaintResponse(
      complaint: oneComplaint.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {"data": complaint.toJson()};
  }
}

class oneComplaint {
  final int id;
  final String referenceNumber;
  final String type;
  final int govId;
  final String location;
  final String body;
  final String status;
  final List<MediaItem> media;

  oneComplaint({
    required this.id,
    required this.referenceNumber,
    required this.type,
    required this.govId,
    required this.location,
    required this.body,
    required this.status,
    required this.media,
  });

  factory oneComplaint.fromJson(Map<String, dynamic> json) {
    return oneComplaint(
      id: json['id'] ?? 0,
      referenceNumber: json['reference_number'] ?? "",
      type: json['type'] ?? "",
      govId: json['gov_id'] ?? 0,
      location: json['location'] ?? "",
      body: json['body'] ?? "",
      status: json['status'] ?? "",
      media: (json['media'] as List<dynamic>? ?? [])
          .map((e) => MediaItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "reference_number": referenceNumber,
      "type": type,
      "gov_id": govId,
      "location": location,
      "body": body,
      "status": status,
      "media": media.map((e) => e.toJson()).toList(),
    };
  }
}

class MediaItem {
  final String? mediaType;
  final String? originalName;
  final String? url;

  MediaItem({this.mediaType, this.originalName, this.url});

  factory MediaItem.fromJson(Map<String, dynamic> json) {
    return MediaItem(
      mediaType: json['media_type'] as String?,
      originalName: json['original_name'] as String?,
      url: json['url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {"media_type": mediaType, "original_name": originalName, "url": url};
  }
}
