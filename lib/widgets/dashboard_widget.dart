import 'package:fitness_app/util/responsive.dart';
import 'package:fitness_app/widgets/summary_widget.dart';
import 'package:flutter/material.dart';

import 'activity_details_card.dart';
import 'header_widget.dart';
import 'line_chart_card.dart';
import 'bar_graph_widget.dart';

class DashboardWidget extends StatelessWidget {
  const DashboardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: ListView(
        children: [
          SizedBox(height: 18),
          HeaderWidget(),
          SizedBox(height: 18),
          ActivityDetailsCard(),
          SizedBox(height: 18),
          LineChartCard(),
          SizedBox(height: 18),
          BarGraphCard(),
          SizedBox(height: 18),
          if (Responsive.isTablet(context)) const SummaryWidget(),
        ],
      ),
    );
  }
}