import 'package:bloc/bloc.dart';
import 'package:complaints_app/bussiness/complaint_cubit.dart/complaints_state.dart';
import 'package:complaints_app/datasource/model/complain_model.dart';
import 'package:complaints_app/datasource/repository/complaint_repo.dart';

import 'package:flutter/material.dart';

class CreateCompCubit extends Cubit<ComplaintsState> {
  final ComplaintRepo repository;

  TextEditingController locationController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  CreateCompCubit(this.repository) : super(CopmInitial());

  Future<void> createComp(Complaint craeteData) async {
    emit(CompLoading());

    try {
      final result = await repository.createComp(craeteData);

      result.fold(
        (error) {
          emit(CompError(error.message));
        },
        (response) async {
          emit(CrateComLoaded(response));
        },
      );
    } catch (e) {
      emit(CompError('An unexpected error occurred.'));
    }
  }
}
