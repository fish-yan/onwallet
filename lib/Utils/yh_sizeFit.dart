import 'dart:ui';

class YHSizeFit {
  // 1.基本信息
  static double physicalWidth = 0.0;
  static double physicalHeight = 0.0;
  static double screenWidth = 0.0;
  static double screenHeight = 0.0;
  static double dpr = 0.0;
  static double statusHeight = 0.0;
  static double bottomSafeHeight = 0.0;
  static double navbarHeight = 0.0;

  static double rpx = 0.0;
  static double px = 0.0;

  static void initlize({double standardSize = 750}) {
    // 1.手机的物理分辨率
    physicalWidth = window.physicalSize.width;
    physicalHeight = window.physicalSize.height;

    // 2.获取dpr
    dpr = window.devicePixelRatio;

    // 3.宽度和高度
    screenWidth = physicalWidth / dpr;
    screenHeight = physicalHeight / dpr;

    // 4.状态栏高度
    statusHeight = window.padding.top / dpr;
    bottomSafeHeight = window.padding.bottom / dpr;
    // 5.计算rpx的大小
    rpx = screenWidth / standardSize;
    px = screenWidth / standardSize * 2;
  }

  static double setrpx(double size) {
    return rpx * size;
  }

  static double setpx(double size) {
    return px * size;
  }
}

extension DoubleFit on double {
  double get px {
    return YHSizeFit.setpx(this);
  }

  double get rpx {
    return YHSizeFit.setrpx(this);
  }
}

extension IntFit on int {
  double get px {
    return YHSizeFit.setpx(toDouble());
  }

  double get rpx {
    return YHSizeFit.setrpx(toDouble());
  }
}
