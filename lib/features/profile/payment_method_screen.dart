import 'package:flutter/material.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  bool _hasPaymentMethods = true;
  String? _selectedPaymentMethod;

  Widget _buildPaymentMethodItem({
    required String title,
    required String subtitle,
    required String value,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(15.0),
          border: Border.all(
            color: isSelected ? const Color(0xFF00A98F) : Colors.transparent,
            width: 2.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
            isSelected
                ? const Icon(
                    Icons.check_circle,
                    color: Color(0xFF00A98F),
                    size: 24,
                  )
                : const Icon(
                    Icons.radio_button_unchecked,
                    color: Colors.grey,
                    size: 24,
                  ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Payment Method'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: _hasPaymentMethods
          ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildPaymentMethodItem(
                    title: 'Mastercard',
                    subtitle: '**** **** **** 4806',
                    value: 'mastercard',
                    isSelected: _selectedPaymentMethod == 'mastercard',
                  ),
                  _buildPaymentMethodItem(
                    title: 'Visacard',
                    subtitle: '**** **** **** 3484',
                    value: 'visacard',
                    isSelected: _selectedPaymentMethod == 'visacard',
                  ),
                  _buildPaymentMethodItem(
                    title: 'Paypal',
                    subtitle: '**** **** **** 3484',
                    value: 'paypal',
                    isSelected: _selectedPaymentMethod == 'paypal',
                  ),
                  const SizedBox(height: 20),
                  TextButton.icon(
                    onPressed: () {
                      // Handle "Add New Card" action
                    },
                    icon: const Icon(Icons.add, color: Color(0xFF00A98F)),
                    label: const Text(
                      'Add New Card',
                      style: TextStyle(
                        color: Color(0xFF00A98F),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _selectedPaymentMethod != null
                          ? () {
                              // Handle "Continue" button press
                            }
                          : null, // Button is disabled if no card is selected
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00A98F),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.credit_card_off,
                        size: 60,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'No card available',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Please add your card',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: !_hasPaymentMethods
          ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle "Add Card" button press
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00A98F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                  ),
                  child: const Text('Add Card', style: TextStyle(fontSize: 16)),
                ),
              ),
            )
          : null,
    );
  }
}
