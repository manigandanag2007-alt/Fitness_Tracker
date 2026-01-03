import 'package:fitness_app/models/health_model.dart';
import 'package:flutter/material.dart';

class HealthDetails{
  final healthData = const [
    HealthModel(
      icon: 'icons/fire.jpg', value: '305', title: 'Calories '
    ),
    HealthModel(icon: 'icons/footprint.jpg', value: '10,983', title: 'Steps'
    ),
    HealthModel(icon: 'icons/walk.jpg', value: '7km', title: 'Distance'
    ),
    HealthModel(icon: 'icons/sleep.jpg', value: '7h 48m', title: 'Sleep'
    ),
  ];
}