import 'dart:convert';
import 'dart:io';

class Order {
  String item;
  String itemName;
  double price;
  String currency;
  int quantity;

  Order({
    required this.item,
    required this.itemName,
    required this.price,
    required this.currency,
    required this.quantity,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      item: json['Item'],
      itemName: json['ItemName'],
      price: json['Price'].toDouble(),
      currency: json['Currency'],
      quantity: json['Quantity'],
    );
  }

  Map<String, dynamic> toJson() => {
        'Item': item,
        'ItemName': itemName,
        'Price': price,
        'Currency': currency,
        'Quantity': quantity,
      };

  @override
  String toString() {
    return '${item.padRight(6)} | ${itemName.padRight(18)} | ${price.toString().padLeft(8)} $currency | Qty: $quantity';
  }
}

void main() {
  // 1. Khởi tạo dữ liệu đầy đủ từ iPhone 15 đến 17
  String jsonInput = '''
  [
    {"Item": "A1000", "ItemName": "Iphone 15", "Price": 1200, "Currency": "USD", "Quantity": 1},
    {"Item": "A1002", "ItemName": "Iphone 15 Pro Max", "Price": 1199, "Currency": "USD", "Quantity": 12},
    {"Item": "A1001", "ItemName": "Iphone 16", "Price": 1500, "Currency": "USD", "Quantity": 1},
    {"Item": "A1003", "ItemName": "Iphone 16 Pro Max", "Price": 1299, "Currency": "USD", "Quantity": 11},
    {"Item": "A1004", "ItemName": "Iphone 17", "Price": 999, "Currency": "USD", "Quantity": 20},
    {"Item": "A1005", "ItemName": "Iphone 17 Pro Max", "Price": 1399, "Currency": "USD", "Quantity": 3}
  ]''';
  
  List<dynamic> decodedData = jsonDecode(jsonInput);
  List<Order> orders = decodedData.map((data) => Order.fromJson(data)).toList();

  // 2. Vòng lặp Menu điều hướng
  bool isRunning = true;
  while (isRunning) {
    print('\n========================================');
    print('   HỆ THỐNG QUẢN LÝ ĐƠN HÀNG IPHONE');
    print('========================================');
    print('1. Xem danh sách tất cả đơn hàng');
    print('2. Thêm đơn hàng mới');
    print('3. Tìm kiếm sản phẩm theo tên');
    print('4. Lưu vào file order.json và Thoát');
    print('0. Thoát không lưu');
    stdout.write('Vui lòng chọn chức năng (0-4): ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        print('\n--- DANH SÁCH ĐƠN HÀNG ---');
        print('Mã    | Tên Sản Phẩm       | Giá           | Số lượng');
        print('----------------------------------------------------');
        for (var o in orders) {
          print(o);
        }
        break;

      case '2':
        print('\n--- NHẬP THÔNG TIN ĐƠN HÀNG MỚI ---');
        stdout.write('Mã SP (Item): ');
        String item = stdin.readLineSync() ?? '';
        stdout.write('Tên SP (ItemName): ');
        String itemName = stdin.readLineSync() ?? '';
        stdout.write('Giá (Price): ');
        double price = double.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        stdout.write('Số lượng (Quantity): ');
        int quantity = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

        orders.add(Order(
          item: item,
          itemName: itemName,
          price: price,
          currency: 'USD',
          quantity: quantity,
        ));
        print('>> Đã thêm đơn hàng thành công!');
        break;

      case '3':
        stdout.write('\nNhập tên sản phẩm cần tìm: ');
        String keyword = stdin.readLineSync() ?? '';
        var results = orders.where((o) => o.itemName.toLowerCase().contains(keyword.toLowerCase()));
        
        if (results.isEmpty) {
          print('>> Không tìm thấy đơn hàng nào phù hợp.');
        } else {
          print('>> Kết quả tìm kiếm:');
          results.forEach(print);
        }
        break;

      case '4':
        // Lưu file trước khi thoát
        try {
          String jsonString = jsonEncode(orders.map((o) => o.toJson()).toList());
          File('order.json').writeAsStringSync(jsonString);
          print('\n[Hệ thống] Đã lưu dữ liệu thành công vào file order.json!');
          isRunning = false; 
        } catch (e) {
          print('Lỗi khi ghi file: $e');
        }
        break;

      case '0':
        print('Đang thoát chương trình...');
        isRunning = false;
        break;

      default:
        print('Lựa chọn không hợp lệ. Vui lòng thử lại!');
    }
  }
}