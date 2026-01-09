import 'package:complaints_app/bussiness/complaint_cubit.dart/complaints_state.dart';

import 'package:complaints_app/datasource/repository/complaint_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MycompCubit extends Cubit<ComplaintsState> {
  final ComplaintRepo repository;

  MycompCubit(this.repository) : super(CopmInitial());

  Future<void> fetchallcomplaint() async {
    emit(CompLoading());

    final response = await repository.getComp();
    print(response);
    response.fold((error) {
      emit(CompError(error.message));
    }, (data) => emit(GetComLoaded(data)));
  }

  Future<void> fetchComplaintById(int complaintId) async {
    emit(CompLoading());

    final response = await repository.getCompbyId(complaintId);

    response.fold(
      (error) {
        emit(CompError(error.message));
      },
      (data) {
        emit(SingleComplaintLoaded(data));
      },
    );
  }
}
