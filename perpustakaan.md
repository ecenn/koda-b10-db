# Sistem Perpustakaan
### sintaks mermaid
```mermaid
erDiagram

buku {
    int         id_buku                 PK
    string      judul
    string      penulis
    string      id_kategori             FK
    int         id_rak_buku             FK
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
}

peminjaman {
    time        tanggal_pinjam          PK
    time        tanggal_pengembalian
    int         id_peminjam             
    int         id_buku                 FK
    int         id_petugas              FK
}

buku }o--|| rak_buku : "diletakan di"
buku }o--|| kategori : "termasuk dalam"
buku }o--o{ peminjaman : "bisa untuk"
petugas }|--o{ peminjaman : "mengonfirmasi"
```

### sintaks dbdiagram
![perpustakaan](perpustakaan.png)
```
Table buku {
  id_buku integer [primary key]
  judul string
  penulis string
  id_kategori string
  id_rak_buku integer
}

Table rak_buku {
  id_rak_buku integer [primary key]
  stok_buku integer
}

Table kategori {
  id_kategori string [primary key]
  nama_kategori string
}

Table petugas {
  id_petugas integer [primary key]
  nama_petugas string
}

Table peminjaman {
  tanggal_pinjam time [primary key]
  tanggal_pengembalian time
  id_peminjam integer
  id_buku integer
  id_petugas integer
}

Ref: "kategori"."id_kategori" <? "buku"."id_kategori"

Ref: "rak_buku"."id_rak_buku" <? "buku"."id_rak_buku"

Ref: "peminjaman"."id_buku" <? "buku"."id_buku"

Ref: "peminjaman"."id_petugas" ?<> "petugas"."id_petugas"
```