-- Database Client 8.4.4
-- Host: 127.0.0.1 Port: 1433 Database: dbo Schema: dbo
-- Dump is still an early version, please use the dumped SQL with caution

DROP TABLE IF EXISTS "KategoriProduk";
CREATE TABLE "KategoriProduk"(
    "KategoriID" int NOT NULL,
    "NamaKategori" varchar(50) NOT NULL,
    PRIMARY KEY(KategoriID)
);

DROP TABLE IF EXISTS "Pelanggan";
CREATE TABLE "Pelanggan"(
    "PelangganID" int IDENTITY(1,1) NOT NULL,
    "NamaDepan" varchar(50) NOT NULL,
    "NamaBelakang" varchar(50),
    "Email" varchar(100) NOT NULL,
    "TanggalDaftar" date,
    "NoTelepon" varchar(20),
    PRIMARY KEY(PelangganID)
);
CREATE UNIQUE INDEX UQ__Pelangga__A9D10534032B78BC ON "Pelanggan"("Email");
ALTER TABLE "dbo"."Pelanggan" ADD CONSTRAINT DF_Pelanggan_"TanggalDaftar" DEFAULT '(getdate())' FOR "TanggalDaftar";

DROP TABLE IF EXISTS "PesananDetail";
CREATE TABLE "PesananDetail"(
    "PesananDetailID" int IDENTITY(1,1) NOT NULL,
    "PesananID" int NOT NULL,
    "ProdukID" int NOT NULL,
    "Jumlah" int NOT NULL,
    PRIMARY KEY(PesananDetailID),
    CONSTRAINT FK_Detail_Produk FOREIGN key("ProdukID") REFERENCES "Produk"("ProdukID"),
    CONSTRAINT FK_Detail_Header FOREIGN key("PesananID") REFERENCES "PesananHeader"("PesananID")
);

DROP TABLE IF EXISTS "PesananHeader";
CREATE TABLE "PesananHeader"(
    "PesananID" int IDENTITY(1,1) NOT NULL,
    "TanggalPesanan" datetime2 NOT NULL,
    "PelangganID" int NOT NULL,
    "StatusPesanan" varchar(10) NOT NULL,
    PRIMARY KEY(PesananID),
    CONSTRAINT FK_Pesanan_Pelanggan FOREIGN key("PelangganID") REFERENCES "Pelanggan"("PelangganID"),
    CONSTRAINT CHK_StatusPesanan CHECK ([StatusPesanan]='Selesai' OR [StatusPesanan]='Proses' OR [StatusPesanan]='Baru')
);

DROP TABLE IF EXISTS "Produk";
CREATE TABLE "Produk"(
    "ProdukID" int NOT NULL,
    "SKU" varchar(15),
    "NamaProduk" varchar(100),
    "Harga" decimal(10,2) NOT NULL,
    "Stok" int,
    "KategoriID" int,
    PRIMARY KEY(ProdukID),
    CONSTRAINT Kategori_FK FOREIGN key("KategoriID") REFERENCES "KategoriProduk"("KategoriID")
);



