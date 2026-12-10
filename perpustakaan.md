# Sistem Perpustakaan
### sintaks mermaid
```mermaid
erDiagram

buku {
    int         id_buku                 PK
    string      judul
    string      penulis
    string      id_kategori             FK
    int         baris_rak               FK
}

kategori {
    string      id_kategori             PK
    string      nama_kategori
}

rak_buku {
    int         id_rak_buku             PK
    int         stok_buku
}

petugas {
    int         id_petugas              PK
    string      nama_petugas
    int         id_buku                 FK
}

peminjaman {
    timestamp   tanggal_pinjam          PK
    timestamp   tanggal_pengembalian
    int         id_peminjam             
    int         id_petugas              FK
}

buku }o--|| rak_buku : "termasuk dalam"
buku }o--|| kategori : "termasuk dalam"
buku }o--|| petugas : "dipastikan oleh"
petugas ||--|| peminjaman : "mengonfirmasi"
```

### sintaks dbdiagram
```
Table buku {
  id_buku integer [primary key]
  judul string
  penulis string
  id_kategori string
  nomor_rak_buku integer
}

Table rak_buku {
  nomor_rak_buku integer [primary key]
  stok_buku integer
}

Table kategori {
  id_kategori string [primary key]
  nama_kategori string
}

Table petugas {
  id_petugas integer [primary key]
  nama_petugas string
  id_buku integer
}

Table peminjaman {
  tanggal_pinjam time [primary key]
  tanggal_pengembalian time
  id_peminjam integer
  id_petugas integer
}

Ref: "kategori"."id_kategori" <? "buku"."id_kategori"

Ref: "rak_buku"."nomor_rak_buku" <? "buku"."nomor_rak_buku"

Ref: "petugas"."id_buku" - "buku"."id_buku"

Ref: "petugas"."id_petugas" - "peminjaman"."id_petugas"
```