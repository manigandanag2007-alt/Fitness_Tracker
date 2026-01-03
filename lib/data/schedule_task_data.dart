import 'package:fitness_app/models/schedule_model.dart';
import 'package:flutter/material.dart';

class ScheduledTaskData{
  final scheduled = const[
    ScheduledModel(
      title: 'Yoga',
      data: 'Today, 9AM - 10AM',
    ),
    ScheduledModel(
      title: 'Body Combat',
      data: 'Tomorrow, 5AM - 6AM',
    ),
    ScheduledModel(
      title: 'Yoga',
      data: 'Wednesday, 9AM - 10AM',
    ),
  ];
}