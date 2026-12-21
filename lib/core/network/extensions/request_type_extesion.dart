import 'package:daftare/core/network/enums/app_enums.dart';

extension RequestTypeEx on RequestType {
  String get type {
    switch (this) {
      case RequestType.DELETE:
        return 'DELETE';
      case RequestType.GET:
        return 'GET';
      case RequestType.PUT:
        return 'PUT';
      case RequestType.PATCH:
        return 'PATCH';
      case RequestType.POST:
        return 'POST';
    }
  }
}
