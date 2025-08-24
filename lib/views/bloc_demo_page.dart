// Bloc State Management Demo
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Events - Các hành động người dùng có thể thực hiện
abstract class CounterEvent {}

class IncrementEvent extends CounterEvent {}
class DecrementEvent extends CounterEvent {}
class ResetEvent extends CounterEvent {}

// State - Trạng thái của ứng dụng
class CounterState {
  final int count;
  
  const CounterState({required this.count});
}

// Bloc - Xử lý logic nghiệp vụ
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(count: 0)) {
    // Đăng ký các event handlers
    on<IncrementEvent>((event, emit) {
      emit(CounterState(count: state.count + 1));
    });
    
    on<DecrementEvent>((event, emit) {
      emit(CounterState(count: state.count - 1));
    });
    
    on<ResetEvent>((event, emit) {
      emit(const CounterState(count: 0));
    });
  }
}

class BlocDemoPage extends StatelessWidget {
  const BlocDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Bloc Demo'),
          backgroundColor: Colors.orange[100],
        ),
        body: const BlocDemoBody(),
      ),
    );
  }
}

class BlocDemoBody extends StatelessWidget {
  const BlocDemoBody({super.key});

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
                    'Bloc State Management',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '✅ Kiến trúc rõ ràng (Event → Bloc → State)\n'
                    '✅ Dễ test và debug\n'
                    '✅ Phù hợp cho ứng dụng phức tạp\n'
                    '✅ Tách biệt UI và business logic',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Counter Display
          BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) {
              return Card(
                color: Colors.orange[50],
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      const Text(
                        'Current Count:',
                        style: TextStyle(fontSize: 18),
                      ),
                      Text(
                        '${state.count}',
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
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
                  context.read<CounterBloc>().add(DecrementEvent());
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
                  context.read<CounterBloc>().add(ResetEvent());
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
                  context.read<CounterBloc>().add(IncrementEvent());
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
                      'Cách sử dụng Bloc:',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          '''// 1. Định nghĩa Events
abstract class CounterEvent {}
class IncrementEvent extends CounterEvent {}

// 2. Định nghĩa State
class CounterState {
  final int count;
  const CounterState({required this.count});
}

// 3. Tạo Bloc
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(count: 0)) {
    on<IncrementEvent>((event, emit) {
      emit(CounterState(count: state.count + 1));
    });
  }
}

// 4. Wrap với BlocProvider
BlocProvider(
  create: (context) => CounterBloc(),
  child: MyApp(),
)

// 5. Đọc state với BlocBuilder
BlocBuilder<CounterBloc, CounterState>(
  builder: (context, state) {
    return Text('Count: \${state.count}');
  },
)

// 6. Gửi event
context.read<CounterBloc>().add(IncrementEvent());''',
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
