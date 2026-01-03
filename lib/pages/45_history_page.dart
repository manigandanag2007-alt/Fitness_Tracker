import 'package:flutter/material.dart';

import '../util/responsive.dart';
import '../widgets/dashboard_widget.dart';
import '../widgets/side_menu_widget.dart';
import '../widgets/summary_widget.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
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
                child: Container(
                  color: Colors.lightGreen,
                ),
              ),
            ],
          )
      ),
    );
  }
}

