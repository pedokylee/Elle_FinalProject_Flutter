import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String selectedPayment = 'Credit Card';
  bool orderPlaced = false;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final int itemCount = args['itemCount'];
    final VoidCallback onClearCart = args['onClearCart'];

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    // Calculate prices
    final double subtotal = itemCount * 12.50;
    final double deliveryFee = 3.99;
    final double tax = subtotal * 0.08;
    final double total = subtotal + deliveryFee + tax;

    return Scaffold(
      backgroundColor: Colors.transparent, // Allow background wrapper to show through
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF6B35), Color(0xFFE63946)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: !isDesktop,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: orderPlaced
          ? _buildOrderConfirmation(context, onClearCart, isDesktop)
          : isDesktop
              ? _buildDesktopLayout(context, itemCount, subtotal, deliveryFee, tax, total, isDesktop)
              : _buildMobileLayout(context, itemCount, subtotal, deliveryFee, tax, total),
      bottomSheet: orderPlaced || isDesktop
          ? null
          : _buildBottomSheet(context, total, isDesktop),
    );
  }

  // Desktop layout
  Widget _buildDesktopLayout(BuildContext context, int itemCount, double subtotal, 
                             double deliveryFee, double tax, double total, bool isDesktop) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left side - Order details
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderSection(context, itemCount, isDesktop),
                    const SizedBox(height: 24),
                    _buildDeliveryAddress(context, isDesktop),
                    const SizedBox(height: 20),
                    _buildPaymentMethod(context, isDesktop),
                  ],
                ),
              ),
              const SizedBox(width: 32),
              // Right side - Price summary
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    _buildPriceSummary(context, subtotal, deliveryFee, tax, total, isDesktop),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            orderPlaced = true;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.check_circle, size: 24),
                            const SizedBox(width: 8),
                            Text(
                              'Place Order - \$${total.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Mobile layout
  Widget _buildMobileLayout(BuildContext context, int itemCount, double subtotal, 
                           double deliveryFee, double tax, double total) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderSection(context, itemCount, false),
          const SizedBox(height: 20),
          _buildDeliveryAddress(context, false),
          _buildPaymentMethod(context, false),
          _buildPriceSummary(context, subtotal, deliveryFee, tax, total, false),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context, int itemCount, bool isDesktop) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isDesktop ? 32 : 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6B35), Color(0xFFE63946)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(isDesktop ? 24 : 30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Summary',
            style: TextStyle(
              color: Colors.white,
              fontSize: isDesktop ? 28 : 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$itemCount items in your cart',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: isDesktop ? 18 : 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryAddress(BuildContext context, bool isDesktop) {
    return _buildSectionCard(
      context,
      icon: Icons.location_on,
      title: 'Delivery Address',
      isDesktop: isDesktop,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Home',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: isDesktop ? 18 : 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '123 Main Street, Danao City\nCentral Visayas, Philippines',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: isDesktop ? 16 : 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit, size: 18),
            label: const Text('Change Address'),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFFF6B35),
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethod(BuildContext context, bool isDesktop) {
    return _buildSectionCard(
      context,
      icon: Icons.payment,
      title: 'Payment Method',
      isDesktop: isDesktop,
      child: Column(
        children: [
          _buildPaymentOption('Credit Card', Icons.credit_card, isDesktop),
          _buildPaymentOption('PayPal', Icons.account_balance_wallet, isDesktop),
          _buildPaymentOption('Cash on Delivery', Icons.money, isDesktop),
        ],
      ),
    );
  }

  Widget _buildPriceSummary(BuildContext context, double subtotal, double deliveryFee, 
                           double tax, double total, bool isDesktop) {
    return _buildSectionCard(
      context,
      icon: Icons.receipt_long,
      title: 'Price Details',
      isDesktop: isDesktop,
      child: Column(
        children: [
          _buildPriceRow('Subtotal', subtotal, isDesktop),
          const SizedBox(height: 12),
          _buildPriceRow('Delivery Fee', deliveryFee, isDesktop),
          const SizedBox(height: 12),
          _buildPriceRow('Tax', tax, isDesktop),
          Divider(height: isDesktop ? 32 : 24, thickness: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  fontSize: isDesktop ? 24 : 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2D3142),
                ),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: isDesktop ? 28 : 24,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF6B35),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, {
    required IconData icon,
    required String title,
    required Widget child,
    required bool isDesktop,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isDesktop ? 0 : 16,
        vertical: isDesktop ? 0 : 8,
      ),
      padding: EdgeInsets.all(isDesktop ? 28 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isDesktop ? 20 : 16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(isDesktop ? 12 : 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6B35).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFFFF6B35),
                  size: isDesktop ? 28 : 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: isDesktop ? 22 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2D3142),
                ),
              ),
            ],
          ),
          SizedBox(height: isDesktop ? 24 : 16),
          child,
        ],
      ),
    );
  }

  Widget _buildPaymentOption(String method, IconData icon, bool isDesktop) {
    final isSelected = selectedPayment == method;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          padding: EdgeInsets.all(isDesktop ? 12 : 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFF6B35).withOpacity(0.1) : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: isSelected ? const Color(0xFFFF6B35) : Colors.grey,
            size: isDesktop ? 28 : 24,
          ),
        ),
        title: Text(
          method,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xFF2D3142) : Colors.grey[600],
            fontSize: isDesktop ? 17 : 15,
          ),
        ),
        trailing: Radio<String>(
          value: method,
          groupValue: selectedPayment,
          onChanged: (value) {
            setState(() {
              selectedPayment = value!;
            });
          },
          activeColor: const Color(0xFFFF6B35),
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, bool isDesktop) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isDesktop ? 18 : 16,
            color: Colors.grey[600],
          ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isDesktop ? 18 : 16,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF2D3142),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSheet(BuildContext context, double total, bool isDesktop) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                orderPlaced = true;
              });
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, size: 24),
                const SizedBox(width: 8),
                Text(
                  'Place Order - \$${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderConfirmation(BuildContext context, VoidCallback onClearCart, bool isDesktop) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isDesktop ? 600 : double.infinity),
        child: Padding(
          padding: EdgeInsets.all(isDesktop ? 48 : 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(isDesktop ? 32 : 24),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle,
                  size: isDesktop ? 120 : 100,
                  color: Colors.green,
                ),
              ),
              SizedBox(height: isDesktop ? 40 : 32),
              Text(
                'Order Placed Successfully!',
                style: TextStyle(
                  fontSize: isDesktop ? 32 : 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2D3142),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isDesktop ? 20 : 16),
              Text(
                'Your delicious food is on its way!\nEstimated delivery: 30-40 minutes',
                style: TextStyle(
                  fontSize: isDesktop ? 18 : 16,
                  color: Colors.grey[600],
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isDesktop ? 56 : 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    onClearCart();
                    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: isDesktop ? 20 : 16),
                  ),
                  child: Text(
                    'Back to Home',
                    style: TextStyle(
                      fontSize: isDesktop ? 18 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFF6B35),
                  side: const BorderSide(color: Color(0xFFFF6B35), width: 2),
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 40 : 32,
                    vertical: isDesktop ? 20 : 16,
                  ),
                ),
                child: Text(
                  'Track Order',
                  style: TextStyle(
                    fontSize: isDesktop ? 18 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}