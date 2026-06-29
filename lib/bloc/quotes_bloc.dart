import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_with_isolates_and_others/bloc/qoutes_event.dart';
import 'package:project_with_isolates_and_others/bloc/qoutes_state.dart';

import '../repo/qoutes_repo.dart';

class QuoteBloc extends Bloc<QuoteEvent, QuoteState> {
  final QuoteRepository repository;

  QuoteBloc(this.repository) : super(QuoteInitial()) {
    on<LoadQuotes>(_loadQuotes);
  }

  Future<void> _loadQuotes(LoadQuotes event, Emitter<QuoteState> emit) async {
    emit(QuoteLoading());

    try {
      final quotes = await repository.getQuotes();

      emit(QuoteLoaded(quotes));
    } catch (e) {
      emit(QuoteError(e.toString()));
    }
  }
}
