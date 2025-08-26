import 'package:meridian/screens/home/dashboard/profile/view_profile/view_profile_vu.dart';
import 'package:meridian/utils/imports.dart';
import 'package:meridian/screens/home/dashboard/profile/profile_vm.dart';

class ProfileScreen extends StackedView<ProfileViewModel> {
  const ProfileScreen({super.key, this.callBack, this.userId});
  final Function()? callBack;
  final String? userId;

  @override
  Widget builder(
    BuildContext context,
    ProfileViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: context.kHeight,
              decoration: const BoxDecoration(gradient: AppColors.gradient),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  (MediaQuery.of(context).padding.top + 12).spaceY,
                  profileHeader(context, viewModel),
                  20.spaceY,
                  Expanded(
                    child: Container(
                      width: context.kWidth,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(32),
                          topRight: Radius.circular(32),
                        ),
                      ),
                      child: Column(
                        children: [
                          12.spaceY,
                          Container(
                            margin: 12.padAll,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: AppColors.gradientColors,
                              ),
                            ),

                            child: Container(
                              margin: 1.padAll,
                              padding: 16.padAll,
                              decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  profileAction(
                                    context,
                                    'Update Profile',
                                    'user-edit',
                                    viewModel,
                                  ),
                                  divider(),
                                  profileAction(
                                    context,
                                    'Update Bank Details',
                                    'bank-details',
                                    viewModel,
                                  ),
                                  divider(),
                                  profileAction(
                                    context,
                                    'View Profile',
                                    'view-profile',
                                    viewModel,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          16.spaceY,
                          viewModel.isBusy
                              ? const LoadingWidget()
                              : Container(
                                  margin: 12.padAll,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Color(0xffDAEBFF),
                                      width: 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0xffE8E8F4),
                                        blurRadius: 13.1,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      20.spaceY,

                                      profileDetailsCell(
                                        context,
                                        icon: 'user',
                                        title: 'Username',
                                        value:
                                            viewModel.profile.username ?? '--',
                                      ),
                                      profileDetailsCell(
                                        context,
                                        icon: 'mail',
                                        title: 'Email ID',
                                        value: viewModel.profile.email ?? '--',
                                      ),
                                      profileDetailsCell(
                                        context,
                                        icon: 'call',
                                        title: 'Mobile',
                                        value: viewModel.profile.mobile ?? '--',
                                      ),
                                      profileDetailsCell(
                                        context,
                                        icon: 'location',
                                        title: 'Address',
                                        value:
                                            viewModel.profile.address ?? '--',
                                      ),
                                    ],
                                  ),
                                ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IntrinsicHeight divider() {
    return IntrinsicHeight(
      child: VerticalDivider(color: Color(0xffD9D9D9), thickness: 2),
    );
  }

  Widget profileAction(
    BuildContext context,
    String title,
    String icon,
    ProfileViewModel viewModel,
  ) {
    return Expanded(
      child: InkWell(
        onTap: () {
          if (title == 'Update Profile') {
            AppRouter.push(
              context,
              UpdateProfileScreen(profile: viewModel.profile),
            );
          } else if (title == 'Update Bank Details') {
            AppRouter.push(
              context,
              UpdateBankDetailsScreen(profile: viewModel.profile),
            );
          } else if (title == 'View Profile') {
            AppRouter.push(context, ViewProfileScreen());
          }
        },
        child: Column(
          children: [
            SvgPicture.asset(
              'assets/home/profile/$icon.svg',
              fit: BoxFit.scaleDown,
            ),
            8.spaceY,
            Text(
              title,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: context.style16W400.copyWith(
                fontSize: Utils.getResponsiveFontSize(
                  context,
                  maxFontSize: 16,
                  minFontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row profileHeader(BuildContext context, ProfileViewModel viewModel) {
    return Row(
      children: [
        AppBackButton(onTap: () => context.pop()),

        ImageWidget(size: 60, url: viewModel.profile.profileImageCompleteUrl),
        12.spaceX,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                (viewModel.profile.name ?? '--').toTitleCase,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: context.style12W500.copyWith(
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 20,
                    minFontSize: 16,
                  ),
                  color: Colors.white,
                ),
              ),
              4.spaceY,
              dateDetails(context, viewModel.profile.enrollmentDate),
            ],
          ),
        ),
      ],
    );
  }

  Widget profileDetailsCell(
    BuildContext context, {
    required String icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 0, 52, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            'assets/home/profile/$icon.svg',
            fit: BoxFit.scaleDown,
            color: AppColors.secondaryColor,
          ),
          16.spaceX,

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: context.style16W600),

                const Divider(height: 40, color: Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  ProfileViewModel viewModelBuilder(BuildContext context) {
    return ProfileViewModel(context, userId);
  }

  Widget headerCard(
    BuildContext context, {
    required String title,
    required String icon,
    void Function()? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 132,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          padding: 16.padAll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: 4.padAll,
                  child: SvgPicture.asset(
                    'assets/home/$icon.svg',
                    height: 16,
                    color: AppColors.secondaryColor,
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ),
              16.spaceY,
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.style14W600.copyWith(
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 16,
                    minFontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget dateDetails(BuildContext context, int? enrollmentDate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          'Member Since',
          style: context.style12W500.copyWith(color: Colors.white),
        ),
        12.spaceX,
        const SizedBox(
          height: 12,
          child: VerticalDivider(color: Colors.white, thickness: 1),
        ),
        12.spaceX,
        Text(
          enrollmentDate != null
              ? Utils.formateDateTimeStamp(enrollmentDate)
              : '--',
          style: context.style12W500.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
