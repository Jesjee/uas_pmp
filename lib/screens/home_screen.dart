import 'package:flutter/material.dart';
import '../services/data_service.dart';
import 'departement_screen.dart';
import 'karyawan_screen.dart';
import 'penggajian_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DataService _dataService = DataService();

  String _formatRupiah(double value) {
    final str = value.toStringAsFixed(0);
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final posFromRight = str.length - i;
      buffer.write(str[i]);
      if (posFromRight > 1 && posFromRight % 3 == 1) buffer.write('.');
    }
    return 'Rp $buffer';
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final totalDepartemen = _dataService.getAllDepartement().length;
    final totalKaryawan = _dataService.getAllKaryawan().length;
    final daftarPenggajian = _dataService.getAllPenggajian();
    final totalGaji =
    daftarPenggajian.fold<double>(0, (sum, p) => sum + p.totalGaji);

    return Scaffold(
      appBar: AppBar(title: const Text('Sistem Informasi Penggajian')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Ringkasan', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _KartuRingkasan(
                  label: 'Departemen',
                  value: totalDepartemen.toString(),
                  icon: Icons.apartment,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _KartuRingkasan(
                  label: 'Karyawan',
                  value: totalKaryawan.toString(),
                  icon: Icons.people,
                  color: Colors.indigo,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _KartuRingkasan(
            label: 'Total Gaji Dibayarkan',
            value: _formatRupiah(totalGaji),
            icon: Icons.account_balance_wallet,
            color: Colors.green,
            lebar: true,
          ),
          const SizedBox(height: 24),
          Text('Menu', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.apartment_outlined),
              title: const Text('Data Departemen'),
              subtitle: const Text('Lihat, tambah, edit departemen'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const DepartementScreen()));
                _refresh();
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.people_outline),
              title: const Text('Data Karyawan'),
              subtitle: const Text('Lihat, tambah, edit karyawan'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const KaryawanScreen()));
                _refresh();
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.payments_outlined),
              title: const Text('Data Penggajian'),
              subtitle: const Text('Lihat, tambah, edit penggajian'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const PenggajianScreen()));
                _refresh();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _KartuRingkasan extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final bool lebar;

  const _KartuRingkasan({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.lebar = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: lebar ? double.infinity : null,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
        ],
      ),
    );
  }
}