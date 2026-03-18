import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/payment_method_chip.dart';
import '../widgets/primary_button.dart';
import 'payment_screen.dart';

class PaymentDataScreen extends StatefulWidget {
  const PaymentDataScreen({super.key});

  @override
  State<PaymentDataScreen> createState() => _PaymentDataScreenState();
}

class _PaymentDataScreenState extends State<PaymentDataScreen> {
  String _selectedMethod = 'Credit';
  bool _saveCard = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Payment data',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      Text(
                        'Total price',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '\$2,280.00',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'Payment Method',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            PaymentMethodChip(
                              label: 'PayPal',
                              isSelected: _selectedMethod == 'PayPal',
                              onTap: () =>
                                  setState(() => _selectedMethod = 'PayPal'),
                            ),
                            const SizedBox(width: 12),
                            PaymentMethodChip(
                              label: 'Credit',
                              isSelected: _selectedMethod == 'Credit',
                              onTap: () =>
                                  setState(() => _selectedMethod = 'Credit'),
                            ),
                            const SizedBox(width: 12),
                            PaymentMethodChip(
                              label: 'Wallet',
                              isSelected: _selectedMethod == 'Wallet',
                              onTap: () =>
                                  setState(() => _selectedMethod = 'Wallet'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      const CustomTextField(
                        label: 'Card number',
                        hintText: '**** **** **** ****',
                        prefixIcon: _MasterCardIcon(),
                      ),
                      const SizedBox(height: 20),
                      const Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: CustomTextField(
                              label: 'Valid until',
                              hintText: 'Month / Year',
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            flex: 4,
                            child: CustomTextField(
                              label: 'CVV',
                              hintText: '***',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const CustomTextField(
                        label: 'Card holder',
                        hintText: 'Your name and surname',
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Save card data for future payments',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Switch(
                            value: _saveCard,
                            activeColor: AppColors.primary,
                            onChanged: (val) {
                              setState(() {
                                _saveCard = val;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0, top: 16.0),
                child: PrimaryButton(
                  text: 'Proceed to confirm',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PaymentScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MasterCardIcon extends StatelessWidget {
  const _MasterCardIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: AppColors.mastercardRed,
              shape: BoxShape.circle,
            ),
          ),
          Transform.translate(
            offset: const Offset(-6, 0),
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: AppColors.mastercardYellow.withValues(alpha: 0.9),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
