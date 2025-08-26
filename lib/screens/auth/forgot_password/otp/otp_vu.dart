import 'package:meridian/utils/imports.dart';

class OTPScreen extends StackedView<OTPViewModel> {
  const OTPScreen({super.key, required this.userId, required this.userName});
  final String userId;
  final String userName;

  @override
  Widget builder(BuildContext context, OTPViewModel viewModel, Widget? child) {
    return LoginBackGroundWidget(
      title: 'Enter OTP Code ',
      image: 'assets/auth/otp.svg',
      description: 'Please enter the 6 digit Code',
      children: [
        Column(
          children: [
            OTPInputWidget(
              onCompleted: (p0) {
                debugPrint(p0);
                viewModel.otp = p0;
              },
            ),
            32.spaceY,
            GestureDetector(
              onTap: viewModel.isTimerFinished && !viewModel.isResending
                  ? () {
                      viewModel.onResendPressed();
                    }
                  : null,
              child: RichText(
                text: TextSpan(
                  text: 'Didn’t receive OTP?   ',
                  style: context.style14W400.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
                  ),
                  children: [
                    TextSpan(
                      text: 'Resend OTP',
                      style: context.style14W500.copyWith(
                        color:
                            viewModel.isTimerFinished && !viewModel.isResending
                            ? AppColors.secondaryColor
                            : const Color(0xff98A2A9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            12.spaceY,
            viewModel.isResending
                ? LoadingWidget()
                : Text(
                    viewModel.formatDuration(viewModel.timeLeft),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
            40.spaceY,
            AppLoadingButton(
              isLoading: viewModel.isBusy,
              btnLabel: 'Send',
              height: 44,
              onTap: viewModel.isBusy
                  ? null
                  : () {
                      viewModel.onSave(context);
                    },
            ),
          ],
        ),
      ],
    );
  }

  @override
  OTPViewModel viewModelBuilder(BuildContext context) {
    return OTPViewModel(context, userId, userName);
  }
}

class OTPInputWidget extends StatefulWidget {
  final int length;
  final Color underlineColor;
  final void Function(String)? onCompleted;

  const OTPInputWidget({
    super.key,
    this.length = 6,
    this.underlineColor = AppColors.buttonBGColor,
    this.onCompleted,
  });

  @override
  OTPInputWidgetState createState() => OTPInputWidgetState();
}

class OTPInputWidgetState extends State<OTPInputWidget> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.isNotEmpty) {
      if (index < widget.length - 1) {
        FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
      } else {
        _focusNodes[index].unfocus();
        // Call onCompleted callback
        final otp = _controllers.map((c) => c.text).join();
        if (otp.length == widget.length && widget.onCompleted != null) {
          widget.onCompleted!(otp);
        }
      }
    } else {
      if (index > 0) {
        FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(widget.length, (index) {
        return SizedBox(
          width: 48,
          child: TextField(
            controller: _controllers[index],
            focusNode: _focusNodes[index],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            style: context.style24W400.copyWith(fontSize: 28),
            decoration: InputDecoration(counterText: ''),
            onChanged: (value) => _onChanged(value, index),
          ),
        );
      }),
    );
  }
}
