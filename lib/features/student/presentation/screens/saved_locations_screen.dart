import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/mock_data.dart';
import '../../../../core/widgets/icon_container.dart';

class SavedLocationsScreen extends StatelessWidget {
  const SavedLocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locations = MockData.locations;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.savedLocations),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: locations.length,
        itemBuilder: (context, index) {
          final location = locations[index];
          
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const IconContainer(
                icon: Icons.location_on,
                size: 48,
              ),
              title: Text(
                location['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(location['address']!),
                  const SizedBox(height: 4),
                  Text(
                    '${AppStrings.building}: ${location['buildingNumber']!}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  if (location['notes']!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      '${AppStrings.notes}: ${location['notes']!}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey, fontStyle: FontStyle.italic),
                    ),
                  ],
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.edit_outlined, size: 20),
                onPressed: () {},
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

