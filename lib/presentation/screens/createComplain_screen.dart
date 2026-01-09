import 'dart:io';

import 'package:complaints_app/bussiness/complaint_cubit.dart/complaints_state.dart';
import 'package:complaints_app/bussiness/complaint_cubit.dart/createComp_cubit.dart';
import 'package:complaints_app/const/colors.dart';
import 'package:complaints_app/datasource/model/complain_model.dart';
import 'package:complaints_app/datasource/repository/complaint_repo.dart';
import 'package:complaints_app/presentation/screens/HomePage_screen.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_file/open_file.dart';

class ComplaintFormScreen extends StatefulWidget {
  @override
  _ComplaintFormScreenState createState() => _ComplaintFormScreenState();
}

class _ComplaintFormScreenState extends State<ComplaintFormScreen> {
  String? selectedService;
  String? autoDepartment;
  File? selectedImage;
  File? selectedFile;
  int? selectedDepartmentId;
  String? selectedDepartmentName;
  int currentStep = 0;

  final Map<String, Map<String, dynamic>> serviceDepartmentMap = {
    // الكهرباء
    "انقطاع الكهرباء": {"id": 5, "name": "شركة الكهرباء"},
    "الأعطال الفنية في العدادات": {"id": 5, "name": "شركة الكهرباء"},

    // المياه
    "انقطاع المياه": {"id": 6, "name": "مؤسسة المياه"},
    "تلوث مياه الشرب": {"id": 6, "name": "مؤسسة المياه"},

    // النظافة والبلدية
    "نظافة – قمامة": {"id": 7, "name": "البلدية"},
    "مشاكل الإنارة في الشوارع": {"id": 7, "name": "البلدية"},

    // الأشغال
    "حفر الطرق": {"id": 8, "name": "وزارة الأشغال"},
    "طرق غير صالحة للسير": {"id": 8, "name": "وزارة الأشغال"},

    // الصحة
    "مطاعم مخالفة": {"id": 9, "name": "وزارة الصحة"},

    // التجارة
    "غش تجاري": {"id": 10, "name": "وزارة التجارة"},
    "ارتفاع أسعار غير قانوني": {"id": 10, "name": "وزارة التجارة"},

    // الشرطة
    "سرقة": {"id": 11, "name": "الشرطة"},
    "اعتداء أو عنف": {"id": 11, "name": "الشرطة"},
    "مشاكل المرور": {"id": 11, "name": "الشرطة"},
    "حوادث السيارات": {"id": 11, "name": "الشرطة"},

    // الاتصالات
    "انقطاع الإنترنت": {"id": 12, "name": "شركة الاتصالات"},
    "مشاكل الهواتف الثابتة": {"id": 12, "name": "شركة الاتصالات"},
  };

  final Map<String, List<String>> governorates = {
    "دمشق": [
      "الميدان",
      "المزة",
      "كفرسوسة",
      "البرامكة",
      "الشعلان",
      "ركن الدين",
      "باب توما",
      "القصاع",
    ],

    "ريف دمشق": [
      "دوما",
      "جرمانا",
      "صحنايا",
      "قدسيا",
      "التل",
      "داريا",
      "الكسوة",
      "يبرود",
      "النبك",
    ],

    "حلب": [
      "الحمدانية",
      "السكري",
      "الأشرفية",
      "سيف الدولة",
      "صلاح الدين",
      "الأنصاري",
      "الجميلية",
      "الفرقان",
    ],

    "حمص": [
      "الوعر",
      "الزهراء",
      "كرم اللوز",
      "بابا عمرو",
      "الخالدية",
      "القصير",
      "تدمر",
    ],

    "حماة": ["المدينة", "السلمية", "محردة", "صوران", "طيبة الإمام", "كفر زيتا"],

    "اللاذقية": ["المدينة", "جبلة", "القرداحة", "الحفة", "رأس شمرا", "صلنفة"],

    "طرطوس": ["المدينة", "بانياس", "صافيتا", "الدريكيش", "الشيخ بدر"],

    "إدلب": ["المدينة", "معرة النعمان", "سراقب", "جسر الشغور", "خان شيخون"],

    "دير الزور": ["المدينة", "الميادين", "البوكمال", "العشارة", "القورية"],

    "الرقة": ["المدينة", "الطبقة", "تل أبيض", "المنصورة"],

    "الحسكة": ["المدينة", "القامشلي", "المالكية", "رأس العين", "تل تمر"],

    "درعا": ["المدينة", "نوى", "طفس", "ازرع", "الشيخ مسكين"],

    "السويداء": ["المدينة", "شهبا", "صلخد", "القريا", "عرى"],

    "القنيطرة": ["المدينة", "خان أرنبة", "جباتا الخشب", "مسعدة"],
  };

  String? selectedGovernorate;
  String? selectedArea;
  final TextEditingController addressController = TextEditingController();

  Future<void> pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      setState(() {
        selectedImage = File(result.files.single.path!);
      });
    }
  }

  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      setState(() {
        selectedFile = File(result.files.single.path!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateCompCubit(context.read<ComplaintRepo>()),
      child: BlocListener<CreateCompCubit, ComplaintsState>(
        listener: (context, state) {
          if (state is CrateComLoaded) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("تم إرسال الشكوى بنجاح")));

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => HomePageScreen()),
            );
          } else if (state is CompError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.background,
          ),
          body: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Builder(
              builder: (context) {
                final compCubit = context.read<CreateCompCubit>();

                return Directionality(
                  textDirection: TextDirection.rtl,
                  child: Form(
                    key: compCubit.formkey,
                    child: Stepper(
                      currentStep: currentStep,
                      type: StepperType.horizontal,
                      onStepContinue: () {
                        final compCubit = context.read<CreateCompCubit>();

                        bool stepValid = false;

                        if (currentStep == 0) {
                          stepValid =
                              selectedService != null &&
                              compCubit.descriptionController.text
                                  .trim()
                                  .isNotEmpty;

                          if (!stepValid) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("يرجى تعبئة نوع الشكوى والوصف"),
                              ),
                            );
                          }
                        } else if (currentStep == 1) {
                          // تحقق من اختيار المحافظة والمنطقة والعنوان
                          stepValid =
                              selectedGovernorate != null &&
                              selectedArea != null &&
                              addressController.text.trim().isNotEmpty;

                          if (!stepValid) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "يرجى تعبئة المحافظة والمنطقة والعنوان",
                                ),
                              ),
                            );
                          }
                        } else if (currentStep == 2) {
                          // خطوة المرفقات (يمكن اعتبارها اختيارية أو تحقق من شيء محدد)
                          stepValid = true; // إذا كانت اختيارية
                        }

                        if (stepValid) {
                          if (currentStep < 3) {
                            setState(() => currentStep++);
                          } else {
                            // آخر خطوة: إرسال الشكوى
                            submitComplaint(compCubit);
                          }
                        }
                      },

                      onStepCancel: () {
                        if (currentStep > 0) {
                          setState(() => currentStep--);
                        }
                      },
                      controlsBuilder: (context, details) {
                        if (currentStep == 0) {
                          return ElevatedButton(
                            onPressed: details.onStepContinue,
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(250, 50),
                              backgroundColor: AppColors.lightBlue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              style: TextStyle(
                                fontSize: 18,
                                color: AppColors.darkBlue,
                              ),
                              "التالي",
                            ),
                          );
                        }
                        if (currentStep == 1) {
                          return Row(
                            children: [
                              ElevatedButton(
                                onPressed: details.onStepContinue,
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size(250, 50),
                                  backgroundColor: AppColors.lightBlue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: AppColors.darkBlue,
                                  ),
                                  "التالي",
                                ),
                              ),
                              TextButton(
                                onPressed: details.onStepCancel,
                                child: Text(
                                  "السابق",
                                  style: TextStyle(color: AppColors.darkgreen),
                                ),
                              ),
                            ],
                          );
                        }
                        if (currentStep == 2) {
                          return Row(
                            children: [
                              ElevatedButton(
                                onPressed: details.onStepContinue,
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size(250, 50),
                                  backgroundColor: AppColors.lightBlue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: AppColors.darkBlue,
                                  ),
                                  "التالي",
                                ),
                              ),
                              TextButton(
                                onPressed: details.onStepCancel,
                                child: Text(
                                  "السابق",
                                  style: TextStyle(color: AppColors.darkgreen),
                                ),
                              ),
                            ],
                          );
                        } else if (currentStep == 3) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextButton(
                                onPressed: details.onStepCancel,
                                child: Text(
                                  "السابق",
                                  style: TextStyle(color: AppColors.darkgreen),
                                ),
                              ),
                              SizedBox(height: 10),
                              BlocBuilder<CreateCompCubit, ComplaintsState>(
                                builder: (context, state) {
                                  final compCubit = context
                                      .read<CreateCompCubit>();

                                  if (state is CompLoading) {
                                    return ElevatedButton(
                                      onPressed: null,
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: Size(double.infinity, 50),
                                        backgroundColor: Colors.grey,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    );
                                  }

                                  return ElevatedButton(
                                    onPressed: () => submitComplaint(compCubit),
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(double.infinity, 50),
                                      backgroundColor: AppColors.lightBlue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      "إرسال الشكوى",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: AppColors.darkBlue,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        }

                        return SizedBox.shrink();
                      },

                      steps: [
                        /// ================== STEP 1 ==================
                        Step(
                          title: Text(""),
                          isActive: currentStep >= 0,
                          content: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "نوع الشكوى",
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.darkgreen,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              DropdownButtonFormField<String>(
                                value: selectedService,
                                items: serviceDepartmentMap.keys
                                    .map(
                                      (service) => DropdownMenuItem(
                                        value: service,
                                        child: Text(
                                          service,
                                          style: TextStyle(
                                            fontSize: 18,
                                            color: AppColors.darkgreen,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    selectedService = value;
                                    selectedDepartmentId =
                                        serviceDepartmentMap[value]!["id"];
                                    selectedDepartmentName =
                                        serviceDepartmentMap[value]!["name"];
                                  });
                                },
                                validator: (val) => val == null
                                    ? "يرجى اختيار نوع الشكوى"
                                    : null,
                              ),

                              const SizedBox(height: 20),

                              if (selectedDepartmentName != null)
                                Container(
                                  padding: EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    selectedDepartmentName!,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: AppColors.darkgreen,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 20),
                              Text(
                                "وصف الشكوى",
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.darkgreen,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                ),
                                child: TextFormField(
                                  controller: compCubit.descriptionController,

                                  validator: (v) =>
                                      v!.isEmpty ? "يرجى كتابة الوصف" : null,
                                  decoration: InputDecoration(
                                    alignLabelWithHint: true,
                                    labelStyle: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.darkgreen,
                                    ),
                                    hint: Text(
                                      'الرجاء كتابة ما لا يقل عن السطر ',
                                    ),
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.darkgreen,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),

                        /// ================== STEP 2 ==================
                        Step(
                          title: Text(""),
                          isActive: currentStep >= 1,
                          content: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "يرجى تحديد الموقع ",
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.darkgreen,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "المحافظة",
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.darkgreen,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              DropdownButtonFormField<String>(
                                value: selectedGovernorate,

                                items: governorates.keys.map((gov) {
                                  return DropdownMenuItem(
                                    value: gov,
                                    child: Text(gov),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    selectedGovernorate = value;
                                    selectedArea = null; // إعادة تعيين المنطقة
                                  });
                                },
                                validator: (val) =>
                                    val == null ? "اختر المحافظة" : null,
                              ),
                              if (selectedGovernorate != null) ...[
                                const SizedBox(height: 12),

                                Text(
                                  " المنطقة",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: AppColors.darkgreen,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                DropdownButtonFormField<String>(
                                  value: selectedArea,

                                  items: governorates[selectedGovernorate]!
                                      .map(
                                        (area) => DropdownMenuItem(
                                          value: area,
                                          child: Text(area),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() => selectedArea = value);
                                  },
                                  validator: (val) =>
                                      val == null ? "اختر المنطقة" : null,
                                ),
                              ],
                              const SizedBox(height: 12),

                              Text(
                                "العنوان بالتفصيل",
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.darkgreen,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              TextFormField(
                                controller: addressController,
                                validator: (value) =>
                                    value == null || value.isEmpty
                                    ? "اكتب العنوان التفصيلي"
                                    : null,
                                decoration: InputDecoration(
                                  hintText: "شارع، بناء، طابق...",
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// ================== STEP 3 ==================
                        Step(
                          title: Text(""),
                          isActive: currentStep >= 2,
                          content: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "قم بإرفاق الملفات إن وجدت",
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.darkgreen,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextButton.icon(
                                onPressed: pickImage,
                                icon: Icon(Icons.photo),
                                label: Text(
                                  "إرفاق صورة",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: AppColors.darkgreen,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (selectedImage != null)
                                Text("✔ تم اختيار صورة"),

                              const SizedBox(height: 10),

                              TextButton.icon(
                                onPressed: pickFile,
                                icon: Icon(Icons.attach_file),
                                label: Text(
                                  " إرفاق الملف",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: AppColors.darkgreen,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (selectedFile != null) Text("✔ تم اختيار ملف"),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),

                        /// ================== STEP 4 ==================
                        Step(
                          title: Text(""),
                          isActive: currentStep >= 3,
                          content: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.all(
                                Radius.circular(16),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "مراجعة الشكوى قبل الإرسال",
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.darkgreen,
                                  ),
                                ),
                                const SizedBox(height: 20),

                                /// نوع الشكوى
                                Container(
                                  width: 350,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                  child: Text(
                                    "نوع الشكوى: $selectedService",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),

                                /// القسم
                                if (selectedDepartmentName != null)
                                  Container(
                                    width: 350,
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: AppColors.background,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(16),
                                      ),
                                    ),
                                    child: Text(
                                      "القسم: $selectedDepartmentName",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                const SizedBox(height: 10),

                                /// وصف الشكوى
                                Container(
                                  width: 350,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "الوصف:",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Text(
                                        compCubit.descriptionController.text
                                            .trim(),
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 10),

                                /// الموقع
                                Container(
                                  width: 350,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "الموقع:",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Text(
                                        "$selectedGovernorate - $selectedArea - ${addressController.text.trim()}",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 10),

                                /// المرفقات
                                Container(
                                  width: 350,
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    "المرفقات:",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                /// ===== عرض الصورة =====
                                if (selectedImage != null)
                                  GestureDetector(
                                    onTap: () {
                                      OpenFile.open(selectedImage!.path);
                                    },
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "📷 صورة مرفقة",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          child: Image.file(
                                            selectedImage!,
                                            width: 200,
                                            height: 150,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                const SizedBox(height: 12),

                                /// ===== عرض الملف =====
                                if (selectedFile != null)
                                  GestureDetector(
                                    onTap: () {
                                      OpenFile.open(selectedFile!.path);
                                    },
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.insert_drive_file,
                                          color: AppColors.darkgreen,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            selectedFile!.path.split('/').last,
                                            style: TextStyle(
                                              fontSize: 16,
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                const SizedBox(height: 20),

                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void submitComplaint(CreateCompCubit compCubit) async {
    final fullLocation =
        "$selectedGovernorate - $selectedArea - ${addressController.text.trim()}";

    FormData formData = FormData();
    formData.fields
      ..add(MapEntry('type', selectedService!))
      ..add(MapEntry('gov_id', selectedDepartmentId.toString()))
      ..add(MapEntry('location', fullLocation))
      ..add(MapEntry('body', compCubit.descriptionController.text.trim()))
      ..add(MapEntry('status', 'pending'));

    if (selectedImage != null) {
      formData.files.add(
        MapEntry(
          'media[]',
          await MultipartFile.fromFile(
            selectedImage!.path,
            filename: selectedImage!.path.split('/').last,
          ),
        ),
      );
    }

    if (selectedFile != null) {
      formData.files.add(
        MapEntry(
          'media[]',
          await MultipartFile.fromFile(
            selectedFile!.path,
            filename: selectedFile!.path.split('/').last,
          ),
        ),
      );
    }

    try {
      final response = await compCubit.repository.service.dio.post(
        '/citizen/complaints',
        data: formData,
      );

      compCubit.emit(CrateComLoaded(ComplaintResponse.fromJson(response.data)));
    } catch (e) {
      compCubit.emit(CompError('حدث خطأ أثناء رفع الشكوى: $e'));
    }
  }
}
