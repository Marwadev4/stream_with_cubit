import 'package:bloc/bloc.dart';
import 'package:stream_cubit/repo.dart';
import 'package:stream_cubit/states.dart';

class HomeCubit extends Cubit<HomeState> {
  final Repo repo;
  HomeCubit(this.repo) : super(InitialState());

  void sumStream() async {
    int sum = 0;
    Stream<int> stream = repo.countStream(10);
    await for (int value in stream) {
      sum += value;
    }
    emit(StreamYield(sum: sum));
  }

  void listOfStreamYield() async {
    List<int> streams = [];
    Stream<int> stream = repo.countStream(10);
    await for (int value in stream) {
      streams.add(value);
      emit(ListOfStreamYield(streams: streams));
    }
  }
}
