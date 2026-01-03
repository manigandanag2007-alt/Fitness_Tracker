import 'package:fitness_app/widgets/pie_chart_widget.dart';
import 'package:fitness_app/widgets/scheduled_widget.dart';
import 'package:fitness_app/widgets/summary_details_widget.dart';
import 'package:flutter/material.dart';

class SummaryWidget extends StatelessWidget {
  const SummaryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: ListView(
            children: [
              SizedBox(height: 20,),
              Chart(),
              SizedBox(height: 20,),
              Center(
                child: Text(
                  "Summary",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 16,),
              Padding(
                padding: EdgeInsets.all(20.0),
                child: SummaryDetails(),
              ),
              SizedBox(height: 20,),
              Scheduled(),
            ],
          ),
      ),
    );
  }
}
