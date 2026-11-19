# Feature data stack and models

## Creation order

When you add an API-backed feature slice, create the files in this order and do not skip layers:

1. Model in `data/models/`
2. Params in `params/`, if needed
3. Remote data source, abstract and implementation, in `data/datasources/`
4. Repository abstract, in `domain/repositories/`
5. Repository implementation, in `data/repositories/`
6. Wire dependency injection through constructors only
7. Bloc or Cubit. Use `safeEmit` for every emit after an `await`

Bloc talks only to the abstract repository. The repository talks only to the data source. The data source talks only to the API client and its call manager.

## Models

- Path: `lib/features/{feature}/data/models/{name}_model.dart`.
- Use `json_serializable`. Never hand-write field mapping in `fromJson` or `toJson`.
- A model extends the project's `Model` base class and mixes in `Equatable` when it is used in Bloc state.
- Prefer one shared model across data source, repository, and presentation when the shape matches the API. Do not add a duplicate domain entity with `toDomain()` unless the UI or domain shape really differs.
- After changing annotations or fields, run `dart run build_runner build --delete-conflicting-outputs`.

```dart
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:daftare/core/network/mapper/base_model.dart';

part 'example_model.g.dart';

@JsonSerializable(explicitToJson: true) // use explicitToJson when nested models exist
class ExampleModel extends Model with Equatable {
  final String uid;
  @JsonKey(name: 'full_name')
  final String fullName;

  const ExampleModel({
    required this.uid,
    required this.fullName,
  });

  factory ExampleModel.fromJson(Map<String, dynamic> json) =>
      _$ExampleModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExampleModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) => _$ExampleModelFromJson(json);

  @override
  List<Object?> get props => [uid, fullName];
}
```

Note: the packages in this rule (`bloc`, `equatable`, `json_serializable`, `get_it`, and the `Model` base class) are not yet in `pubspec.yaml`, and `core/network/mapper/base_model.dart` does not exist yet. Add each one when the first feature that needs it is built, in the same change.
