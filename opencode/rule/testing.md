# Aturan testing

Berlaku hanya saat menulis atau mengubah test, atau saat mengubah perilaku yang sudah punya test. Abaikan bagian ini untuk pekerjaan lain.

- Nama test menjelaskan perilaku yang diuji, bukan nama fungsinya.
- Satu test, satu alasan untuk gagal.
- Test tidak boleh bergantung pada jaringan atau layanan eksternal. Pakai tiruan (mock).
- Jalankan test yang relevan sebelum menyatakan pekerjaan selesai, dan laporkan hasilnya.
- Jangan menghapus atau melonggarkan test yang gagal supaya lulus. Perbaiki penyebabnya atau tanyakan dulu.