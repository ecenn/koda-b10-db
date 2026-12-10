# Sistem Perpustakaan
### sintaks mermaid
```mermaid
erDiagram

user {
    int         id_user             PK
    string      nama_user
    string      email_user
    int         saldo               FK
}

pembayaran {
    int         total_tagihan       PK
    int         id_pengirim         FK
    int         id_penerima         FK
    int         saldo
}

pengaturan_profil {
    int         id_user             PK
    string      nama_user
    string      email_user
    string      nama_user_baru
    string      email_user_baru
}

pengirim {
    int         id_pengirim         PK
}
penerima {
    int         id_penerima         PK
}

user }o--o{ pembayaran : "melakukan"
user }o--o{ pengaturan_profil : "melakukan"
```