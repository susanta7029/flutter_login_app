import 'package:flutter_bloc/flutter_bloc.dart';
import 'images_event.dart';
import 'images_state.dart';
import '../../repositories/image_repository.dart';

class ImagesBloc extends Bloc<ImagesEvent, ImagesState> {
  final ImageRepository imageRepository;

  ImagesBloc({required this.imageRepository}) : super(const ImagesState()) {
    on<ImagesRequested>(_onRequested);
  }

  Future<void> _onRequested(ImagesRequested e, Emitter<ImagesState> emit) async {
    emit(state.copyWith(status: ImagesStatus.loading));
    try {
      final items = await imageRepository.fetchImages(limit: 10);
      emit(state.copyWith(status: ImagesStatus.success, items: items));
    } catch (err) {
      emit(state.copyWith(status: ImagesStatus.failure, error: err.toString()));
    }
  }
}
