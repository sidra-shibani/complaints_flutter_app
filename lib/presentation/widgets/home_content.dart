import 'package:complaints_app/bussiness/complaint_cubit.dart/complaints_state.dart';
import 'package:complaints_app/bussiness/complaint_cubit.dart/getallcomp_cubit.dart';

import 'package:complaints_app/const/colors.dart';

import 'package:complaints_app/helper/core/SharedPreferencesHelper.dart';
import 'package:complaints_app/presentation/screens/createComplain_screen.dart';
import 'package:complaints_app/presentation/widgets/mycomp_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent>
    with SingleTickerProviderStateMixin {
  String username = "";
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    loadUsername();
  }

  void loadUsername() async {
    final savedName = await SharedPreferencesHelper.getName();
    setState(() {
      username = savedName ?? "";
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                username.isEmpty ? "..." : username,
                style: TextStyle(
                  fontSize: 30,
                  fontFamily: 'circe',
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkgreen,
                ),
              ),
              SizedBox(width: 10),
              Text(
                "أهلا",
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: 'circe',
                  color: AppColors.darkgreen,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 50),
              backgroundColor: AppColors.lightBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ComplaintFormScreen()),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'إضافة شكوى جديدة',
                  style: TextStyle(fontSize: 18, color: AppColors.darkBlue),
                ),
                SizedBox(width: 10),
                Icon(Icons.add_circle, color: AppColors.darkBlue),
              ],
            ),
          ),
          SizedBox(height: 10),

          Expanded(
            child: Column(
              children: [
                TabBar(
                  controller: _tabController,
                  labelColor: AppColors.darkBlue,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: "المنتهية"),
                    Tab(text: "النشطة"),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      buildComplaintsList(['resolved', 'rejected']),
                      buildComplaintsList(['pending', 'in_progress']),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildComplaintsList(List<String> statuses) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () {
                context.read<MycompCubit>().fetchallcomplaint();
              },
              icon: Icon(Icons.refresh, color: AppColors.darkBlue),
            ),
          ],
        ),
        Expanded(
          child: BlocBuilder<MycompCubit, ComplaintsState>(
            builder: (context, state) {
              if (state is CompLoading) {
                return Center(child: CircularProgressIndicator());
              }
              if (state is CompError) {
                return Center(child: Text(state.message));
              }
              if (state is GetComLoaded) {
                final comp = state.response.data
                    .where((c) => statuses.contains(c.status))
                    .toList();
                if (comp.isEmpty) {
                  return Center(child: Text("لا توجد شكاوى"));
                }
                return ListView.builder(
                  itemCount: comp.length,
                  itemBuilder: (context, index) {
                    return MyCompsWidget(context, comp[index]);
                  },
                );
              }
              return SizedBox();
            },
          ),
        ),
      ],
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text("الملف الشخصي"));
  }
}
