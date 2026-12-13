# Roadmap & Checklist — Monthly Envelope Expense Tracker

Pencatat arus kas bulanan berbasis konsep amplop: saldo otomatis reset ke Rp 0 setiap pergantian bulan, arsip bulan lalu terkunci (*read-only*), proteksi saldo minus, dan pemisahan sisa bulan sebagai dana hiburan.

---

## Sudah Selesai (Fondasi MVP)
- [x] Struktur proyek *feature-first* dan model `TransactionModel`
- [x] State management menggunakan `flutter_bloc` (`TransactionCubit` & `TransactionState`)
- [x] Halaman utama (`HomePage`) dengan `BalanceCard` dan daftar transaksi
- [x] Tambah transaksi (`AddTransactionPage`) dengan validasi form
- [x] Hapus transaksi menggunakan `Dismissible` + fitur *Undo* (`SnackBar`)
- [x] Pengaman saldo minus (validasi hapus pemasukan `canDelete` & batas pengeluaran)
- [x] Sistem siklus bulanan (filter `selectedMonth` & navigasi antar bulan)
- [x] Utility formatting Rupiah, tanggal, dan bulan (`AppFormatter`)

---

## Target Versi 1.0 (Siap Portofolio)

### 1. Integritas Aturan Bisnis (Prioritas Saat Ini)
- [x] Kunci bulan yang sudah lewat agar bersifat *read-only* (sembunyikan tombol `+` & matikan geser-hapus)
- [x] Atur batasan navigasi ke bulan depan agar tidak bisa menginput transaksi masa depan
- [ ] Hapus data dummy setelah penyimpanan lokal siap

### 2. Data Permanen & Pengelolaan Transaksi
- [ ] Implementasi penyimpanan lokal (*Local Persistence*) agar data tidak hilang saat aplikasi ditutup
- [ ] Fitur edit transaksi (hanya aktif di bulan berjalan)
- [ ] Tambahkan *Date Picker* di form transaksi (dibatasi pada bulan berjalan)

### 3. Halaman Ringkasan & Dana Hiburan
- [ ] Tambahkan navigasi bawah (`NavigationBar`) antara Transaksi dan Ringkasan
- [ ] Tampilkan ringkasan pemasukan, pengeluaran, dan rincian per kategori di bulan aktif
- [ ] Hitung & tampilkan akumulasi **Surplus Bulanan / Dana Hiburan** dari bulan-bulan yang sudah lewat

### 4. Polesan UI/UX
- [ ] Desain ulang tampilan pemilih bulan agar lebih modern dan nyaman (mengganti panah `<` `>` standar)
- [ ] Rapikan konsistensi warna, tipografi, ikon kategori, dan tampilan *empty state*
- [ ] Tambahkan indikator visual yang jelas saat pengguna sedang melihat bulan arsip (*read-only*)

### 5. Standar Portofolio & Rilis
- [ ] Buat *Unit Test* untuk `TransactionCubit` & `TransactionState` (filter bulanan, saldo, `canDelete`, aturan arsip)
- [ ] Tulis `README.md` yang profesional (konsep produk, arsitektur, *tech stack*, dan *screenshot*/GIF demo)
- [ ] Build APK rilis dan uji pemakaian langsung di perangkat fisik

---

## Catatan Ide & Perubahan (Backlog v2.0)
*(Tampung ide baru atau revisi tampilan di sini dulu agar tidak memecah fokus saat mengerjakan v1.0)*
- [ ] Mode gelap (*Dark Mode*)
- [ ] Grafik visualisasi pengeluaran bulanan
- [ ] Ekspor riwayat transaksi ke CSV / PDF
- [ ] Fitur opsional "Tarik sebagian dana hiburan ke bulan aktif"