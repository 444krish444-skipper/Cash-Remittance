import 'package:flutter/material.dart';

class DenominationCalculator extends StatefulWidget {
  constfinal Map<String, int> initialQuantities;

const DenominationCalculator({
  super.key,
  this.initialQuantities = const {},
}); DenominationCalculator({super.key});

  @override
  State<DenominationCalculator> createState() =>
      _DenominationCalculatorState();
}

class _DenominationCalculatorState
    extends State<DenominationCalculator> {
  final notes = [500, 200, 100, 50, 20, 10, 5];
  final coins = [20, 10, 5, 2, 1];
late Map<String, int> quantities;

@override
void initState() {
  super.initState();
  quantities = Map.from(widget.initialQuantities);
}

  int get total {
    int amount = 0;

    for (final denomination in notes) {
      amount += denomination *
          (quantities['N$denomination'] ?? 0);
    }

    for (final denomination in coins) {
      amount += denomination *
          (quantities['C$denomination'] ?? 0);
    }

    return amount;
  }

  Widget denominationRow(int value, String prefix) {
    final key = '$prefix$value';

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text('₹$value'),
          ),
          const Text('×'),
          const SizedBox(width: 12),
          SizedBox(
            width: 100,
            child: TextFormField(
              initialValue: quantities[key]?.toString(),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Qty',
                isDense: true,
              ),
              onChanged: (value) {
                setState(() {
                  quantities[key] =
                      int.tryParse(value) ?? 0;
                });
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '₹${value * (quantities[key] ?? 0)}',
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Denomination Calculator'),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                'NOTES',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              for (final value in notes)
                denominationRow(value, 'N'),

              const SizedBox(height: 16),

              const Text(
                'COINS',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              for (final value in coins)
                denominationRow(value, 'C'),

              const Divider(),

              Text(
                'Total: ₹$total',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.pop(
  context,
  Map<String, int>.from(quantities),
);
          child: const Text('Use Amount'),
        ),
      ],
    );
  }
}