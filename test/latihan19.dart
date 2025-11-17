class BudgetCategory {
  String name;
  double limit;
  double expense = 0.0;

  BudgetCategory(this.name, this.limit);

  void addExpense(double amount) {
    expense += amount;
    _checkAlert();
  }

  void _checkAlert() {
    double percentage = (expense / limit) * 100;

    if (percentage >= 100) {
      print("⚠️  ALERT: Pengeluaran kategori '$name' SUDAH MELEBIHI batas!");
    } else if (percentage >= 80) {
      print("⚠️  WARNING: Pengeluaran '$name' sudah mencapai ${percentage.toStringAsFixed(1)}% dari limit!");
    }
  }

  double get remaining => limit - expense;

  void report() {
    print("Kategori: $name");
    print("  - Limit: Rp${limit.toStringAsFixed(2)}");
    print("  - Pengeluaran: Rp${expense.toStringAsFixed(2)}");
    print("  - Sisa: Rp${remaining.toStringAsFixed(2)}");
    print("---------------------------------------");
  }
}

class UserProfile {
  String username;
  String password;
  String email;
  List<BudgetCategory> categories = [];

  UserProfile(this.username, this.password, this.email);

  void addCategory(String name, double limit) {
    categories.add(BudgetCategory(name, limit));
  }

  void addExpense(String categoryName, double amount) {
    for (var cat in categories) {
      if (cat.name.toLowerCase() == categoryName.toLowerCase()) {
        cat.addExpense(amount);
        return;
      }
    }
    print("❌ Kategori '$categoryName' tidak ditemukan untuk user $username.");
  }

  void generateReport() {
    print("\n======= LAPORAN BUDGET UNTUK $username =======");
    for (var cat in categories) {
      cat.report();
    }
  }

  void updateProfile({String? newEmail, String? newPassword}) {
    if (newEmail != null) email = newEmail;
    if (newPassword != null) password = newPassword;
    print("✅ Profil user '$username' berhasil diperbarui!");
  }
}

class BudgetSystem {
  List<UserProfile> users = [];
  UserProfile? currentUser;

  void register(String username, String password, String email) {
    if (users.any((u) => u.username == username)) {
      print("❌ Username sudah terdaftar!");
      return;
    }
    users.add(UserProfile(username, password, email));
    print("✅ Registrasi berhasil untuk user '$username'!");
  }

  bool login(String username, String password) {
    for (var user in users) {
      if (user.username == username && user.password == password) {
        currentUser = user;
        print("🔓 Login berhasil! Selamat datang, $username!");
        return true;
      }
    }
    print("❌ Login gagal! Username atau password salah.");
    return false;
  }

  void logout() {
    if (currentUser != null) {
      print("🔒 User '${currentUser!.username}' telah logout.");
      currentUser = null;
    } else {
      print("❌ Tidak ada user yang sedang login.");
    }
  }

  void currentUserReport() {
    if (currentUser == null) {
      print("❌ Harap login terlebih dahulu.");
      return;
    }
    currentUser!.generateReport();
  }
}

void main() {
  var system = BudgetSystem();

  // === Simulasi Penggunaan ===
  system.register("rafi", "12345", "rafi@email.com");
  system.register("firman", "abcde", "firman@email.com");

  // Login sebagai Rafi
  system.login("rafi", "12345");

  system.currentUser!.addCategory("Makan", 1000000);
  system.currentUser!.addCategory("Transport", 500000);

  system.currentUser!.addExpense("Makan", 850000);  // warning
  system.currentUser!.addExpense("Makan", 200000);  // alert
  system.currentUser!.addExpense("Transport", 300000);

  system.currentUserReport();

  // Logout Rafi, login Firman
  system.logout();
  system.login("firman", "abcde");

  system.currentUser!.addCategory("Gaming", 400000);
  system.currentUser!.addExpense("Gaming", 350000);
  system.currentUserReport();
}