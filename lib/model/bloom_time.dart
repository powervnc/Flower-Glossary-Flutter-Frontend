enum BloomTime { winter, spring, summer, autumn, varies, none }

extension BloomTimeExtension on BloomTime {
  static BloomTime fromString(String bloomTime) {
    switch (bloomTime.toLowerCase()) {
      case 'winter':
        return BloomTime.winter;
      case 'spring':
        return BloomTime.spring;
      case 'summer':
        return BloomTime.summer;
      case 'autumn':
        return BloomTime.autumn;
      case 'varies':
        return BloomTime.varies;
      case 'none':
        return BloomTime.none;
      default:
        throw ArgumentError('Unknown BloomTime: $bloomTime');
    }
  }

  String toJson() {
    return toString().split('.').last.toLowerCase();
  }
   String asString(){
    return toJson();
  }
}
