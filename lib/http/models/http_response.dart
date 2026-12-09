import 'http_error.dart';

export 'http_error.dart';

sealed class HttpResponse<T> {
  const HttpResponse();

  R when<R>({
    required R Function(T data) success,
    required R Function(HttpError error) failure,
  }) {
    if (this is HttpSuccess<T>) {
      return success((this as HttpSuccess<T>).data);
    } else if (this is HttpFailure<T>) {
      return failure((this as HttpFailure<T>).error);
    }
    throw Exception('Unhandled HttpResponse type');
  }

  bool get isSuccess {
    return this is HttpSuccess<T>;
  }

  bool get isFailure {
    return this is HttpFailure<T>;
  }

  T? get data {
    if (this is HttpSuccess<T>) {
      return (this as HttpSuccess<T>).data;
    }
    return null;
  }

  HttpError? get error {
    if (this is HttpFailure<T>) {
      return (this as HttpFailure<T>).error;
    }
    return null;
  }
}

final class HttpSuccess<T> extends HttpResponse<T> {
  @override
  final T data;
  const HttpSuccess(this.data);
}

final class HttpFailure<T> extends HttpResponse<T> {
  @override
  final HttpError error;
  const HttpFailure(this.error);
}
