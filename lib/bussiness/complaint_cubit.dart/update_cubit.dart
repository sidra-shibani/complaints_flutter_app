import 'package:complaints_app/bussiness/complaint_cubit.dart/complaints_state.dart';
import 'package:complaints_app/datasource/repository/complaint_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateCubit extends Cubit<ComplaintsState> {
  final ComplaintRepo repository;

  UpdateCubit(this.repository) : super(CopmInitial());

  Future<void> updateStatus(int id, String status) async {
    emit(CompLoading());
    final response = await repository.updateStatus(id, status);
    print(response);
    response.fold((error) {
      emit(CompError(error.message));
    }, (data) => emit(UpdateComLoaded(data)));
  }
}
