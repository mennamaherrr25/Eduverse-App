import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/features/layout/presentation/cubit/layout_cubit/layout_cubit.dart';
import 'package:e_learning_app/features/layout/presentation/cubit/layout_cubit/layout_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => LayoutCubit(),
      child: BlocConsumer<LayoutCubit, LayoutStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return PopScope(
            canPop: false,
            onPopInvoked: (didPop) async {
              if (didPop) return;
              if (context.read<LayoutCubit>().currentIndex != 0) {
                // لو مش على الـ Home يروح للـ Home
                setState(() => context.read<LayoutCubit>().currentIndex = 0);
              } else {
                // لو على الـ Home يقفل الـ app
                SystemNavigator.pop();
              }
            },
            child: Scaffold(
              body: context
                  .read<LayoutCubit>()
                  .views[context.read<LayoutCubit>().currentIndex],
              bottomNavigationBar: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
                child: BottomNavigationBar(
                  elevation: 0,
                  backgroundColor: AppColors.primaryColor,
                  selectedItemColor: Colors.white,
                  unselectedItemColor: Color.fromARGB(255, 173, 173, 173),
                  // const Color.fromARGB(255, 175, 175, 176),
                  selectedIconTheme: IconThemeData(size: 24),
                  unselectedIconTheme: IconThemeData(size: 20),
                  selectedLabelStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  currentIndex: context.read<LayoutCubit>().currentIndex,
                  onTap: (index) {
                    context.read<LayoutCubit>().changeLayoutNavBarState(index);
                  },
                  items: [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.book),
                      label: 'My Courses',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
