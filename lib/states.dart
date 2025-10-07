sealed class HomeState {}

class InitialState extends HomeState {}

class StreamYield extends HomeState {
  final int sum;

  StreamYield({required this.sum});
}

class ListOfStreamYield extends HomeState {
  final List<int> streams;

  ListOfStreamYield({required this.streams});
}
