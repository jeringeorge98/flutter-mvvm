import 'package:mvvm/data/remote/response/status.dart';

class ApiResponse<T> {
  Status? status;
  T? data;
  String? message;
  ApiResponse(this.status, this.data, this.message);
  //Name constructors
  ApiResponse.loading() : status = Status.loading;
  ApiResponse.completed() : status = Status.success;
  ApiResponse.error() : status = Status.error;

  @override
  String toString() {
    return "Status:$status \n Message: $message \n Data:$data";
  }
}
