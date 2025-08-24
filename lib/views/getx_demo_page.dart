// GetX State Management Demo
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Controller - Quản lý state và logic
class CounterController extends GetxController {
  // Reactive variable - tự động cập nhật UI khi thay đổi
  var count = 0.obs;
  
  void increment() {
    count++;
  }
  
  void decrement() {
    count--;
  }
  
  void reset() {
    count.value = 0;
  }
}

class GetXDemoPage extends StatelessWidget {
  const GetXDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Đăng ký controller
    final CounterController controller = Get.put(CounterController());
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('GetX Demo'),
        backgroundColor: Colors.purple[100],
      ),
      body: Padding(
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
                      'GetX State Management',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.purple[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '✅ Cực kỳ đơn giản (.obs + Obx)\n'
                      '✅ Hiệu suất cao, ít boilerplate\n'
                      '✅ Bao gồm routing, dependency injection\n'
                      '✅ Phù hợp mọi quy mô ứng dụng',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Counter Display
            Obx(() => Card(
              color: Colors.purple[50],
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const Text(
                      'Current Count:',
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      '${controller.count}',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                  ],
                ),
              ),
            )),
            const SizedBox(height: 20),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: controller.decrement,
                  icon: const Icon(Icons.remove),
                  label: const Text('Giảm'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[100],
                    foregroundColor: Colors.red[700],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: controller.reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.grey[700],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: controller.increment,
                  icon: const Icon(Icons.add),
                  label: const Text('Tăng'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[100],
                    foregroundColor: Colors.green[700],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // GetX Features Demo
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GetX Features Demo:',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Get.snackbar(
                                'GetX Snackbar',
                                'Không cần context!',
                                backgroundColor: Colors.purple[100],
                                colorText: Colors.purple[700],
                              );
                            },
                            child: const Text('Show Snackbar'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Get.dialog(
                                AlertDialog(
                                  title: const Text('GetX Dialog'),
                                  content: const Text('Dialog không cần context!'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Get.back(),
                                      child: const Text('OK'),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: const Text('Show Dialog'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Code Example
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cách sử dụng GetX:',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            '''// 1. Tạo Controller
class CounterController extends GetxController {
  var count = 0.obs; // Reactive variable
  
  void increment() {
    count++; // Tự động cập nhật UI
  }
}

// 2. Đăng ký controller
final controller = Get.put(CounterController());

// 3. Sử dụng Obx để lắng nghe thay đổi
Obx(() => Text('Count: \${controller.count}'))

// 4. Gọi method trực tiếp
controller.increment();

// 5. GetX không cần context
Get.snackbar('Title', 'Message');
Get.dialog(AlertDialog(...));
Get.to(NextPage());

// 6. Dependency injection
Get.lazyPut(() => UserController());
final user = Get.find<UserController>();''',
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
      ),
    );
  }
}
