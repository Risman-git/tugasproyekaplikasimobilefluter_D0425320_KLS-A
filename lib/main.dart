import 'package:flutter/material.dart';

void main() => runApp(const BengkelApp());

enum Role { admin, user }

class Booking {
  final String owner;
  final String vehicle;
  final String service;
  bool done;
  String? estimasiSelesai;
  int? estimasiHarga;
  bool sudahBayar;

  Booking({
    required this.owner,
    required this.vehicle,
    required this.service,
    this.done = false,
    this.estimasiSelesai,
    this.estimasiHarga,
    this.sudahBayar = false,
  });
}

class Produk {
  final String nama;
  final String merek;
  final int stok;
  final int harga;
  final String urlGambar;

  const Produk({
    required this.nama,
    required this.merek,
    required this.stok,
    required this.harga,
    required this.urlGambar,
  });
}

final ValueNotifier<List<Booking>> bookings = ValueNotifier([
  Booking(
    owner: 'budi',
    vehicle: 'Honda Beat DD 1234 AB',
    service: 'Ganti Oli',
    estimasiHarga: 50000,
    estimasiSelesai: '30 menit',
  ),
]);

final ValueNotifier<List<Produk>> daftarProduk = ValueNotifier([
  const Produk(nama: 'Oli Mesin', merek: 'Shell Advance AX7', stok: 45, harga: 65000, urlGambar: 'https://i.imgur.com/WzY8xLq.png'),
  const Produk(nama: 'Oli Mesin', merek: 'Castrol Power1', stok: 32, harga: 55000, urlGambar: 'https://i.imgur.com/7KzrF9b.png'),
  const Produk(nama: 'Oli Mesin', merek: 'Yamalube', stok: 28, harga: 48000, urlGambar: 'https://i.imgur.com/2sDc4pA.png'),
  const Produk(nama: 'Oli Mesin', merek: 'Motul', stok: 15, harga: 75000, urlGambar: 'https://i.imgur.com/9Gt7e3D.png'),
  const Produk(nama: 'Ban Motor', merek: 'Michelin', stok: 20, harga: 250000, urlGambar: 'https://i.imgur.com/WzY8xLq.png'),
  const Produk(nama: 'Ban Motor', merek: 'Dunlop', stok: 18, harga: 220000, urlGambar: 'https://i.imgur.com/7KzrF9b.png'),
  const Produk(nama: 'Ban Motor', merek: 'IRC', stok: 25, harga: 180000, urlGambar: 'https://i.imgur.com/2sDc4pA.png'),
  const Produk(nama: 'Aki Motor', merek: 'GS Astra', stok: 30, harga: 280000, urlGambar: 'https://i.imgur.com/9Gt7e3D.png'),
  const Produk(nama: 'Aki Motor', merek: 'Yuasa', stok: 22, harga: 250000, urlGambar: 'https://i.imgur.com/WzY8xLq.png'),
]);

const List<Map<String, dynamic>> layanan = [
  {'nama': 'Ganti Oli', 'harga': 50000, 'icon': Icons.oil_barrel},
  {'nama': 'Servis Rutin Ringan', 'harga': 100000, 'icon': Icons.build},
  {'nama': 'Servis Rutin Lengkap', 'harga': 150000, 'icon': Icons.build},
  {'nama': 'Servis Rutin Berat', 'harga': 200000, 'icon': Icons.build},
  {'nama': 'Ganti Ban', 'harga': 200000, 'icon': Icons.tire_repair},
  {'nama': 'Tune Up', 'harga': 250000, 'icon': Icons.speed},
  {'nama': 'Ganti Aki', 'harga': 300000, 'icon': Icons.battery_charging_full},
  {'nama': 'Servis Rem', 'harga': 100000, 'icon': Icons.car_repair},
];

const Map<Role, Map<String, String>> akun = {
  Role.admin: {'admin': 'admin123'},
  Role.user: {'budi': 'user123', 'user': 'user123'},
};

String rupiah(int value) {
  final digits = value.toString();
  final result = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    result.write(digits[i]);
    final remaining = digits.length - i - 1;
    if (remaining > 0 && remaining % 3 == 0) result.write('.');
  }
  return 'Rp ${result.toString()}';
}

int hargaLayanan(String nama) {
  final item = layanan.firstWhere(
    (item) => item['nama'] == nama,
    orElse: () => layanan.first,
  );
  return item['harga'] as int;
}

class BengkelApp extends StatelessWidget {
  const BengkelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bengkel Maju Jaya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const LoginPage(),
    );
  }
}

// ---------------- LOGIN ----------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  Role _role = Role.user;
  bool _hidePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    if (akun[_role]?[username] == password) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeShell(role: _role, username: username),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username atau password salah')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 44,
                    child: Icon(Icons.car_repair, size: 48),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Bengkel Maju Jaya',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Text('Silakan login untuk melanjutkan'),
                  const SizedBox(height: 24),
                  SegmentedButton<Role>(
                    segments: const [
                      ButtonSegment(
                        value: Role.user,
                        label: Text('Pengguna'),
                        icon: Icon(Icons.person),
                      ),
                      ButtonSegment(
                        value: Role.admin,
                        label: Text('Admin'),
                        icon: Icon(Icons.admin_panel_settings),
                      ),
                    ],
                    selected: {_role},
                    onSelectionChanged: (selection) {
                      setState(() => _role = selection.first);
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value == null || value.trim().isEmpty
                            ? 'Username wajib diisi'
                            : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _hidePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(_hidePassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() => _hidePassword = !_hidePassword);
                        },
                      ),
                    ),
                    validator: (value) =>
                        value == null || value.isEmpty
                            ? 'Password wajib diisi'
                            : null,
                    onFieldSubmitted: (_) => _login(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: _login,
                      child: Text(
                        'Login sebagai ${_role == Role.admin ? 'Admin' : 'Pengguna'}',
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Akun demo:\nAdmin: admin / admin123\nPengguna: budi / user123 atau user / user123',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- NAVIGASI UTAMA ----------------

class HomeShell extends StatefulWidget {
  final Role role;
  final String username;

  const HomeShell({
    super.key,
    required this.role,
    required this.username,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const titles = [
    'Beranda',
    'Stok Produk',
    'Pembayaran',
    'About',
    'Contact',
  ];

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      BerandaPage(role: widget.role, username: widget.username),
      const StokProdukPage(),
      PembayaranPage(role: widget.role, username: widget.username),
      const AboutPage(),
      const ContactPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_index]),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Stok Produk',
          ),
          NavigationDestination(
            icon: Icon(Icons.payment),
            label: 'Pembayaran',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            label: 'About',
          ),
          NavigationDestination(
            icon: Icon(Icons.contact_phone_outlined),
            label: 'Contact',
          ),
        ],
      ),
    );
  }
}

// ---------------- BERANDA ----------------

class BerandaPage extends StatelessWidget {
  final Role role;
  final String username;

  const BerandaPage({
    super.key,
    required this.role,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return role == Role.admin
        ? AdminBeranda(username: username)
        : UserBeranda(username: username);
  }
}

class UserBeranda extends StatelessWidget {
  final String username;

  const UserBeranda({super.key, required this.username});

  Future<void> _buatBooking(BuildContext context, [String? pilihanAwal]) async {
    final kendaraanController = TextEditingController();
    String layananDipilih = pilihanAwal ?? layanan.first['nama'] as String;

    final berhasil = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Booking Servis'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: kendaraanController,
                  decoration: const InputDecoration(
                    labelText: 'Kendaraan / Plat Nomor',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: layananDipilih,
                  decoration: const InputDecoration(
                    labelText: 'Pilih layanan',
                    border: OutlineInputBorder(),
                  ),
                  items: layanan.map((item) {
                    return DropdownMenuItem<String>(
                      value: item['nama'] as String,
                      child: Text(item['nama'] as String),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => layananDipilih = value);
                    }
                  },
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Harga awal: ${rupiah(hargaLayanan(layananDipilih))}'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                if (kendaraanController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Kendaraan atau plat nomor wajib diisi'),
                    ),
                  );
                  return;
                }
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Kirim Booking'),
            ),
          ],
        ),
      ),
    );

    if (berhasil == true) {
      bookings.value = [
        ...bookings.value,
        Booking(
          owner: username,
          vehicle: kendaraanController.text.trim(),
          service: layananDipilih,
          estimasiHarga: hargaLayanan(layananDipilih),
          estimasiSelesai: 'Menunggu konfirmasi admin',
        ),
      ];

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Booking berhasil dikirim')),
        );
      }
    }
    kendaraanController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SizedBox(
          height: 170,
          child: PageView(
            children: const [
              PromoCard(color: Colors.red, text: 'Promo Ganti Oli Murah!'),
              PromoCard(color: Colors.blue, text: 'Diskon Servis Rutin!'),
              PromoCard(color: Colors.green, text: 'Sparepart Berkualitas!'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, $username 👋',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 6),
              const Text('Kendaraan bermasalah? Booking servis sekarang.'),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => _buatBooking(context),
                icon: const Icon(Icons.event_available),
                label: const Text('Booking Servis'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Layanan Kami',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.2,
          children: layanan.map((item) {
            return Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _buatBooking(context, item['nama'] as String),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item['icon'] as IconData,
                          size: 30, color: colorScheme.primary),
                      const SizedBox(height: 8),
                      Text(
                        item['nama'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(rupiah(item['harga'] as int)),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        Text(
          'Booking Saya',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        ValueListenableBuilder<List<Booking>>(
          valueListenable: bookings,
          builder: (context, data, _) {
            final milikSaya =
                data.where((booking) => booking.owner == username).toList();

            if (milikSaya.isEmpty) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Belum ada booking servis.'),
                ),
              );
            }

            return Column(
              children: milikSaya.reversed
                  .map((booking) => BookingCard(booking: booking))
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

class PromoCard extends StatelessWidget {
  final Color color;
  final String text;

  const PromoCard({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- HALAMAN ADMIN ----------------

class AdminBeranda extends StatelessWidget {
  final String username;

  const AdminBeranda({super.key, required this.username});

  Future<void> _aturBooking(BuildContext context, Booking booking) async {
    final hargaController = TextEditingController(
      text: (booking.estimasiHarga ?? hargaLayanan(booking.service)).toString(),
    );
    final waktuController = TextEditingController(
      text: booking.estimasiSelesai ?? '1 jam',
    );

    final simpan = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Atur Booking'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Estimasi harga (angka)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: waktuController,
              decoration: const InputDecoration(
                labelText: 'Estimasi selesai',
                hintText: 'Contoh: 1 jam',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (simpan == true) {
      final harga = int.tryParse(hargaController.text.trim());
      final waktu = waktuController.text.trim();

      if (harga == null || harga < 0 || waktu.isEmpty) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Isi harga dan estimasi waktu dengan benar')),
          );
        }
      } else {
        booking.estimasiHarga = harga;
        booking.estimasiSelesai = waktu;
        bookings.notifyListeners();
      }
    }

    hargaController.dispose();
    waktuController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Booking>>(
      valueListenable: bookings,
      builder: (context, data, _) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Selamat datang, $username',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.assignment),
                title: const Text('Total booking'),
                trailing: Text(
                  '${data.length}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Daftar Booking Pelanggan',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (data.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Belum ada booking dari pengguna.'),
                ),
              ),
            ...data.map((booking) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.owner,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('Kendaraan: ${booking.vehicle}'),
                      Text('Layanan: ${booking.service}'),
                      Text(
                        'Estimasi harga: ${booking.estimasiHarga == null ? 'Belum diatur' : rupiah(booking.estimasiHarga!)}',
                      ),
                      Text(
                        'Estimasi selesai: ${booking.estimasiSelesai ?? 'Belum diatur'}',
                      ),
                      Text('Status servis: ${booking.done ? 'Selesai' : 'Dalam proses'}'),
                      Text('Pembayaran: ${booking.sudahBayar ? 'Lunas' : 'Belum dibayar'}'),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => _aturBooking(context, booking),
                            icon: const Icon(Icons.edit),
                            label: const Text('Atur harga/waktu'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: () {
                              booking.done = !booking.done;
                              bookings.notifyListeners();
                            },
                            icon: Icon(
                              booking.done ? Icons.refresh : Icons.check_circle,
                            ),
                            label: Text(
                              booking.done ? 'Batalkan selesai' : 'Tandai selesai',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}

class BookingCard extends StatelessWidget {
  final Booking booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(
          booking.done ? Icons.check_circle : Icons.pending_actions,
          color: booking.done ? Colors.green : Colors.orange,
        ),
        title: Text(booking.service),
        subtitle: Text(
          '${booking.vehicle}\n'
          'Estimasi: ${booking.estimasiSelesai ?? 'Menunggu admin'}\n'
          'Harga: ${booking.estimasiHarga == null ? 'Menunggu admin' : rupiah(booking.estimasiHarga!)}',
        ),
        isThreeLine: true,
        trailing: Text(booking.done ? 'Selesai' : 'Proses'),
      ),
    );
  }
}

// ---------------- STOK PRODUK ----------------

class StokProdukPage extends StatelessWidget {
  const StokProdukPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Produk>>(
      valueListenable: daftarProduk,
      builder: (context, products, _) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Daftar Stok Produk',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ...products.map((product) {
              return Card(
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      product.urlGambar,
                      width: 58,
                      height: 58,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          width: 58,
                          height: 58,
                          child: Icon(Icons.inventory_2, size: 34),
                        );
                      },
                    ),
                  ),
                  title: Text(
                    product.merek,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${product.nama}\nStok: ${product.stok} unit'),
                  isThreeLine: true,
                  trailing: Text(rupiah(product.harga)),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}

// ---------------- PEMBAYARAN ----------------

class PembayaranPage extends StatelessWidget {
  final Role role;
  final String username;

  const PembayaranPage({
    super.key,
    required this.role,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Booking>>(
      valueListenable: bookings,
      builder: (context, data, _) {
        final daftarTagihan = role == Role.admin
            ? data
            : data.where((booking) => booking.owner == username).toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Informasi Pembayaran',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            if (daftarTagihan.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Belum ada tagihan pembayaran.'),
                ),
              ),
            ...daftarTagihan.map((booking) {
              final harga =
                  booking.estimasiHarga ?? hargaLayanan(booking.service);

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.service,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text('Pemilik: ${booking.owner}'),
                      Text('Kendaraan: ${booking.vehicle}'),
                      const SizedBox(height: 8),
                      Text(
                        'Total: ${rupiah(harga)}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            booking.sudahBayar
                                ? Icons.check_circle
                                : Icons.pending,
                            color: booking.sudahBayar
                                ? Colors.green
                                : Colors.orange,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            booking.sudahBayar
                                ? 'Sudah dibayar'
                                : 'Belum dibayar',
                          ),
                        ],
                      ),
                      if (!booking.sudahBayar) ...[
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton(
                            onPressed: () {
                              if (role == Role.admin) {
                                booking.sudahBayar = true;
                                bookings.notifyListeners();
                              } else {
                                showDialog<void>(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: const Text('Konfirmasi Pembayaran'),
                                    content: Text(
                                      'Silakan lakukan pembayaran sebesar ${rupiah(harga)} di kasir bengkel. Setelah pembayaran diterima, admin akan memperbarui status menjadi lunas.',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(dialogContext),
                                        child: const Text('Mengerti'),
                                      ),
                                    ],
                                  ),
                                );
                              }
                            },
                            child: Text(
                              role == Role.admin
                                  ? 'Tandai lunas'
                                  : 'Cara pembayaran',
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}

// ---------------- ABOUT ----------------

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Icon(Icons.car_repair, size: 72, color: Colors.deepOrange),
        SizedBox(height: 16),
        Text(
          'Bengkel Maju Jaya',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        Text(
          'Bengkel Maju Jaya merupakan aplikasi layanan bengkel yang membantu pelanggan melihat produk, memilih layanan servis, membuat booking, dan memantau informasi pembayaran.',
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: Icon(Icons.check_circle_outline),
            title: Text('Layanan servis kendaraan'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.inventory_2_outlined),
            title: Text('Informasi stok produk'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.receipt_long),
            title: Text('Informasi booking dan pembayaran'),
          ),
        ),
      ],
    );
  }
}

// ---------------- CONTACT ----------------

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Icon(Icons.contact_support, size: 72, color: Colors.deepOrange),
        SizedBox(height: 16),
        Text(
          'Hubungi Kami',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: Icon(Icons.store),
            title: Text('Bengkel Maju Jaya'),
            subtitle: Text('Layanan servis dan suku cadang kendaraan'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.phone),
            title: Text('Nomor Telepon'),
            subtitle: Text('Tambahkan nomor telepon bengkel di sini'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.location_on),
            title: Text('Alamat'),
            subtitle: Text('Tambahkan alamat bengkel di sini'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.access_time),
            title: Text('Jam Operasional'),
            subtitle: Text('Senin - Sabtu, 08.00 - 17.00'),
          ),
        ),
      ],
    );
  }
}