import 'package:complaints_app/datasource/model/complain_model.dart';
import 'package:complaints_app/presentation/screens/ComplaintDetails_Screen.dart';
import 'package:flutter/material.dart';

Widget MyCompsWidget(BuildContext context, Complaint comp) {
  Color getStatusColor(String status) {
    switch (status) {
      case "resolved":
        return const Color.fromRGBO(76, 175, 80, 1);
      case "pending":
        return const Color.fromRGBO(255, 152, 0, 1);
      case "in_process":
        return const Color.fromRGBO(33, 150, 243, 1);
      case "rejected":
        return const Color.fromRGBO(244, 67, 54, 1);
      default:
        return Colors.grey;
    }
  }

  /// ترجمة الحالة للعرض بالعربي
  String getStatusText(String status) {
    switch (status) {
      case "resolved":
        return "تم حلها";
      case "pending":
        return "قيد الانتظار";
      case "in_process":
        return "قيد المعالجة";
      case "rejected":
        return "مرفوضة";
      default:
        return "غير معروفة";
    }
  }

  String? imageUrl = comp.media.isNotEmpty ? comp.media.first.url : null;

  return InkWell(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ComplaintDetailsScreen(complaintId: comp.id),
        ),
      );
    },
    child: Container(
      margin: EdgeInsets.only(top: 10),
      height: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        color: Colors.white,
      ),
      child: Row(
        children: [
          if (imageUrl != null && imageUrl.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.image_not_supported, size: 40),
                ),
              ),
            ),

          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    comp.type,
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    comp.location,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                  ),
                  SizedBox(height: 10),
                  Text(
                    getStatusText(comp.status),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: getStatusColor(comp.status),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
