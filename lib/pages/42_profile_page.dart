import 'package:flutter/material.dart';

import '../util/responsive.dart';
import '../widgets/side_menu_widget.dart';
import '../widgets/summary_widget.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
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
                flex: 8,
                child: Container(
                  color: Colors.green,
                ),
              ),
            ],
          )
      ),
    );
  }
}

