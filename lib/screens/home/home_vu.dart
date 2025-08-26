import 'package:meridian/screens/home/dashboard/explore/explore_vu.dart';
import 'package:meridian/utils/imports.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meridian APP'.toUpperCase(),
      theme: AppTheme().themeData(context),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StackedView<HomeVM> {
  const HomeScreen({super.key});

  @override
  Widget builder(BuildContext context, HomeVM viewModel, Widget? child) {
    return Scaffold(
      body: viewModel.isBusy
          ? const Center(child: LoadingWidget())
          : onAddPages(viewModel)[viewModel.currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        elevation: 8,
        currentIndex: viewModel.currentIndex,

        onTap: viewModel.onToggleIndex,
        items: [
          navItem('dashboard', 'dashboard-filled', viewModel.currentIndex == 0),
          navItem('explore', 'explore-filled', viewModel.currentIndex == 1),
          navItem('password', 'password-filled', viewModel.currentIndex == 2),
          navItem('logout', 'logout-filled', viewModel.currentIndex == 3),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  @override
  HomeVM viewModelBuilder(BuildContext context) {
    return HomeVM(context);
  }

  List<Widget> onAddPages(HomeVM viewModel) {
    return [
      DashboardScreen(),
      ExploreScreen(
        showActions: false,
        profile: viewModel.profile,
        customerDashboard: viewModel.customerDashboard,
        userProfile: viewModel.userProfile,
      ),
      ChangePasswordScreen(showActions: false),
      Text('Logout'),
    ];
  }

  BottomNavigationBarItem navItem(
    String title,
    String selectedIcon,
    bool isSelected,
  ) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        'assets/home/$title.svg',
        color: isSelected ? AppColors.primaryColor : Colors.black,
      ),
      activeIcon: SvgPicture.asset('assets/home/$selectedIcon.svg'),
      label: title.toTitleCase,
    );
  }
}
