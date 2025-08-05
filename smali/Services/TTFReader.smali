.class LServices/TTFReader;
.super Ljava/lang/Object;
.source "FontUtils.java"


# instance fields
.field private m_file:Ljava/io/RandomAccessFile;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 340
    iput-object v0, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    return-void
.end method

.method private getWord([BI)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "array",
            "offset"
        }
    .end annotation

    .line 375
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p2, p2, 0x1

    .line 376
    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p2, v0, 0x8

    or-int/2addr p1, p2

    return p1
.end method

.method private read([B)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "array"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    iget-object v0, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v0

    array-length p1, p1

    if-ne v0, p1, :cond_0

    return-void

    .line 369
    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method private readByte()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 345
    iget-object v0, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method private readDword()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 358
    invoke-direct {p0}, LServices/TTFReader;->readByte()I

    move-result v0

    .line 359
    invoke-direct {p0}, LServices/TTFReader;->readByte()I

    move-result v1

    .line 360
    invoke-direct {p0}, LServices/TTFReader;->readByte()I

    move-result v2

    .line 361
    invoke-direct {p0}, LServices/TTFReader;->readByte()I

    move-result v3

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    or-int/2addr v0, v1

    or-int/2addr v0, v3

    return v0
.end method

.method private readWord()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    invoke-direct {p0}, LServices/TTFReader;->readByte()I

    move-result v0

    .line 351
    invoke-direct {p0}, LServices/TTFReader;->readByte()I

    move-result v1

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 382
    iget-object v0, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-void
.end method

.method public getTTFname(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fontFilename"
        }
    .end annotation

    const/4 v0, 0x0

    .line 251
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    .line 254
    invoke-direct {p0}, LServices/TTFReader;->readDword()I

    move-result p1

    const v1, 0x74727565

    if-eq p1, v1, :cond_0

    const/high16 v1, 0x10000

    if-eq p1, v1, :cond_0

    const v1, 0x4f54544f    # 3.56229504E9f

    if-eq p1, v1, :cond_0

    .line 258
    iget-object p1, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V

    return-object v0

    .line 262
    :cond_0
    invoke-direct {p0}, LServices/TTFReader;->readWord()I

    move-result p1

    .line 265
    invoke-direct {p0}, LServices/TTFReader;->readWord()I

    .line 266
    invoke-direct {p0}, LServices/TTFReader;->readWord()I

    .line 267
    invoke-direct {p0}, LServices/TTFReader;->readWord()I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_3

    .line 273
    invoke-direct {p0}, LServices/TTFReader;->readDword()I

    move-result v3

    .line 274
    invoke-direct {p0}, LServices/TTFReader;->readDword()I

    .line 275
    invoke-direct {p0}, LServices/TTFReader;->readDword()I

    move-result v4

    .line 276
    invoke-direct {p0}, LServices/TTFReader;->readDword()I

    move-result v5

    const v6, 0x6e616d65

    if-ne v3, v6, :cond_2

    .line 283
    new-array v3, v5, [B

    .line 285
    iget-object v6, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    int-to-long v7, v4

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 286
    invoke-direct {p0, v3}, LServices/TTFReader;->read([B)V

    const/4 v4, 0x2

    .line 291
    invoke-direct {p0, v3, v4}, LServices/TTFReader;->getWord([BI)I

    move-result v4

    const/4 v6, 0x4

    .line 292
    invoke-direct {p0, v3, v6}, LServices/TTFReader;->getWord([BI)I

    move-result v7

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v4, :cond_2

    mul-int/lit8 v9, v8, 0xc

    add-int/lit8 v9, v9, 0x6

    .line 300
    invoke-direct {p0, v3, v9}, LServices/TTFReader;->getWord([BI)I

    move-result v10

    add-int/lit8 v11, v9, 0x6

    .line 301
    invoke-direct {p0, v3, v11}, LServices/TTFReader;->getWord([BI)I

    move-result v11

    if-ne v11, v6, :cond_1

    const/4 v11, 0x1

    if-ne v10, v11, :cond_1

    add-int/lit8 v10, v9, 0x8

    .line 308
    invoke-direct {p0, v3, v10}, LServices/TTFReader;->getWord([BI)I

    move-result v10

    add-int/lit8 v9, v9, 0xa

    .line 309
    invoke-direct {p0, v3, v9}, LServices/TTFReader;->getWord([BI)I

    move-result v9

    add-int/2addr v9, v7

    if-ltz v9, :cond_1

    add-int v11, v9, v10

    if-ge v11, v5, :cond_1

    .line 317
    iget-object p1, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V

    .line 318
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v3, v9, v10}, Ljava/lang/String;-><init>([BII)V

    return-object p1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 324
    :cond_3
    iget-object p1, p0, LServices/TTFReader;->m_file:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method
