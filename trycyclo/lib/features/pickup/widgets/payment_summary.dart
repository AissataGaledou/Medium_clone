import 'package:flutter/material.dart';
import 'receipt_info_row.dart';

class PaymentSummary extends StatelessWidget {
  final double subtotal;
  final double discountAmount;
  final double finalAmount;
  final String paymentMethod;

  const PaymentSummary({
    super.key,
    required this.subtotal,
    required this.discountAmount,
    required this.finalAmount,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, // Changed from grey[50] to white
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          // Subtotal
          ReceiptInfoRow(
            icon: Icons.receipt_long,
            label: 'Subtotal',
            value: 'GH₵${subtotal.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 12),
          
          // Discount (if any)
          if (discountAmount > 0) ...[
            ReceiptInfoRow(
              icon: Icons.discount,
              label: 'Discount (15%)',
              value: '-GH₵${discountAmount.toStringAsFixed(2)}',
            ),
            const SizedBox(height: 12),
          ],
          
          // Final amount
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Colors.grey),
              ),
            ),
            child: ReceiptInfoRow(
              icon: Icons.attach_money,
              label: 'Total Paid',
              value: 'GH₵${finalAmount.toStringAsFixed(2)}',
            ),
          ),
          const SizedBox(height: 12),
          
          // Payment method
          ReceiptInfoRow(
            icon: paymentMethod.toLowerCase() == 'cash' ? Icons.money : Icons.phone_android,
            label: 'Payment Method',
            value: paymentMethod,
          ),
        ],
      ),
    );
  }
}
