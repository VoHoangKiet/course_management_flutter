// Provider State Management Demo
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Simple Counter Model with Provider
class CounterProvider with ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners(); // Thông báo UI cập nhật
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class ProviderDemoPage extends StatelessWidget {
  const ProviderDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Provider Demo'),
          backgroundColor: Colors.blue[100],
        ),
        body: const ProviderDemoBody(),
      ),
    );
  }
}

class ProviderDemoBody extends StatelessWidget {
  const ProviderDemoBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Mô tả
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Provider State Management',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '✅ Đơn giản, dễ hiểu\n'
                    '✅ Tích hợp tốt với Flutter\n'
                    '✅ Hiệu suất cao với Consumer\n'
                    '✅ Phù hợp cho ứng dụng nhỏ/vừa',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Counter Display
          Consumer<CounterProvider>(
            builder: (context, counter, child) {
              return Card(
                color: Colors.blue[50],
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      const Text(
                        'Current Count:',
                        style: TextStyle(fontSize: 18),
                      ),
                      Text(
                        '${counter.count}',
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),

          // Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  context.read<CounterProvider>().decrement();
                },
                icon: const Icon(Icons.remove),
                label: const Text('Giảm'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[100],
                  foregroundColor: Colors.red[700],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<CounterProvider>().reset();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[200],
                  foregroundColor: Colors.grey[700],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<CounterProvider>().increment();
                },
                icon: const Icon(Icons.add),
                label: const Text('Tăng'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[100],
                  foregroundColor: Colors.green[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),

          // Code Example
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cách sử dụng Provider:',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          '''// 1. Tạo Provider class
class CounterProvider with ChangeNotifier {
  int _count = 0;
  int get count => _count;
  
  void increment() {
    _count++;
    notifyListeners(); // Cập nhật UI
  }
}

// 2. Wrap với ChangeNotifierProvider
ChangeNotifierProvider(
  create: (context) => CounterProvider(),
  child: MyApp(),
)

// 3. Đọc dữ liệu với Consumer
Consumer<CounterProvider>(
  builder: (context, counter, child) {
    return Text('Count: \${counter.count}');
  },
)

// 4. Gọi method với context.read()
context.read<CounterProvider>().increment();''',
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
