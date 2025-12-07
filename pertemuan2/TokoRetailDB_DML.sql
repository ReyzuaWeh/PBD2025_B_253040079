-- Database Client 8.4.4
-- Host: 127.0.0.1 Port: 1433 Database: dbo Schema: dbo
-- Dump is still an early version, please use the dumped SQL with caution

DROP TABLE IF EXISTS "KategoriProduk";
CREATE TABLE "KategoriProduk"(
    "KategoriID" int IDENTITY(1,1) NOT NULL,
    "NamaKategori" varchar(100) NOT NULL,
    PRIMARY KEY(KategoriID)
);
CREATE UNIQUE INDEX UQ__Kategori__D9B83F300A1D4CA5 ON "KategoriProduk"("NamaKategori");

DROP TABLE IF EXISTS "Pelanggan";
CREATE TABLE "Pelanggan"(
    "PelangganID" int IDENTITY(1,1) NOT NULL,
    "NamaDepan" varchar(50) NOT NULL,
    "NamaBelakang" varchar(50),
    "Email" varchar(100) NOT NULL,
    "NoTelepon" varchar(20),
    "TanggalDaftar" date,
    PRIMARY KEY(PelangganID)
);
CREATE UNIQUE INDEX UQ__Pelangga__A9D10534D88EF428 ON "Pelanggan"("Email");
ALTER TABLE "dbo"."Pelanggan" ADD CONSTRAINT DF_Pelanggan_"TanggalDaftar" DEFAULT '(getdate())' FOR "TanggalDaftar";

DROP TABLE IF EXISTS "PesananDetail";
CREATE TABLE "PesananDetail"(
    "PesananDetailID" int IDENTITY(1,1) NOT NULL,
    "PesananID" int NOT NULL,
    "ProdukID" int NOT NULL,
    "Jumlah" int NOT NULL,
    "HargaSatuan" decimal(10,2) NOT NULL,
    PRIMARY KEY(PesananDetailID),
    CONSTRAINT FK_Detail_Produk FOREIGN key("ProdukID") REFERENCES "Produk"("ProdukID"),
    CONSTRAINT FK_Detail_Header FOREIGN key("PesananID") REFERENCES "PesananHeader"("PesananID"),
    CONSTRAINT CHK_JumlahPositif CHECK ([Jumlah]>(0))
);

DROP TABLE IF EXISTS "PesananHeader";
CREATE TABLE "PesananHeader"(
    "PesananID" int IDENTITY(1,1) NOT NULL,
    "PelangganID" int NOT NULL,
    "TanggalPesanan" datetime2,
    "StatusPesanan" varchar(20) NOT NULL,
    PRIMARY KEY(PesananID),
    CONSTRAINT FK_Pesanan_Pelanggan FOREIGN key("PelangganID") REFERENCES "Pelanggan"("PelangganID"),
    CONSTRAINT CHK_StatusPesanan CHECK ([StatusPesanan]='Batal' OR [StatusPesanan]='Selesai' OR [StatusPesanan]='Proses' OR [StatusPesanan]='Baru')
);
ALTER TABLE "dbo"."PesananHeader" ADD CONSTRAINT DF_PesananHeader_"TanggalPesanan" DEFAULT '(getdate())' FOR "TanggalPesanan";

DROP TABLE IF EXISTS "Produk";
CREATE TABLE "Produk"(
    "ProdukID" int IDENTITY(1,1) NOT NULL,
    "SKU" varchar(20) NOT NULL,
    "NamaProduk" varchar(150) NOT NULL,
    "Harga" decimal(10,2) NOT NULL,
    "Stok" int NOT NULL,
    "KategoriID" int,
    PRIMARY KEY(ProdukID),
    CONSTRAINT FK_Produk_Kategori FOREIGN key("KategoriID") REFERENCES "KategoriProduk"("KategoriID"),
    CONSTRAINT CHK_HargaPositif CHECK ([Harga]>=(0)),
    CONSTRAINT CHK_StokPositif CHECK ([Stok]>=(0))
);
CREATE UNIQUE INDEX UQ__Produk__CA1ECF0DB23F3961 ON "Produk"("SKU");

INSERT INTO "KategoriProduk"("NamaKategori") VALUES(N'Buku'),(N'Elektronik'),(N'Pakaian');

INSERT INTO "Pelanggan"("NamaDepan","NamaBelakang","Email","NoTelepon","TanggalDaftar") VALUES(N'Ginanjar',N'Al Farizi',N'ginanjar@email.com',N'081234567890','2025-12-07'),(N'Rasyid',N'Hakim Rifatullah',N'rasyid.253040066@mail.unpas.ac.id',null,'2025-12-07');


INSERT INTO "Produk"("SKU","NamaProduk","Harga","Stok","KategoriID") VALUES(N'ELEC-001',N'HP IPHONE 20',5000000,1,7),(N'BUK-001',N'One Piece',90000,20,9);