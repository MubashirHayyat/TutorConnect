import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';

class TravelRadiusScreen extends StatefulWidget {
  const TravelRadiusScreen({super.key});

  @override
  State<TravelRadiusScreen> createState() => _TravelRadiusScreenState();
}

class _TravelRadiusScreenState extends State<TravelRadiusScreen> {
  double _radius = 15.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.travelRadius),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 64,
                      color: Color(0xFF00A896),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      '${_radius.toStringAsFixed(0)} km',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00A896),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      AppStrings.maximumTravelDistance,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              AppStrings.adjustRadius,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Slider(
              value: _radius,
              min: 5,
              max: 50,
              divisions: 45,
              label: '${_radius.toStringAsFixed(0)} km',
              onChanged: (value) {
                setState(() {
                  _radius = value;
                });
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('5 km', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('50 km', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 32),
            Card(
              color: Colors.grey[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Colors.grey),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Students within ${_radius.toStringAsFixed(0)} km from your location will be able to see and book your sessions.',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Travel radius set to ${_radius.toStringAsFixed(0)} km',
                  ),
                  backgroundColor: const Color(0xFF00A896),
                ),
              );
              Navigator.of(context).pop();
            },
            child: const Text(AppStrings.save),
          ),
        ),
      ),
    );
  }
}

