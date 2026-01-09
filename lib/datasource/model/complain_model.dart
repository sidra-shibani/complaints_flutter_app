class ComplaintResponse {
  final String message;
  final String reference;
  final Complaint complaint;

  ComplaintResponse({
    required this.message,
    required this.reference,
    required this.complaint,
  });

  factory ComplaintResponse.fromJson(Map<String, dynamic> json) {
    return ComplaintResponse(
      message: json['message'] ?? "",
      reference: json['reference'] ?? "",
      complaint: Complaint.fromJson(json['complaint'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "reference": reference,
      "complaint": complaint.toJson(),
    };
  }
}

class MyComplaintsResponse {
  final List<Complaint> data;

  MyComplaintsResponse({required this.data});

  factory MyComplaintsResponse.fromJson(Map<String, dynamic> json) {
    final list = json['complaints'] as List<dynamic>?;
    return MyComplaintsResponse(
      data: list != null
          ? list.map((item) => Complaint.fromJson(item)).toList()
          : [],
    );
  }
}

class Complaint {
  final int id;
  final String referenceNumber;
  final String type;
  final int gov;
  final String location;
  final String body;
  final String status;
  final List<MediaItem> media;

  Complaint({
    required this.id,
    required this.referenceNumber,
    required this.type,
    required this.gov,
    required this.location,
    required this.body,
    required this.status,
    required this.media,
  });
  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      referenceNumber: json['reference_number']?.toString() ?? "",
      type: json['type']?.toString() ?? "",
      gov: json['gov_id'] is int
          ? json['gov_id']
          : int.tryParse(json['gov_id'].toString()) ?? 0,
      location: json['location']?.toString() ?? "",
      body: json['body']?.toString() ?? "",
      status: json['status']?.toString() ?? "",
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
      "gov_id": gov,
      "location": location,
      "body": body,
      "status": status,
      "media": media.map((e) => e.toJson()).toList(),
    };
  }
}

class MediaItem {
  final String mediaType;
  final String originalName;
  final String url;

  MediaItem({
    required this.mediaType,
    required this.originalName,
    required this.url,
  });

  factory MediaItem.fromJson(Map<String, dynamic> json) {
    return MediaItem(
      mediaType: json['media_type']?.toString() ?? "",
      originalName: json['original_name']?.toString() ?? "",
      url: json['url']?.toString() ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {'media_type': mediaType, 'original_name': originalName, 'url': url};
  }
}

class UpdateStatusResponse {
  final String message;
  final Complaint complaint;

  UpdateStatusResponse({required this.message, required this.complaint});

  factory UpdateStatusResponse.fromJson(Map<String, dynamic> json) {
    return UpdateStatusResponse(
      message: json['message'] ?? "",
      complaint: Complaint.fromJson(json['complaint'] ?? {}),
    );
  }
}
