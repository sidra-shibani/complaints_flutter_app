class NotificationsResponse {
  final List<AppNotification> notifications;

  NotificationsResponse({required this.notifications});

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) {
    final list = json['data'] as List<dynamic>?;

    return NotificationsResponse(
      notifications: list != null
          ? list.map((e) => AppNotification.fromJson(e)).toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {"data": notifications.map((e) => e.toJson()).toList()};
  }
}

class AppNotification {
  final String id;
  final String type;
  final String notifiableType;
  final int notifiableId;
  final NotificationPayload payload;
  final DateTime? readAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  AppNotification({
    required this.id,
    required this.type,
    required this.notifiableType,
    required this.notifiableId,
    required this.payload,
    required this.readAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] ?? "",
      type: json['type'] ?? "",
      notifiableType: json['notifiable_type'] ?? "",
      notifiableId: json['notifiable_id'] ?? 0,
      payload: NotificationPayload.fromJson(json['data'] ?? {}),
      readAt: json['read_at'] != null
          ? DateTime.tryParse(json['read_at'])
          : null,
      createdAt: DateTime.tryParse(json['created_at'] ?? "") ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? "") ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "type": type,
      "notifiable_type": notifiableType,
      "notifiable_id": notifiableId,
      "data": payload.toJson(),
      "read_at": readAt?.toIso8601String(),
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt.toIso8601String(),
    };
  }

  /// Helper (مهم للـ UI)
  bool get isUnread => readAt == null;
}

class NotificationPayload {
  final String type;
  final int complaintId;
  final String referenceNumber;
  final String status;
  final String message;

  NotificationPayload({
    required this.type,
    required this.complaintId,
    required this.referenceNumber,
    required this.status,
    required this.message,
  });

  factory NotificationPayload.fromJson(Map<String, dynamic> json) {
    return NotificationPayload(
      type: json['type'] ?? "",
      complaintId: json['complaint_id'] ?? 0,
      referenceNumber: json['reference_number'] ?? "",
      status: json['status'] ?? "",
      message: json['message'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "complaint_id": complaintId,
      "reference_number": referenceNumber,
      "status": status,
      "message": message,
    };
  }
}
