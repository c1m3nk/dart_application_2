
class BudgetCategory {
  String name;
  double limit;
  double expense = 0.0;

  BudgetCategory(this.name, this.limit);

  // Menambah pengeluaran
  void addExpense(double amount) {
    expense += amount;
    _checkAlert();
  }

  // Mengecek apakah sudah mendekati limit
  void _checkAlert() {
    double percentage = (expense / limit) * 100;

    if (percentage >= 100) {
      print("⚠️  ALERT: Pengeluaran kategori '$name' SUDAH MELEBIHI batas!");
    } else if (percentage >= 80) {
      print("⚠️  WARNING: Pengeluaran '$name' sudah mencapai ${percentage.toStringAsFixed(1)}% dari limit!");
    }
  }

  // Menghitung sisa budget
  double get remaining => limit - expense;

  // Menampilkan laporan per kategori
  void report() {
    print("Kategori: $name");
    print("  - Limit: Rp${limit.toStringAsFixed(2)}");
    print("  - Pengeluaran: Rp${expense.toStringAsFixed(2)}");
    print("  - Sisa: Rp${remaining.toStringAsFixed(2)}");
    print("---------------------------------------");
  }
}

class BudgetSystem {
  List<BudgetCategory> categories = [];

  // Menambah kategori baru
  void addCategory(String name, double limit) {
    categories.add(BudgetCategory(name, limit));
  }

  // Menambah pengeluaran pada kategori tertentu
  void addExpense(String categoryName, double amount) {
    for (var cat in categories) {
      if (cat.name.toLowerCase() == categoryName.toLowerCase()) {
        cat.addExpense(amount);
        return;
      }
    }
    print("❌ Kategori '$categoryName' tidak ditemukan.");
  }

  // Generate laporan seluruh kategori
  void generateReport() {
    print("\n======= LAPORAN BUDGET BULANAN =======");
    for (var cat in categories) {
      cat.report();
    }
  }
}

void main() {
  var myBudget = BudgetSystem();

  // 1️⃣ Menambahkan kategori dan limit
  myBudget.addCategory("Makan", 1000000);
  myBudget.addCategory("Transportasi", 500000);
  myBudget.addCategory("Hiburan", 300000);

  // 2️⃣ Menambahkan pengeluaran
  myBudget.addExpense("Makan", 750000);
  myBudget.addExpense("Makan", 120000);   // warning (mendekati limit)
  myBudget.addExpense("Hiburan", 310000); // alert (melebihi limit)
  myBudget.addExpense("Transportasi", 200000);

  // 3️⃣ Generate laporan
  myBudget.generateReport();
}