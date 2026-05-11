import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/date_formatter.dart';
import '../../domain/entities/car.dart';
import '../cubit/car_cubit.dart';
import '../widgets/premium_text_field.dart';

class CarFormPage extends StatefulWidget {
  const CarFormPage({super.key, this.car});

  final Car? car;

  @override
  State<CarFormPage> createState() => _CarFormPageState();
}

class _CarFormPageState extends State<CarFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaController;
  late final TextEditingController _merkController;
  late final TextEditingController _hargaController;
  late final TextEditingController _tahunController;
  late final TextEditingController _warnaController;
  late final TextEditingController _stokController;
  late final TextEditingController _deskripsiController;
  late final TextEditingController _imageUrlController;

  String _status = 'Tersedia';
  String _priority = 'Medium';
  DateTime? _dueDate;
  bool _saving = false;

  bool get _isEdit => widget.car != null;

  @override
  void initState() {
    super.initState();
    final car = widget.car;
    _namaController = TextEditingController(text: car?.namaMobil ?? '');
    _merkController = TextEditingController(text: car?.merk ?? '');
    _hargaController = TextEditingController(text: car == null ? '' : car.harga.toStringAsFixed(0));
    _tahunController = TextEditingController(text: car?.tahun.toString() ?? DateTime.now().year.toString());
    _warnaController = TextEditingController(text: car?.warna ?? '');
    _stokController = TextEditingController(text: car?.stok.toString() ?? '1');
    _deskripsiController = TextEditingController(text: car?.deskripsi ?? '');
    _imageUrlController = TextEditingController(text: car?.imageUrl ?? '');
    _status = car?.status ?? 'Tersedia';
    _priority = car?.priority ?? 'Medium';
    _dueDate = car?.dueDate;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _merkController.dispose();
    _hargaController.dispose();
    _tahunController.dispose();
    _warnaController.dispose();
    _stokController.dispose();
    _deskripsiController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 160,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsetsDirectional.only(start: 20, bottom: 16),
              title: Text(_isEdit ? 'Edit Mobil' : 'Tambah Mobil', style: const TextStyle(fontWeight: FontWeight.w900)),
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 24, top: 30),
                    child: Icon(
                      _isEdit ? Icons.edit_rounded : Icons.add_road_rounded,
                      size: 86,
                      color: Colors.white24,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      PremiumTextField(
                        controller: _namaController,
                        label: 'Nama mobil',
                        icon: Icons.directions_car_rounded,
                        validator: _required,
                      ),
                      const SizedBox(height: 14),
                      PremiumTextField(
                        controller: _merkController,
                        label: 'Merk',
                        icon: Icons.workspace_premium_rounded,
                        validator: _required,
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: PremiumTextField(
                              controller: _hargaController,
                              label: 'Harga',
                              icon: Icons.payments_rounded,
                              keyboardType: TextInputType.number,
                              validator: _numberRequired,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: PremiumTextField(
                              controller: _tahunController,
                              label: 'Tahun',
                              icon: Icons.calendar_month_rounded,
                              keyboardType: TextInputType.number,
                              validator: _yearValidator,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: PremiumTextField(
                              controller: _warnaController,
                              label: 'Warna',
                              icon: Icons.palette_rounded,
                              validator: _required,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: PremiumTextField(
                              controller: _stokController,
                              label: 'Stok',
                              icon: Icons.inventory_2_rounded,
                              keyboardType: TextInputType.number,
                              validator: _numberRequired,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _DropdownField(
                        label: 'Status',
                        icon: Icons.verified_rounded,
                        value: _status,
                        items: const ['Tersedia', 'Terjual'],
                        onChanged: (value) => setState(() => _status = value!),
                      ),
                      const SizedBox(height: 14),
                      _DropdownField(
                        label: 'Priority',
                        icon: Icons.flag_rounded,
                        value: _priority,
                        items: const ['High', 'Medium', 'Low'],
                        onChanged: (value) => setState(() => _priority = value!),
                      ),
                      const SizedBox(height: 14),
                      _DatePickerField(
                        date: _dueDate,
                        onPick: _pickDate,
                        onClear: () => setState(() => _dueDate = null),
                      ),
                      const SizedBox(height: 14),
                      PremiumTextField(
                        controller: _imageUrlController,
                        label: 'Image URL opsional',
                        icon: Icons.image_rounded,
                        keyboardType: TextInputType.url,
                      ),
                      const SizedBox(height: 14),
                      PremiumTextField(
                        controller: _deskripsiController,
                        label: 'Deskripsi',
                        icon: Icons.notes_rounded,
                        maxLines: 4,
                        validator: _required,
                      ),
                      const SizedBox(height: 24),
                      AnimatedScale(
                        scale: _saving ? 0.98 : 1,
                        duration: const Duration(milliseconds: 180),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _saving ? null : _save,
                            icon: _saving
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                  )
                                : const Icon(Icons.save_rounded),
                            label: Text(_saving ? 'Menyimpan...' : 'Simpan Mobil'),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final result = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 5),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            dialogBackgroundColor: AppColors.surface,
            colorScheme: Theme.of(context).colorScheme.copyWith(primary: AppColors.primaryBlue),
          ),
          child: child!,
        );
      },
    );
    if (result != null) setState(() => _dueDate = result);
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);

    final car = Car(
      id: widget.car?.id,
      namaMobil: _namaController.text.trim(),
      merk: _merkController.text.trim(),
      harga: double.tryParse(_hargaController.text.trim()) ?? 0,
      deskripsi: _deskripsiController.text.trim(),
      tahun: int.tryParse(_tahunController.text.trim()) ?? DateTime.now().year,
      warna: _warnaController.text.trim(),
      stok: int.tryParse(_stokController.text.trim()) ?? 0,
      status: _status,
      priority: _priority,
      dueDate: _dueDate,
      imageUrl: _imageUrlController.text.trim(),
    );

    if (_isEdit) {
      await context.read<CarCubit>().updateCar(car);
    } else {
      await context.read<CarCubit>().addCar(car);
    }

    if (mounted) {
      setState(() => _saving = false);
      Navigator.pop(context);
    }
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) return 'Field wajib diisi';
    return null;
  }

  String? _numberRequired(String? value) {
    if (value == null || value.trim().isEmpty) return 'Field wajib diisi';
    if (num.tryParse(value.trim()) == null) return 'Harus berupa angka';
    return null;
  }

  String? _yearValidator(String? value) {
    final numberError = _numberRequired(value);
    if (numberError != null) return numberError;
    final year = int.parse(value!.trim());
    if (year < 1980 || year > DateTime.now().year + 1) return 'Tahun tidak valid';
    return null;
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.icon,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final IconData icon;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
    );
  }
}

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({required this.date, required this.onPick, required this.onClear});

  final DateTime? date;
  final VoidCallback onPick;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPick,
      borderRadius: BorderRadius.circular(18),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Due date promo/stok',
          prefixIcon: const Icon(Icons.event_available_rounded),
          suffixIcon: date == null
              ? const Icon(Icons.calendar_today_rounded)
              : IconButton(onPressed: onClear, icon: const Icon(Icons.close_rounded)),
        ),
        child: Text(
          date == null ? 'Pilih tanggal' : DateFormatter.format(date),
          style: TextStyle(color: date == null ? AppColors.textSecondary : AppColors.textPrimary),
        ),
      ),
    );
  }
}
