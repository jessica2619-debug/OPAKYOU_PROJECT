import streamlit as st

st.title("Data Aktivitas Proyek Opakyou")

activities = [
    ["A", "Identifikasi kebutuhan produk", "-"],
    ["B", "Riset pasar dan konsumen", "A"],
    ["C", "Penentuan empat varian rasa", "B"],
    ["D", "Seleksi pemasok bahan baku", "A"],
    ["E", "Pengembangan formulasi empat varian rasa", "C, D"],
    ["F", "Uji coba produksi empat varian", "E"],
    ["G", "Evaluasi rasa dan revisi resep", "F"],
    ["H", "Desain identitas merek Opakyou", "C"],
    ["I", "Desain kemasan dan label", "G, H"],
    ["J", "Pemeriksaan persyaratan label dan izin", "I"],
    ["K", "Pengadaan bahan baku dan kemasan", "D, G, I"],
    ["L", "Persiapan alat dan proses produksi", "G"],
    ["M", "Produksi batch percobaan", "J, K, L"],
    ["N", "Pengujian kualitas produk", "M"],
    ["O", "Persiapan pemasaran dan foto produk", "G, I"],
    ["P", "Evaluasi akhir, peluncuran, dan awal penjualan", "N, O"],
]

st.dataframe(
    [
        {"Kode": row[0], "Aktivitas": row[1], "Pendahulu": row[2]}
        for row in activities
    ],
    use_container_width=True,
    hide_index=True
)
