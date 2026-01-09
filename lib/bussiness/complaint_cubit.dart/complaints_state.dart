import 'package:complaints_app/datasource/model/complain_model.dart';
import 'package:complaints_app/datasource/model/onecomplaint_model.dart';

abstract class ComplaintsState {}

class CopmInitial extends ComplaintsState {}

class CompLoading extends ComplaintsState {}

class CompError extends ComplaintsState {
  final String message;
  CompError(this.message);
}

class CrateComLoaded extends ComplaintsState {
  final ComplaintResponse response;
  CrateComLoaded(this.response);
}

class GetComLoaded extends ComplaintsState {
  final MyComplaintsResponse response;
  GetComLoaded(this.response);
}

class UpdateComLoaded extends ComplaintsState {
  final UpdateStatusResponse response;
  UpdateComLoaded(this.response);
}

class SingleComplaintLoaded extends ComplaintsState {
  final OneComplaintResponse response;
  SingleComplaintLoaded(this.response);
}
