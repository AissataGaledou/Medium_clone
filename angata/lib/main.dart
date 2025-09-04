import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // ---- PALETTE ----
  static const kWhite   = Color(0xFFFFFFFF);
  static const kBlack   = Color(0xFF000000);
  static const kBrand   = Color(0xFF4A739C); // (unused in UI, brand reserve)
  static const kSurface = Color(0xFFF5F6F7);
  static const kPrimary = Color(0xFF0D80F2);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AnGaTa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: kWhite,
        colorScheme: const ColorScheme.light(
          primary: kPrimary,
          surface: kWhite,
          onSurface: kBlack,
          onPrimary: kWhite,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kWhite,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: kBlack),
          titleTextStyle: TextStyle(
            color: kBlack,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: kSurface,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: kSurface),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: kSurface),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: kPrimary),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          labelStyle: TextStyle(color: kBlack),
          hintStyle: TextStyle(color: kBlack),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimary,
            foregroundColor: kWhite,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        dividerTheme: const DividerThemeData(color: kSurface, thickness: 1),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: kBlack, fontSize: 14),
        ),
      ),
      home: const PaymentPage(),
    );
  }
}

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  // Mock data to mirror the screenshot
  final int _unitPriceCfa = 10000;
  int _quantity = 2;
  final int _seatsLeft = 2;

  String? _selectedPaymentMethod = 'orange_money';

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _focusPhone = FocusNode();
  final _focusEmail = FocusNode();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _focusPhone.dispose();
    _focusEmail.dispose();
    super.dispose();
  }

  String _formatCfa(int amount) {
    final s = amount.toString();
    final buf = StringBuffer();
    int count = 0;
    for (int i = s.length - 1; i >= 0; i--) {
      buf.write(s[i]);
      count++;
      if (count % 3 == 0 && i != 0) buf.write(' ');
    }
    return '${buf.toString().split('').reversed.join()} CFA';
  }

  @override
  Widget build(BuildContext context) {
    final total = _unitPriceCfa * _quantity;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // --- Trip summary (white card with subtle border) ---
          _CardBox(
            child: Row(
              children: [
                // Left: route & meta
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bamako → Segou | 20 Jul, 10:00 AM',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                   
                    ],
                  ),
                ),
                // Right: thumbnail
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/bus1.jpg',
                    width: 76,
                    height: 76,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),

        

          // --- Fare Details ---
          const _SectionTitle('Fare Details'),
          _CardBox(
            child: Column(
              children: [
                _rowLine('Ticket Price', _formatCfa(_unitPriceCfa)),
                const SizedBox(height: 8),
                _rowLine('Quantity', '$_quantity'),
                const Divider(),
                _rowLine('Total', _formatCfa(total), bold: true),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // --- Passenger Details ---
          const _SectionTitle('Passenger Details'),
          _CardBox(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_focusPhone),
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _phoneController,
                  focusNode: _focusPhone,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_focusEmail),
                  decoration: const InputDecoration(labelText: 'Phone'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emailController,
                  focusNode: _focusEmail,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(labelText: 'Email (Optional)', hintText: 'Enter your email'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // --- Payment Method ---
          const _SectionTitle('Payment Method'),
          Column(
            children: [
              _PaymentTile(
                title: 'Orange Money',
                value: 'orange_money',
                group: _selectedPaymentMethod,
                onChanged: (v) => setState(() => _selectedPaymentMethod = v),
              ),
              const SizedBox(height: 8),
              _PaymentTile(
                title: 'Moov Money',
                value: 'moov_money',
                group: _selectedPaymentMethod,
                onChanged: (v) => setState(() => _selectedPaymentMethod = v),
              ),
              const SizedBox(height: 8),
              _PaymentTile(
                title: 'Cash',
                value: 'cash',
                group: _selectedPaymentMethod,
                onChanged: (v) => setState(() => _selectedPaymentMethod = v),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // --- Confirm button ---
          ElevatedButton(
            onPressed: () {
              // TODO: handle pay
              debugPrint('Pay via: $_selectedPaymentMethod');
            },
            child: const Text('Confirm & Pay'),
          ),
        ]),
      ),
    );
  }

  static Widget _rowLine(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(
          value,
          style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w400),
        ),
      ],
    );
  }
}

// ---------- Reusable UI bits ----------

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: _Palette.kBlack,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _CardBox extends StatelessWidget {
  const _CardBox({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _Palette.kWhite, // white cards
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _Palette.kSurface), // subtle outline
      ),
      child: child,
    );
  }
}

class _PaymentTile extends StatelessWidget {
  const _PaymentTile({
    required this.title,
    required this.value,
    required this.group,
    required this.onChanged,
  });

  final String title;
  final String value;
  final String? group;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const kSurface = _Palette.kSurface;
    const kWhite = _Palette.kWhite;
    const kPrimary = _Palette.kPrimary;
    const kBlack = _Palette.kBlack;

    return Container(
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kSurface),
      ),
      child: RadioListTile<String>(
        value: value,
        groupValue: group,
        onChanged: (v) => onChanged(v!),
        activeColor: kPrimary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        title: Text(title, style: const TextStyle(color: kBlack)),
      ),
    );
  }
}

// Simple palette mirror so we can reuse constants here too
class _Palette {
  static const kWhite = Color(0xFFFFFFFF);
  static const kBlack = Color(0xFF000000);
  static const kBrand = Color(0xFF4A739C);
  static const kSurface = Color(0xFFF5F6F7);
  static const kPrimary = Color(0xFF0D80F2);
}
