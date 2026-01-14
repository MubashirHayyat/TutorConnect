import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';

class CustomOfferScreen extends StatefulWidget {
  const CustomOfferScreen({super.key});

  @override
  State<CustomOfferScreen> createState() => _CustomOfferScreenState();
}

class _CustomOfferScreenState extends State<CustomOfferScreen> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();
  final _hoursController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _priceController.addListener(() => setState(() {}));
    _hoursController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _priceController.dispose();
    _hoursController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.createCustomOffer),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.local_offer,
                            color: Theme.of(context).primaryColor,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            AppStrings.offerDetails,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _priceController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.totalPrice,
                          prefixIcon: Icon(Icons.attach_money),
                          hintText: AppStrings.enterTotalPrice,
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a price';
                          }
                          if (double.tryParse(value) == null) {
                            return 'Please enter a valid number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _hoursController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.numberOfHours,
                          prefixIcon: Icon(Icons.access_time),
                          hintText: AppStrings.enterNumberOfHours,
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter number of hours';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Please enter a valid number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _descriptionController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.description,
                          prefixIcon: Icon(Icons.description),
                          hintText: AppStrings.describePackage,
                        ),
                        maxLines: 4,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a description';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        AppStrings.offerSummary,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _SummaryRow(
                        label: AppStrings.totalPrice,
                        value: _priceController.text.isEmpty
                            ? '\$0.00'
                            : '\$${_priceController.text}',
                      ),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Number of Hours',
                        value: _hoursController.text.isEmpty
                            ? '0 hours'
                            : '${_hoursController.text} hours',
                      ),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: AppStrings.pricePerHour,
                        value: _calculatePricePerHour(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                // Show success message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(AppStrings.offerSentSuccessfully),
                    backgroundColor: Color(0xFF00A896),
                  ),
                );
                Navigator.of(context).pop();
              }
            },
            child: const Text(AppStrings.sendOffer),
          ),
        ),
      ),
    );
  }

  String _calculatePricePerHour() {
    final price = double.tryParse(_priceController.text);
    final hours = int.tryParse(_hoursController.text);
    
    if (price != null && hours != null && hours > 0) {
      final pricePerHour = price / hours;
      return '\$${pricePerHour.toStringAsFixed(2)}/hr';
    }
    return '\$0.00/hr';
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.grey),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

