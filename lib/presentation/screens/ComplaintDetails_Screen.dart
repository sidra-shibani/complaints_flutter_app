import 'package:complaints_app/bussiness/complaint_cubit.dart/complaints_state.dart';
import 'package:complaints_app/bussiness/complaint_cubit.dart/getallcomp_cubit.dart';
import 'package:complaints_app/const/colors.dart';
import 'package:complaints_app/datasource/model/onecomplaint_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_file/open_file.dart';

class ComplaintDetailsScreen extends StatelessWidget {
  final int complaintId;

  const ComplaintDetailsScreen({required this.complaintId, super.key});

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

  String fixUrl(String url) {
    // إذا كان الرابط يحتوي 127.0.0.1 → استبداله
    if (url.contains('127.0.0.1')) {
      return url.replaceAll('127.0.0.1', '10.0.2.2');
    }

    // إذا بدأ بـ /storage
    if (url.startsWith('/storage')) {
      return 'http://10.0.2.2:8000$url';
    }

    // إذا بدأ بـ /
    if (url.startsWith('/')) {
      return 'http://10.0.2.2:8000$url';
    }

    return url;
  }

  String normalizeUrl(String url) {
    // تجاهل أي file://
    if (url.startsWith('file://')) {
      return '';
    }

    // إذا كان الرابط كامل
    if (url.startsWith('http')) {
      return url.replaceAll('127.0.0.1', '10.0.2.2');
    }

    // إذا كان مسار نسبي
    if (url.startsWith('/')) {
      return 'http://10.0.2.2:8000$url';
    }

    return 'http://10.0.2.2:8000/$url';
  }

  @override
  Widget build(BuildContext context) {
    context.read<MycompCubit>().fetchComplaintById(complaintId);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "تفاصيل الشكوى",
          style: TextStyle(color: AppColors.darkgreen),
        ),
        backgroundColor: AppColors.background,
      ),
      body: BlocBuilder<MycompCubit, ComplaintsState>(
        builder: (context, state) {
          if (state is CompLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SingleComplaintLoaded) {
            final oneComplaint comp = state.response.complaint;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// الصور
                      if (comp.media.any((m) => m.mediaType == "image"))
                        SizedBox(
                          height: 200,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: comp.media
                                .where((m) => m.mediaType == "image")
                                .length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 10),
                            itemBuilder: (context, index) {
                              final imageMedia = comp.media
                                  .where((m) => m.mediaType == "image")
                                  .toList()[index];
                              return GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => Dialog(
                                      child: Image.network(
                                        fixUrl(imageMedia.url!),
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  );
                                },

                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    normalizeUrl(imageMedia.url!),
                                    errorBuilder: (_, __, ___) => const Icon(
                                      Icons.broken_image,
                                      size: 50,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 20),

                      /// الملفات
                      if (comp.media.any((m) => m.mediaType == "document"))
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "الملفات المرفقة:",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...comp.media
                                .where((m) => m.mediaType == "document")
                                .map(
                                  (file) => GestureDetector(
                                    onTap: () {
                                      OpenFile.open(normalizeUrl(file.url!));
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.symmetric(
                                        vertical: 4,
                                      ),
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: AppColors.background,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.attach_file),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              file.originalName ?? "ملف",
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ],
                        ),
                      const SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          "رقم الشكوى ${comp.id}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      /// تفاصيل الشكوى
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          "${comp.type} ",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          comp.location,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          comp.body,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      /// الحالة
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            getStatusText(comp.status),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: getStatusColor(comp.status),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          }

          return const Center(child: Text("لم يتم العثور على الشكوى"));
        },
      ),
    );
  }
}
