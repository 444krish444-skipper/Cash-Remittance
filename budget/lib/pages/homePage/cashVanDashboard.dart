import 'package:flutter/material.dart';

class CashVanDashboard extends StatelessWidget {
  const CashVanDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF2563EB);
    const teal = Color(0xFF0D9488);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Remittance and TA',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Cash Van',
                    style: TextStyle(
                      color: blue,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Trip Date: —'),
                  const Text('Status: No active trip'),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      FilledButton(
                        onPressed: null,
                        child: const Text('Start Trip'),
                      ),
                      OutlinedButton(
                        onPressed: null,
                        child: const Text('End Trip'),
                      ),
                      OutlinedButton(
                        onPressed: null,
                        child: const Text('View PDF'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    title: Text('Van Limit'),
                    subtitle: Text('₹10 crore'),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  child: ListTile(
                    title: Text('Available Balance'),
                    subtitle: Text(
                      '—',
                      style: TextStyle(color: teal),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}