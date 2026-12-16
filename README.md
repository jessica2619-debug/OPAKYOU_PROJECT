# OPAKYOU PROJECT MANAGEMENT SYSTEM

Aplikasi manajemen proyek berbasis **Streamlit** untuk proyek pengembangan produk kerupuk OpakYou.

## Menjalankan di Windows PowerShell

1. Ekstrak ZIP ke folder yang mudah ditemukan, misalnya `C:\Users\Nama\Documents\OPAKYOU_PROJECT_REVISI`.
2. Buka PowerShell.
3. Masuk ke folder project (sesuaikan lokasi ekstrak):

```powershell
cd "$HOME\Documents\OPAKYOU_PROJECT_REVISI"
```

4. Buat virtual environment:

```powershell
py -m venv venv
```

5. Aktifkan virtual environment:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\venv\Scripts\Activate.ps1
```

6. Pasang library:

```powershell
python -m pip install --upgrade pip
pip install -r requirements.txt
```

7. Jalankan Streamlit:

```powershell
python -m streamlit run app.py
```

8. Buka alamat yang muncul di PowerShell, biasanya `http://localhost:8501`.

Untuk menghentikan aplikasi, kembali ke PowerShell lalu tekan `Ctrl + C`.

## Menu aplikasi

1. **Dashboard** — ringkasan proyek OpakYou, jumlah aktivitas, estimasi durasi, aktivitas kritis, dan grafik.
2. **Proyek** — informasi dasar proyek pengembangan produk kerupuk OpakYou.
3. **Data Aktivitas** — melihat, menambah, mengubah, dan menghapus aktivitas proyek.
4. **Diagram AON** — diagram jaringan aktivitas.
5. **CPM** — perhitungan waktu mulai/selesai dan jalur kritis.
6. **PERT** — estimasi durasi menggunakan tiga perkiraan waktu.
7. **Simulasi Skenario** — mengubah durasi aktivitas OpakYou secara sementara dan melihat dampaknya terhadap durasi proyek serta jalur kritis. Data asli tidak berubah.
8. **Gantt Chart** — jadwal aktivitas.
9. **Laporan** — ringkasan analisis proyek.

## Data yang digunakan

Seluruh data aktivitas, nama kegiatan, hubungan pendahulu, dan konteks proyek berasal dari proyek **OpakYou**. Tidak ada data kendaraan, penyewaan, atau data proyek dari aplikasi pembanding yang dimasukkan ke aplikasi ini.

## Catatan

Data aktivitas dan riwayat simulasi tersimpan pada session aplikasi Streamlit. Riwayat simulasi dapat diunduh sebagai CSV. Data sesi dapat kembali ke kondisi awal ketika sesi aplikasi dimulai ulang.
