class MySingleton {
  MySingleton._();

  static final MySingleton _instance = MySingleton._();

  factory MySingleton() => _instance;
}

class MyLazySingleton {
  MyLazySingleton._();

  static MyLazySingleton? _instance;

  factory MyLazySingleton() => _instance ??= MyLazySingleton._();
}


void main() {
  var i1 = MySingleton();
  var i2 = MySingleton();

  var l1 = MyLazySingleton();
  var l2 = MyLazySingleton();

  print('Instance1 hash = ${i1.hashCode} and Instance2 hash = ${i2.hashCode}');
  print('Lazy1 hash = ${l1.hashCode} and Lazy2 hash = ${l2.hashCode}');
}

