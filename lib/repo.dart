class Repo {
  Stream<int> countStream(int max) async* {
    for (int i = 0; i < max; i++) {
      await Future.delayed(Duration(seconds: 3));
      yield i;
    }
  }
}
