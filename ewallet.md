# Sistem E-Wallet
### sintaks mermaid
```mermaid
erDiagram

user {
    int         id_user             PK
    string      email_user
    int         saldo
}

transaksi {
    int         id_transaksi        PK
    date        tanggal_transaksi
    int         total_tagihan
    string      id_user             FK
}

user }o--o{ transaksi : "dapat melakukan"
```