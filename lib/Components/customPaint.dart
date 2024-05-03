
import 'package:flutter/material.dart';
import 'package:path_drawing/path_drawing.dart';


class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(141, 2.5);
    path_0.cubicTo(89.6667, 25.1667, -31.9, 77.3, 12.5, 122.5);
    path_0.cubicTo(56.9, 167.7, 190.667, 202.167, 241, 219);

    Paint paint0Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.01646091;
    paint0Stroke.color = Color(0xffE9E9E9).withOpacity(1.0);
    paint0Stroke.strokeCap = StrokeCap.round;

    canvas.drawPath(dashPath(
      path_0,
      dashArray: CircularIntervalList<double>(<double>[15.0, 10]),
    ), paint0Stroke);

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = Color(0);
    canvas.drawPath(dashPath(
      path_0,
      dashArray: CircularIntervalList<double>(<double>[15.0, 10]),
    ), paint0Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class RPSSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {

    Path path_0 = Path();
    path_0.moveTo(size.width*0.8354978,size.height*0.01257862);
    path_0.cubicTo(size.width*1.450216,size.height*1.330189,size.width*0.008658009,size.height*0.9213836,size.width*0.008658009,size.height*0.9213836);

    Paint paint_0_stroke = Paint()..style=PaintingStyle.stroke..strokeWidth=size.width*0.01231602;
    paint_0_stroke.color=Color(0xffE9E9E9).withOpacity(1.0);
    paint_0_stroke.strokeCap = StrokeCap.round;
    canvas.drawPath(dashPath(
      path_0,
      dashArray: CircularIntervalList<double>(<double>[15.0, 10]),
    ),paint_0_stroke);

    Paint paint_0_fill = Paint()..style=PaintingStyle.fill;
    paint_0_fill.color = Color(0);
    canvas.drawPath(dashPath(
      path_0,
      dashArray: CircularIntervalList<double>(<double>[15.0, 10]),
    ),paint_0_fill);

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class TagCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {

    Path path_0 = Path();
    path_0.moveTo(0,size.height*0.05263158);
    path_0.cubicTo(0,size.height*0.02356395,size.width*0.003962080,0,size.width*0.008849558,0);
    path_0.lineTo(size.width*0.9876239,0);
    path_0.cubicTo(size.width*0.9954867,0,size.width*0.9994469,size.height*0.05645026,size.width*0.9939115,size.height*0.08967579);
    path_0.lineTo(size.width*0.9317212,size.height*0.4629553);
    path_0.cubicTo(size.width*0.9283053,size.height*0.4834684,size.width*0.9283053,size.height*0.5165316,size.width*0.9317212,size.height*0.5370447);
    path_0.lineTo(size.width*0.9939115,size.height*0.9103237);
    path_0.cubicTo(size.width*0.9994469,size.height*0.9435500,size.width*0.9954867,size.height,size.width*0.9876239,size.height);
    path_0.lineTo(size.width*0.008849602,size.height);
    path_0.cubicTo(size.width*0.003962111,size.height,0,size.height*0.9764368,0,size.height*0.9473684);
    path_0.lineTo(0,size.height*0.05263158);
    path_0.close();

    Paint paint_0_fill = Paint()..style=PaintingStyle.fill;
    paint_0_fill.color = Color(0xff014598).withOpacity(1.0);
    canvas.drawPath(path_0,paint_0_fill);

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}





class TopStar extends CustomPainter {
  final Color? firstStar;
  final Color? secondStar;
  final Color? thirdStar;
  TopStar({
    this.firstStar = const Color(0xffFAF4F4),
    this.secondStar = const Color(0xffFAF4F4),
    this.thirdStar = const Color(0xffFAF4F4),
  });
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(18, 71.5335);
    path_0.lineTo(12.9224, 74.2028);
    path_0.cubicTo(11.8282, 74.7781, 10.5499, 73.8497, 10.7579, 72.6309);
    path_0.lineTo(11.7275, 66.9759);
    path_0.lineTo(7.61946, 62.9698);
    path_0.cubicTo(6.73329, 62.1074, 7.22187, 60.6038, 8.44496, 60.4239);
    path_0.lineTo(14.1238, 59.6006);
    path_0.lineTo(16.662, 54.4548);
    path_0.cubicTo(17.2091, 53.3443, 18.7897, 53.3443, 19.3379, 54.4548);
    path_0.lineTo(21.8761, 59.6006);
    path_0.lineTo(27.555, 60.4239);
    path_0.cubicTo(28.778, 60.6027, 29.2666, 62.1053, 28.3815, 62.9698);
    path_0.lineTo(24.2725, 66.9759);
    path_0.lineTo(25.242, 72.6309);
    path_0.cubicTo(25.45, 73.8497, 24.1717, 74.7792, 23.0775, 74.2028);
    path_0.lineTo(18, 71.5335);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = firstStar??Color(0xffFAF4F4);
    canvas.drawPath(path_0, paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(20, 45.5335);
    path_1.lineTo(14.9224, 48.2028);
    path_1.cubicTo(13.8282, 48.7781, 12.5499, 47.8497, 12.7579, 46.6309);
    path_1.lineTo(13.7275, 40.9759);
    path_1.lineTo(9.61946, 36.9698);
    path_1.cubicTo(8.73329, 36.1074, 9.22187, 34.6038, 10.445, 34.4239);
    path_1.lineTo(16.1238, 33.6006);
    path_1.lineTo(18.662, 28.4548);
    path_1.cubicTo(19.2091, 27.3443, 20.7897, 27.3443, 21.3379, 28.4548);
    path_1.lineTo(23.8761, 33.6006);
    path_1.lineTo(29.555, 34.4239);
    path_1.cubicTo(30.778, 34.6027, 31.2666, 36.1053, 30.3815, 36.9698);
    path_1.lineTo(26.2725, 40.9759);
    path_1.lineTo(27.242, 46.6309);
    path_1.cubicTo(27.45, 47.8497, 26.1717, 48.7792, 25.0775, 48.2028);
    path_1.lineTo(20, 45.5335);
    path_1.close();

    Paint paint_1_fill = Paint()..style = PaintingStyle.fill;
    paint_1_fill.color = secondStar??Color(0xffFAF4F4);
    canvas.drawPath(path_1, paint_1_fill);

    Path path_2 = Path();
    path_2.moveTo(13, 20.5335);
    path_2.lineTo(7.92237, 23.2028);
    path_2.cubicTo(6.82821, 23.7781, 5.54987, 22.8497, 5.75787, 21.6309);
    path_2.lineTo(6.72746, 15.9759);
    path_2.lineTo(2.61946, 11.9698);
    path_2.cubicTo(1.73329, 11.1074, 2.22187, 9.60376, 3.44496, 9.42393);
    path_2.lineTo(9.12379, 8.60059);
    path_2.lineTo(11.662, 3.45476);
    path_2.cubicTo(12.2091, 2.34434, 13.7897, 2.34434, 14.3379, 3.45476);
    path_2.lineTo(16.8761, 8.60059);
    path_2.lineTo(22.555, 9.42393);
    path_2.cubicTo(23.778, 9.60268, 24.2666, 11.1053, 23.3815, 11.9698);
    path_2.lineTo(19.2725, 15.9759);
    path_2.lineTo(20.242, 21.6309);
    path_2.cubicTo(20.45, 22.8497, 19.1717, 23.7792, 18.0775, 23.2028);
    path_2.lineTo(13, 20.5335);
    path_2.close();

    Paint paint_2_fill = Paint()..style = PaintingStyle.fill;
    paint_2_fill.color = thirdStar??Color(0xffFAF4F4);
    canvas.drawPath(path_2, paint_2_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}





class SecondStar extends CustomPainter {
  final Color? firstStar;
  final Color? secondStar;
  final Color? thirdStar;
  SecondStar({
    this.firstStar = const Color(0xffE5E5E5),
    this.secondStar = const Color(0xffE5E5E5),
    this.thirdStar = const Color(0xffE5E5E5),
  });
  @override
  void paint(Canvas canvas, Size size) {

    Path path_0 = Path();
    path_0.moveTo(32,68.5335);
    path_0.lineTo(26.9224,71.2028);
    path_0.cubicTo(25.8282,71.7781,24.5499,70.8497,24.7579,69.6309);
    path_0.lineTo(25.7275,63.9759);
    path_0.lineTo(21.6195,59.9698);
    path_0.cubicTo(20.7333,59.1074,21.2219,57.6038,22.445,57.4239);
    path_0.lineTo(28.1238,56.6006);
    path_0.lineTo(30.662,51.4548);
    path_0.cubicTo(31.2091,50.3443,32.7897,50.3443,33.3379,51.4548);
    path_0.lineTo(35.8761,56.6006);
    path_0.lineTo(41.555,57.4239);
    path_0.cubicTo(42.778,57.6027,43.2666,59.1053,42.3815,59.9698);
    path_0.lineTo(38.2725,63.9759);
    path_0.lineTo(39.242,69.6309);
    path_0.cubicTo(39.45,70.8497,38.1717,71.7792,37.0775,71.2028);
    path_0.lineTo(32,68.5335);
    path_0.close();

    Paint paint_0_fill = Paint()..style=PaintingStyle.fill;
    paint_0_fill.color = firstStar??Color(0xffE5E5E5);
    canvas.drawPath(path_0,paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(28,43.5335);
    path_1.lineTo(22.9224,46.2028);
    path_1.cubicTo(21.8282,46.7781,20.5499,45.8497,20.7579,44.6309);
    path_1.lineTo(21.7275,38.9759);
    path_1.lineTo(17.6195,34.9698);
    path_1.cubicTo(16.7333,34.1074,17.2219,32.6038,18.445,32.4239);
    path_1.lineTo(24.1238,31.6006);
    path_1.lineTo(26.662,26.4548);
    path_1.cubicTo(27.2091,25.3443,28.7897,25.3443,29.3379,26.4548);
    path_1.lineTo(31.8761,31.6006);
    path_1.lineTo(37.555,32.4239);
    path_1.cubicTo(38.778,32.6027,39.2666,34.1053,38.3815,34.9698);
    path_1.lineTo(34.2725,38.9759);
    path_1.lineTo(35.242,44.6309);
    path_1.cubicTo(35.45,45.8497,34.1717,46.7792,33.0775,46.2028);
    path_1.lineTo(28,43.5335);
    path_1.close();

    Paint paint_1_fill = Paint()..style=PaintingStyle.fill;
    paint_1_fill.color = secondStar??Color(0xffE5E5E5);
    canvas.drawPath(path_1,paint_1_fill);

    Path path_2 = Path();
    path_2.moveTo(13,20.5335);
    path_2.lineTo(7.92237,23.2028);
    path_2.cubicTo(6.82821,23.7781,5.54987,22.8497,5.75787,21.6309);
    path_2.lineTo(6.72746,15.9759);
    path_2.lineTo(2.61946,11.9698);
    path_2.cubicTo(1.73329,11.1074,2.22187,9.60376,3.44496,9.42393);
    path_2.lineTo(9.12379,8.60059);
    path_2.lineTo(11.662,3.45476);
    path_2.cubicTo(12.2091,2.34434,13.7897,2.34434,14.3379,3.45476);
    path_2.lineTo(16.8761,8.60059);
    path_2.lineTo(22.555,9.42393);
    path_2.cubicTo(23.778,9.60268,24.2666,11.1053,23.3815,11.9698);
    path_2.lineTo(19.2725,15.9759);
    path_2.lineTo(20.242,21.6309);
    path_2.cubicTo(20.45,22.8497,19.1717,23.7792,18.0775,23.2028);
    path_2.lineTo(13,20.5335);
    path_2.close();

    Paint paint_2_fill = Paint()..style=PaintingStyle.fill;
    paint_2_fill.color = thirdStar??Color(0xffE5E5E5);
    canvas.drawPath(path_2,paint_2_fill);

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}



// CustomPaint(
// size: Size(74, 86),
// painter: ThirdStar(),
// )

class ThirdStar extends CustomPainter {
  final Color? firstStar;
  final Color? secondStar;
  final Color? thirdStar;
  ThirdStar({
    this.firstStar = const Color(0xffE9E9E9),
    this.secondStar = const Color(0xffE9E9E9),
    this.thirdStar = const Color(0xffE9E9E9),
  });
  @override
  void paint(Canvas canvas, Size size) {

    Path path_0 = Path();
    path_0.moveTo(47.1329,11.5964);
    path_0.lineTo(52.8635,11.8547);
    path_0.cubicTo(54.0985,11.9103,54.7335,13.357,53.9388,14.3041);
    path_0.lineTo(50.2476,18.6967);
    path_0.lineTo(51.7721,24.2285);
    path_0.cubicTo(52.1019,25.4202,50.9212,26.4717,49.7746,26.0097);
    path_0.lineTo(44.4566,23.8543);
    path_0.lineTo(39.6682,27.0156);
    path_0.cubicTo(38.6355,27.6981,37.2709,26.9004,37.3582,25.6651);
    path_0.lineTo(37.764,19.9417);
    path_0.lineTo(33.2771,16.3648);
    path_0.cubicTo(32.3114,15.5932,32.648,14.0494,33.8484,13.7498);
    path_0.lineTo(39.4176,12.3652);
    path_0.lineTo(41.4347,6.99391);
    path_0.cubicTo(41.8703,5.83679,43.443,5.67954,44.0967,6.72931);
    path_0.lineTo(47.1329,11.5964);
    path_0.close();

    Paint paint_0_fill = Paint()..style=PaintingStyle.fill;
    paint_0_fill.color = firstStar??Color(0xffE9E9E9);
    canvas.drawPath(path_0,paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(33.1942,34.1976);
    path_1.lineTo(38.9248,34.4558);
    path_1.cubicTo(40.1597,34.5114,40.7947,35.9581,40.0001,36.9053);
    path_1.lineTo(36.3089,41.2978);
    path_1.lineTo(37.8334,46.8297);
    path_1.cubicTo(38.1632,48.0214,36.9825,49.0729,35.8359,48.6108);
    path_1.lineTo(30.5178,46.4555);
    path_1.lineTo(25.7295,49.6168);
    path_1.cubicTo(24.6967,50.2993,23.3322,49.5015,23.4194,48.2663);
    path_1.lineTo(23.8253,42.5428);
    path_1.lineTo(19.3383,38.9659);
    path_1.cubicTo(18.3727,38.1943,18.7093,36.6506,19.9097,36.351);
    path_1.lineTo(25.4789,34.9663);
    path_1.lineTo(27.496,29.5951);
    path_1.cubicTo(27.9315,28.4379,29.5042,28.2807,30.1579,29.3305);
    path_1.lineTo(33.1942,34.1976);
    path_1.close();

    Paint paint_1_fill = Paint()..style=PaintingStyle.fill;
    paint_1_fill.color = secondStar??Color(0xffE9E9E9);
    canvas.drawPath(path_1,paint_1_fill);

    Path path_2 = Path();
    path_2.moveTo(34.5355,61.6238);
    path_2.lineTo(40.2661,61.8821);
    path_2.cubicTo(41.501,61.9377,42.136,63.3844,41.3414,64.3316);
    path_2.lineTo(37.6502,68.7241);
    path_2.lineTo(39.1747,74.2559);
    path_2.cubicTo(39.5045,75.4476,38.3238,76.4992,37.1772,76.0371);
    path_2.lineTo(31.8591,73.8818);
    path_2.lineTo(27.0708,77.043);
    path_2.cubicTo(26.038,77.7255,24.6735,76.9278,24.7607,75.6925);
    path_2.lineTo(25.1666,69.9691);
    path_2.lineTo(20.6797,66.3922);
    path_2.cubicTo(19.714,65.6206,20.0506,64.0768,21.251,63.7772);
    path_2.lineTo(26.8202,62.3926);
    path_2.lineTo(28.8373,57.0213);
    path_2.cubicTo(29.2728,55.8642,30.8455,55.707,31.4992,56.7567);
    path_2.lineTo(34.5355,61.6238);
    path_2.close();

    Paint paint_2_fill = Paint()..style=PaintingStyle.fill;
    paint_2_fill.color = thirdStar??Color(0xffE9E9E9);
    canvas.drawPath(path_2,paint_2_fill);

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}