import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';

class SubscriptionView extends StatelessWidget {
  const SubscriptionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Premium')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.star, size: 80, color: Colors.amber),
            const SizedBox(height: 24),
            Text(
              'Upgrade to Pulse Premium',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'Unlock exclusive features like unlimited groups, larger file uploads, and premium badges.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 48),
            _buildPlanCard(context, 'Monthly', '\$4.99'),
            const SizedBox(height: 16),
            _buildPlanCard(context, 'Yearly', '\$49.99', isBestValue: true),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text('Restore Purchases'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent, 
                foregroundColor: Colors.grey,
                shadowColor: Colors.transparent
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard(BuildContext context, String title, String price, {bool isBestValue = false}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: isBestValue ? Border.all(color: AppColors.primary, width: 2) : null,
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
              if (isBestValue) 
                const Text('Best Value', style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const Spacer(),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white)),
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed: () => Get.snackbar('Premium', 'Payment gateway mock'),
            style: ElevatedButton.styleFrom(
              backgroundColor: isBestValue ? AppColors.primary : Colors.grey[800],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('Select'),
          )
        ],
      ),
    );
  }
}
