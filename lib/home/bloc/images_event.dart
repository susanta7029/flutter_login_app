import 'package:equatable/equatable.dart';
class ImagesEvent extends Equatable {
  const ImagesEvent();
  @override
  List<Object?> get props => [];
}

class ImagesRequested extends ImagesEvent {
  const ImagesRequested();
}
