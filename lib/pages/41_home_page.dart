import 'package:fitness_app/widgets/side_menu_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:fitness_app/util/responsive.dart';
import '../widgets/dashboard_widget.dart';
import '../widgets/summary_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Scaffold(
      drawer: !isDesktop
        ? const SizedBox(
          width: 250,
          child: SideMenuWidget(),
        )
      : null,
      endDrawer: Responsive.isMobile(context)
          ?SizedBox(
            width: MediaQuery.of(context).size.width * 1.8,
            child: const SummaryWidget(),
          )
          :null,
      body: SafeArea(
          child: Row(
            children: [
              if (isDesktop)
                Expanded(
                  flex: 2,
                      child: SideMenuWidget(),
                ),
              Expanded(
                flex: 7,
                child: DashboardWidget(),
              ),
              if (isDesktop)
                Expanded(
                  flex: 3,
                  child: SummaryWidget(),
                ),
            ],
          )
      ),
    );
  }
}
