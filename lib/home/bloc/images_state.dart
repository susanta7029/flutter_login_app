import 'package:equatable/equatable.dart';
import '../../models/image_item.dart';

enum ImagesStatus { initial, loading, success, failure }

class ImagesState extends Equatable {
  final ImagesStatus status;
  final List<ImageItem> items;
  final String? error;

  const ImagesState({this.status = ImagesStatus.initial, this.items = const [], this.error});

  ImagesState copyWith({ImagesStatus? status, List<ImageItem>? items, String? error}) {
    return ImagesState(status: status ?? this.status, items: items ?? this.items, error: error);
  }

  @override
  List<Object?> get props => [status, items, error];
}
