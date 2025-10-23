enum Flavor {
  coop,
  willys,
}

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.coop:
        return 'Coop Shop';
      case Flavor.willys:
        return 'Willys Shop';
    }
  }

}
