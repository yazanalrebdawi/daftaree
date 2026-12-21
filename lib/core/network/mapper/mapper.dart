import 'package:daftare/core/network/enums/app_enums.dart';
import 'package:daftare/core/network/exceptions/exceptions.dart';
import 'package:daftare/core/network/extensions/exception_extension.dart';
import 'package:daftare/core/network/extensions/string_extension.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/core/network/mapper/base_model.dart';
import 'package:daftare/core/pagination/paginated_list.dart';

abstract class _Mapper {
  List<T> mapFromList<T extends Model>(
    List jsonList,
    T Function(Map json) toModel,
  );
  PaginatedList<T> mapFromPaginatedList<T extends Model>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> json) toModel,
  );
  T mapFromJson<T extends Model>(
    Map<String, dynamic> json,
    T Function(Map json) toModel,
  );
}

class Mapper extends _Mapper {
  @override
  T mapFromJson<T extends Model>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> json) toModel,
  ) {
    try {
      return toModel(json);
    } catch (e, stackTrace) {
      Logger.logError('$e\n$stackTrace', LogTags.mapping);
      throw MappingToModelException(
        message: ExceptionCode.MAPPING.extractMessage,
        code: ExceptionCode.MAPPING,
      );
    }
  }

  @override
  List<T> mapFromList<T extends Model>(
    List<dynamic> jsonList,
    T Function(Map<String, dynamic> json) toModel,
  ) {
    List<T> res = [];
    for (Map json in jsonList) {
      final convertingModel = toModel(json as Map<String, dynamic>);
      res.add(convertingModel);
    }
    return res;
  }

  @override
  PaginatedList<T> mapFromPaginatedList<T extends Model>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> json) toModel,
  ) {
    final List<T> items = ((json['items'] ?? []) as List)
        .map((e) => toModel(e as Map<String, dynamic>))
        .toList();

    final metaData = PaginationMetaData.fromJson(json);

    return PaginatedList<T>(
      items: items,
      meta: metaData,
    );
  }

  static bool objectToBool(dynamic value) {
    if (value is bool) {
      return value;
    } else {
      return false;
    }
  }

  static String objectToString(dynamic s) => s.toString().toStringValidate;
  static int objectToInt(dynamic s) => s.toString().toInt;
  static double objectToDouble(dynamic s) => s.toString().toDouble;
}
