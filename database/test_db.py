import streamlit as st
from database.db import test_connection

st.title("Pemeriksaan Database Opakyou")

if st.button("Tes Koneksi Database"):
    success, message = test_connection()

    if success:
        st.success(message)
    else:
        st.error("Koneksi database gagal.")
        st.code(message)
