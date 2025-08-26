import 'dart:io';
import 'dart:typed_data';
import 'dart:math';

import 'package:meridian/utils/imports.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meridian',
      theme: AppTheme().themeData(context),
      home: ReceiptScreen(
        title: 'Transfer/Rollover',
        transferAmount: Utils.parseAmount('6372543'),
        rolloverAmount: Utils.parseAmount('72634862742'),
        description:
            'The withdrawal amount, will be deposited into your Personal Account in the upcoming Closing period.',
      ),
    );
  }
}

class ReceiptScreen extends StatefulWidget {
  const ReceiptScreen({
    super.key,
    required this.title,
    this.transferAmount,
    this.rolloverAmount,
    this.description,
  });
  final String title;
  final String? transferAmount;
  final String? rolloverAmount;
  final String? description;

  @override
  ReceiptScreenState createState() => ReceiptScreenState();
}

class ReceiptScreenState extends State<ReceiptScreen> {
  final ScreenshotController _screenshotController = ScreenshotController();

  Future<void> _captureAndShareReceipt() async {
    try {
      final Uint8List? image = await _screenshotController.capture();

      if (image == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to capture image")),
        );
        return;
      }

      final tempDir = await getTemporaryDirectory();
      final file = await File('${tempDir.path}/receipt.png').create();
      await file.writeAsBytes(image);

      await Share.shareXFiles([
        XFile(file.path),
      ], text: 'Here is your receipt.');
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return HomeBackGroundWidget(
      headingText: '${widget.title} Receipt',
      formChild: SingleChildScrollView(
        child: Screenshot(
          controller: _screenshotController,
          child: Card(
            elevation: 0,
            color: Colors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                40.spaceY,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/home/coins.svg'),
                    12.spaceX,
                    Text(
                      '${widget.title == 'Transfer/Rollover' ? 'Transfer' : widget.title} Amount',
                      style: context.style24W500,
                    ),
                  ],
                ),
                8.spaceY,
                Center(
                  child: Text(
                    widget.title == 'Rollover'
                        ? widget.rolloverAmount!
                        : widget.transferAmount!,
                    style: context.style14W700.copyWith(
                      fontSize: Utils.getResponsiveFontSize(
                        context,
                        maxFontSize: 40,
                        minFontSize: 28,
                      ),
                    ),
                  ),
                ),
                12.spaceY,
                CustomPaint(
                  size: Size(double.infinity, 40),
                  painter: ReceiptCutPainter(
                    lineColor: const Color.fromARGB(255, 11, 162, 249),
                    radius: 16,
                  ),
                ),

                20.spaceY,
                widget.title == 'Withdraw'
                    ? Padding(
                        padding: 36.padX,
                        child: Text(
                          widget.description ?? '--',
                          style: context.style18W400,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : Padding(
                        padding: 36.padX,
                        child: CustomPaint(
                          painter: DottedRoundedBorderPainter(
                            dashLength: 3,
                            color: AppColors.secondaryColor,
                            radius: 12,
                          ),
                          child: Padding(
                            padding: 16.padAll,
                            child: Center(
                              child: Text(
                                widget.description ?? '',
                                style: context.style18W400,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                      ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 60,
                  ),
                  child: Column(
                    children: [
                      if (widget.title == 'Transfer/Rollover') ...[
                        Padding(
                          padding: 8.padAll,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Rollover', style: context.style16W500),
                              Text(
                                widget.rolloverAmount ?? '--',
                                style: context.style16W500,
                              ),
                            ],
                          ),
                        ),
                        8.spaceY,
                      ],

                      DottedLineSeparator(color: AppColors.secondaryColor),
                      8.spaceY,
                      Padding(
                        padding: 8.padAll,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Date', style: context.style16W500),
                            Text(
                              Utils.formateDateTimeStamp(
                                DateTime.now().millisecondsSinceEpoch,
                              ),
                              style: context.style16W500,
                            ),
                          ],
                        ),
                      ),
                      8.spaceY,
                      DottedLineSeparator(color: AppColors.secondaryColor),
                      40.spaceY,
                      Row(
                        children: [
                          Expanded(
                            child: AppOutlineButton(
                              label: 'Close',
                              onTap: () => AppRouter.pushAndPopUntilHome(
                                context,
                                HomeScreen(),
                              ),
                            ),
                          ),
                          20.spaceX,
                          Expanded(
                            child: AppLoadingButton(
                              btnLabel: 'Share',
                              onTap: _captureAndShareReceipt,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ReceiptCutPainter extends CustomPainter {
  final Color lineColor;
  final double radius;
  final double dashWidth;
  final double dashSpace;

  ReceiptCutPainter({
    this.lineColor = Colors.grey,
    this.radius = 8,
    this.dashWidth = 6,
    this.dashSpace = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.fill;

    // Left half-circle cut
    canvas.drawArc(
      Rect.fromCircle(center: Offset(0, centerY), radius: radius),
      -pi / 2,
      pi,
      false,
      paint,
    );

    // Right half-circle cut
    canvas.drawArc(
      Rect.fromCircle(center: Offset(size.width, centerY), radius: radius),
      pi / 2,
      pi,
      false,
      paint,
    );

    // Dotted line
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 1;

    double startX = radius;
    final endX = size.width - radius;
    while (startX < endX) {
      canvas.drawLine(
        Offset(startX, centerY),
        Offset(startX + dashWidth, centerY),
        linePaint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class DottedLineSeparator extends StatelessWidget {
  final double height;
  final double dashWidth;
  final double dashSpacing;
  final Color color;

  const DottedLineSeparator({
    this.height = 1,
    this.dashWidth = 5,
    this.dashSpacing = 3,
    this.color = Colors.grey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = constraints.constrainWidth();
        final dashCount = (boxWidth / (dashWidth + dashSpacing)).floor();

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: height,
              child: DecoratedBox(decoration: BoxDecoration(color: color)),
            );
          }),
        );
      },
    );
  }
}

class DottedRoundedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double radius;
  final double dashLength;
  final double gap;

  DottedRoundedBorderPainter({
    this.color = Colors.grey,
    this.strokeWidth = 1.5,
    this.radius = 12,
    this.dashLength = 6,
    this.gap = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final path = Path()..addRRect(rect);
    final metrics = path.computeMetrics().first;
    double distance = 0.0;

    while (distance < metrics.length) {
      final extractPath = metrics.extractPath(distance, distance + dashLength);
      canvas.drawPath(extractPath, paint);
      distance += dashLength + gap;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
