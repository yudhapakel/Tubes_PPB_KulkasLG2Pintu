
import 'dart:async';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const TrilokaApp());

class Brand {
  static const Color navy = Color(0xFF173B4D);   
  static const Color sky  = Color(0xFF4DA1C0);   
  static const Color mint = Color(0xFF79B887);   
  static const Color white = Color(0xFFFFFFFF);  
  static const Color softGrey = Color(0xFFF5F6F7); 
  static const Color textDark = Color(0xFF333333); 
}

ThemeData trilokaTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: Brand.navy),
    scaffoldBackgroundColor: Brand.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Brand.white,
      foregroundColor: Brand.textDark,
      elevation: 0,
    ),
  );

  // Body: Open Sans, Headings: Poppins
  final openSans = GoogleFonts.openSansTextTheme(base.textTheme).apply(
    bodyColor: Brand.textDark,
    displayColor: Brand.textDark,
  );

  return base.copyWith(
    textTheme: openSans.copyWith(
      headlineLarge: GoogleFonts.poppins(fontWeight: FontWeight.w700, color: Brand.textDark),
      headlineMedium: GoogleFonts.poppins(fontWeight: FontWeight.w700, color: Brand.textDark),
      titleLarge: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Brand.textDark),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Brand.sky,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}

class TrilokaApp extends StatelessWidget {
  const TrilokaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CV.TRILOKA SEJAHTERA',
      theme: trilokaTheme(),
      home: const FormPage(),
      routes: {
        UploadPage.route: (_) => const UploadPage(),
        SuccessPage.route: (_) => const SuccessPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

class Shell extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  const Shell({super.key, this.appBar, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar as AppBar?,
      body: SafeArea(child: body),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.payment_outlined), label: 'Payment'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_outlined), label: 'Notif'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class FormPage extends StatefulWidget {
  const FormPage({super.key});
  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _alamat = TextEditingController();
  final _telepon = TextEditingController();
  final _street = TextEditingController();
  final _kodepos = TextEditingController();
  String? _kota;
  String? _provinsi;

  @override
  void dispose() {
    _nama.dispose(); _alamat.dispose(); _telepon.dispose(); _street.dispose(); _kodepos.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Shell(
      appBar: AppBar(title: Text('Isi formulir ini', style: Theme.of(context).textTheme.headlineMedium)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          children: [
            _LinedField(label: 'Nama Lengkap', controller: _nama, validator: _req),
            _LinedField(label: 'Alamat', controller: _alamat, validator: _req),
            _LinedField(label: 'Nomor Telepon', controller: _telepon, keyboardType: TextInputType.phone, validator: _req),
            _LinedField(label: 'Street Address', controller: _street),
            Row(
              children: [
                Expanded(
                  child: _DropdownField<String>(
                    label: 'Kota',
                    value: _kota,
                    items: const ['Bandung', 'Jakarta', 'Surabaya'],
                    onChanged: (v) => setState(() => _kota = v),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _LinedField(
                    label: 'kode pos',
                    controller: _kodepos,
                    keyboardType: TextInputType.number,
                    validator: (v) => v != null && v.length == 5 ? null : '5 digit',
                  ),
                ),
              ],
            ),
            _DropdownField<String>(
              label: 'Provinsi',
              value: _provinsi,
              items: const ['Jawa Barat', 'DKI Jakarta', 'Jawa Tengah'],
              onChanged: (v) => setState(() => _provinsi = v),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () { if (_formKey.currentState!.validate()) Navigator.pushNamed(context, UploadPage.route); },
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }

  String? _req(String? v) => (v == null || v.isEmpty) ? 'Wajib diisi' : null;
}

class _LinedField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  const _LinedField({required this.label, required this.controller, this.keyboardType, this.validator});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            validator: validator,
            decoration: const InputDecoration(isDense: true, border: UnderlineInputBorder()),
          ),
        ],
      ),
    );
  }
}

class _DropdownField<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<T> items;
  final void Function(T?)? onChanged;
  const _DropdownField({required this.label, required this.value, required this.items, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          DropdownButtonFormField<T>(
            isDense: true,
            value: value,
            items: items.map((e) => DropdownMenuItem(value: e, child: Text('$e'))).toList(),
            onChanged: onChanged,
            decoration: const InputDecoration(border: UnderlineInputBorder()),
          ),
        ],
      ),
    );
  }
}

class UploadPage extends StatefulWidget {
  static const route = '/upload';
  const UploadPage({super.key});
  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  PlatformFile? picked;
  double progress = 0;
  bool uploading = false;
  Timer? _timer;

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false, withData: true,
      type: FileType.custom, allowedExtensions: ['pdf','jpg','jpeg','png','zip'],
    );
    if (result != null && result.files.isNotEmpty) setState(() => picked = result.files.first);
  }

  void simulateUpload() {
    if (picked == null) return;
    uploading = true; progress = 0; setState(() {});
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 220), (t) {
      progress += 0.12 + (0.2 * (t.tick % 2));
      if (progress >= 1) { progress = 1; uploading = false; t.cancel();
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) Navigator.pushNamed(context, SuccessPage.route);
        });
      }
      setState(() {});
    });
  }

  @override
  void dispose() { _timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Shell(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: Text('Upload', style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          const Text('Unggah Dokumen Anda', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(height: 8),
          _DropZone(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.folder_open, size: 42, color: Colors.black45),
              const SizedBox(height: 8),
              const Text('Drag your file(s) to start uploading', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              OutlinedButton(onPressed: pickFile, child: const Text('Browse files')),
            ]),
          ),
          const SizedBox(height: 12),
          if (picked != null) _PickedTile(file: picked!, onRemove: () => setState(() => picked = null)),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: (picked != null && !uploading) ? simulateUpload : null,
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(46), backgroundColor: Brand.sky),
            child: Text(uploading ? 'Uploading...' : 'Save'),
          ),
          if (uploading) ...[
            const SizedBox(height: 10),
            LinearProgressIndicator(value: progress, color: Brand.sky, backgroundColor: Brand.softGrey),
            const SizedBox(height: 6),
            Text('${(progress * 100).toStringAsFixed(0)}% · ${(3 - (progress * 3)).clamp(0, 3).toStringAsFixed(0)}s remaining',
              style: const TextStyle(color: Colors.black54)),
          ],
        ],
      ),
    );
  }
}

class _DropZone extends StatelessWidget {
  final Widget child;
  const _DropZone({required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26, width: 1),
        color: Brand.softGrey,
      ),
      child: Center(child: child),
    );
  }
}

class _PickedTile extends StatelessWidget {
  final PlatformFile file;
  final VoidCallback onRemove;
  const _PickedTile({required this.file, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final size = file.size / (1024 * 1024);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          const Icon(Icons.insert_drive_file_outlined, size: 28, color: Brand.navy),
          const SizedBox(width: 10),
          Expanded(child: Text(file.name, maxLines: 1, overflow: TextOverflow.ellipsis)),
          Text('${size.toStringAsFixed(2)} MB', style: const TextStyle(color: Colors.black54)),
          IconButton(onPressed: onRemove, icon: const Icon(Icons.close_rounded)),
        ],
      ),
    );
  }
}

class SuccessPage extends StatelessWidget {
  static const route = '/success';
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Brand.softGrey,
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.84,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 28),
          decoration: BoxDecoration(
            color: Brand.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [BoxShadow(blurRadius: 24, color: Color(0x11000000), offset: Offset(0, 8))],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              SizedBox(height: 8),
              Icon(Icons.check_circle, color: Brand.sky, size: 96),
              SizedBox(height: 10),
              Text('Dokumen anda berhasil di unggah', textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: FilledButton(
          onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(46), backgroundColor: Brand.sky),
          child: const Text('Next'),
        ),
      ),
    );
  }
}
