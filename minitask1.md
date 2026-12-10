# MERMAID
```mermaid

erDiagram
buku{
    string id           pk
    string judul
    string id_kategori  fk
}

kategori {
    string id           pk
    string nama_kategori
    string id_rak_buku
}

rak_buku {
    string id           pk
    string lokasi_rak
}

petugas {
    string id           pk
    string nama_petugas 
}

peminjam {
    string id           pk
    string nama 
}

peminjaman {
    string id           pk
    string id_petugas   fk
    string id_buku      fk
    string id_peminjam  fk
}

buku        }o--|| kategori : " one kategori to many buku "
kategori    }|--|| rak_buku : " one rak_buku to many kategori "

peminjaman  }|--|| peminjam : " one peminjam to many peminjaman "
peminjaman  }|--|| petugas  : " one petugas to many peminjaman "
peminjaman  ||--|| buku     : " one buku to one peminjaman "

```

# DBDiagram
![alt text](image.png)
```
Table buku {
  id string [pk]
  judul string
  id_kategori string [not null]
}

Table kategori {
  id string [pk]
  nama_kategori string
  string id_rak_buku [not null]
}

Table rak_buku {
  id string [pk]
  string lokasi_rak
}

Table petugas {
  id string [pk]
  nama_petugas string
}

Table peminjam {
  id string [pk]
  nama string
}

Table peminjaman {
  id string [pk]
  id_petugas string [not null]
  id_buku string [not null, unique]
  id_peminjam string [not null]
}



Ref: "peminjaman"."id_buku" - "buku"."id"

Ref: "peminjaman"."id_peminjam" > "peminjam"."id"

Ref: "buku"."id_kategori" ?> "kategori"."id"

Ref: "kategori"."string" > "rak_buku"."id"

Ref: "peminjaman"."id_petugas" > "petugas"."id"
```