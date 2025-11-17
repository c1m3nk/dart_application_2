class Expense {
  // Properties
  String description;
  double amount;
  String category;
  DateTime date;

  // Constructor dengan named parameters
  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  // Method: Cek apakah pengeluaran besar
  bool isMajorExpense() {
    return amount > 100;
  }

  // Method: Dapatkan ringkasan satu baris
  String getSummary() {
    String emoji = isMajorExpense() ? '🔴' : '🟢';
    return '$emoji $description: ${getFormattedAmount()} [$category]';
  }

  // Method: Dapatkan amount terformat dengan 2 desimal
  String getFormattedAmount() {
    return '\$${amount.toStringAsFixed(2)}';
  }

  // Method: Dapatkan tanggal terformat (tanpa waktu)
  String getFormattedDate() {
    return date.toString().split(' ')[0];
  }

  bool isThisMonth() {
    DateTime now = DateTime.now();
    return date.year == now.year && date.month == now.month;
  }

}

void main() {
  var expenses = [
    Expense(
      description: 'Sewa',
      amount: 1200.00,
      category: 'Tagihan',
      date: DateTime(2025, 10, 1),
    ),
    Expense(
      description: 'Makan siang',
      amount: 15.50,
      category: 'Makanan',
      date: DateTime(2025, 10, 5),
    ),
    Expense(
      description: 'Kopi',
      amount: 4.50,
      category: 'Makanan',
      date: DateTime(2025, 10, 6),
    ),
    Expense(
      description: 'Belanja',
      amount: 89.30,
      category: 'Makanan',
      date: DateTime(2025, 10, 7),
    ),
    Expense(
      description: 'Uber',
      amount: 12.00,
      category: 'Transport',
      date: DateTime(2025, 10, 8),
    ),
  ];

  // 1. Print expenses bulan ini
  print('PENGELUARAN BULAN INI:');
  for (var expense in expenses) {
    if (expense.isThisMonth()) {
      print(expense.getSummary());
    }
  }

  // 2. Total expense makanan
  double foodTotal = 0;
  for (var expense in expenses) {
    if (expense.category == 'Makanan') {
      foodTotal += expense.amount;
    }
  }
  print('\nTotal makanan: \$${foodTotal.toStringAsFixed(2)}');

  // 3. Temukan expense terbesar
  Expense? largest;
  for (var expense in expenses) {
    if (largest == null || expense.amount > largest.amount) {
      largest = expense;
    }
  }
  print('Terbesar: ${largest?.getSummary()}');

  // 4. Hitung pengeluaran besar
  int majorCount = 0;
  for (var expense in expenses) {
    if (expense.isMajorExpense()) {
      majorCount++;
    }
  }
  print('Pengeluaran besar: $majorCount');
}
