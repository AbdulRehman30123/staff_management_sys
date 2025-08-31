class ResultWrapper<T> {
  final T? data;
  final String? message;
  final bool isSuccess;

  ResultWrapper({this.data, this.message, this.isSuccess = false});

  ResultWrapper.success({this.data, this.message}) : isSuccess = true;

  ResultWrapper.fail({this.data, this.message}) : isSuccess = false;
}
