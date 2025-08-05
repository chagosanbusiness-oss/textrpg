.class public LServices/CFile;
.super Ljava/lang/Object;
.source "CFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LServices/CFile$InputStream;
    }
.end annotation


# static fields
.field public static final charset:Ljava/lang/String; = "iso-8859-1"

.field public static final charsetU16:Ljava/lang/String; = "UTF-16LE"

.field public static final charsetU8:Ljava/lang/String; = "utf-8"


# instance fields
.field public ptr:J


# direct methods
.method public constructor <init>(IZ)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resourceID",
            "loadAll"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mmf-res-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 67
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v3}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0, p1}, LServices/CFile;->deleteOldMMF(I)V

    .line 73
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const-string v4, "res/raw/application.ccn"

    const-string v5, "application.ccn"

    if-nez v2, :cond_2

    .line 74
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v1, v1, LRuntime/MMFRuntime;->assetsAvailable:Z

    if-eqz v1, :cond_0

    .line 76
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1, v5, v0}, LRuntime/MMFRuntime;->inputAssetToFile(Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_0

    .line 78
    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v1, v1, LRuntime/MMFRuntime;->obbAvailable:Z

    if-nez v1, :cond_1

    .line 79
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 80
    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    .line 79
    invoke-virtual {v1, p1, v0}, LRuntime/MMFRuntime;->inputStreamToFile(Ljava/io/InputStream;Ljava/lang/String;)Z

    goto/16 :goto_0

    .line 82
    :cond_1
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 83
    invoke-virtual {v1, v4}, LRuntime/MMFRuntime;->getInputStreamFromOBB(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 82
    invoke-virtual {p1, v1, v0}, LRuntime/MMFRuntime;->inputStreamToFile(Ljava/io/InputStream;Ljava/lang/String;)Z

    goto :goto_0

    .line 90
    :cond_2
    :try_start_0
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    sget-object v6, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v6}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 91
    iget-wide v6, v2, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    cmp-long v10, v6, v8

    if-gtz v10, :cond_3

    iget-wide v6, v2, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 92
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    cmp-long v8, v6, v1

    if-lez v8, :cond_6

    .line 93
    :cond_3
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v1, v1, LRuntime/MMFRuntime;->assetsAvailable:Z

    if-eqz v1, :cond_4

    .line 94
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1, v5, v0}, LRuntime/MMFRuntime;->inputAssetToFile(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    .line 96
    :cond_4
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v1, v1, LRuntime/MMFRuntime;->obbAvailable:Z

    if-nez v1, :cond_5

    .line 97
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 98
    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    .line 97
    invoke-virtual {v1, p1, v0}, LRuntime/MMFRuntime;->inputStreamToFile(Ljava/io/InputStream;Ljava/lang/String;)Z

    const-string p1, "Updating magical apk"

    .line 99
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    .line 102
    :cond_5
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 103
    invoke-virtual {v1, v4}, LRuntime/MMFRuntime;->getInputStreamFromOBB(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 102
    invoke-virtual {p1, v1, v0}, LRuntime/MMFRuntime;->inputStreamToFile(Ljava/io/InputStream;Ljava/lang/String;)Z

    const-string p1, "Updating magical exp"

    .line 104
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error retrieving package info: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 114
    :cond_6
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, LServices/CServices;->getTotalMegaRAM()I

    move-result v1

    invoke-direct {p0, p1, v1}, LServices/CFile;->allocNative(Ljava/lang/String;I)V

    if-eqz p2, :cond_7

    .line 118
    invoke-virtual {p0}, LServices/CFile;->loadAll()V

    .line 120
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "About to delete file: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 121
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->deleteFile(Ljava/lang/String;)Z

    :cond_7
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "filename"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-static {}, LServices/CServices;->getTotalMegaRAM()I

    move-result v0

    invoke-direct {p0, p1, v0}, LServices/CFile;->allocNative(Ljava/lang/String;I)V

    return-void
.end method

.method private native allocNative(Ljava/lang/String;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "filename",
            "deviceRAM"
        }
    .end annotation
.end method

.method private native freeNative()V
.end method


# virtual methods
.method public native close()V
.end method

.method public deleteOldMMF(I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resourceID"
        }
    .end annotation

    .line 433
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 435
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 437
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 439
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 440
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 441
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "mmf-res"

    .line 442
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 443
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v3, v2}, LRuntime/MMFRuntime;->deleteFile(Ljava/lang/String;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public finalize()V
    .locals 5

    .line 54
    iget-wide v0, p0, LServices/CFile;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 55
    invoke-direct {p0}, LServices/CFile;->freeNative()V

    .line 56
    iput-wide v2, p0, LServices/CFile;->ptr:J

    :cond_0
    return-void
.end method

.method public native getFilePointer()I
.end method

.method public getInputStream(I)LServices/CFile$InputStream;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 232
    new-instance v0, LServices/CFile$InputStream;

    invoke-direct {v0, p0}, LServices/CFile$InputStream;-><init>(LServices/CFile;)V

    .line 236
    :try_start_0
    invoke-virtual {p0}, LServices/CFile;->getFilePointer()I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, v0, LServices/CFile$InputStream;->streamBegin:J

    .line 237
    iget-wide v1, v0, LServices/CFile$InputStream;->streamBegin:J

    int-to-long v3, p1

    add-long/2addr v1, v3

    iput-wide v1, v0, LServices/CFile$InputStream;->streamEnd:J

    .line 239
    iput-object p0, v0, LServices/CFile$InputStream;->file:LServices/CFile;

    const/4 p1, -0x1

    .line 240
    iput p1, v0, LServices/CFile$InputStream;->mark:I

    const p1, 0x7fffffff

    .line 241
    iput p1, v0, LServices/CFile$InputStream;->markExpires:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public native loadAll()V
.end method

.method public native mmap()V
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dest"
        }
    .end annotation

    .line 421
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, LServices/CFile;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BI)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dest",
            "length"
        }
    .end annotation

    const/4 v0, 0x0

    .line 426
    invoke-virtual {p0, p1, v0, p2}, LServices/CFile;->read([BII)I

    move-result p1

    return p1
.end method

.method public native read([BII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dest",
            "offset",
            "length"
        }
    .end annotation
.end method

.method public readAChar()C
    .locals 1

    .line 253
    invoke-virtual {p0}, LServices/CFile;->readAShort()S

    move-result v0

    int-to-char v0, v0

    return v0
.end method

.method public readAChar([C)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    const/4 v0, 0x0

    .line 260
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 262
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v1

    .line 263
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v2

    mul-int/lit16 v2, v2, 0x100

    add-int/2addr v2, v1

    int-to-char v1, v2

    .line 264
    aput-char v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readAColor()I
    .locals 4

    .line 281
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v0

    .line 282
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v1

    .line 283
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v2

    .line 284
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    const/high16 v3, 0x10000

    mul-int v0, v0, v3

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v0, v1

    add-int/2addr v0, v2

    return v0
.end method

.method public readADouble()D
    .locals 16

    .line 302
    invoke-virtual/range {p0 .. p0}, LServices/CFile;->readUnsignedByte()I

    move-result v0

    .line 303
    invoke-virtual/range {p0 .. p0}, LServices/CFile;->readUnsignedByte()I

    move-result v1

    .line 304
    invoke-virtual/range {p0 .. p0}, LServices/CFile;->readUnsignedByte()I

    move-result v2

    .line 305
    invoke-virtual/range {p0 .. p0}, LServices/CFile;->readUnsignedByte()I

    move-result v3

    .line 306
    invoke-virtual/range {p0 .. p0}, LServices/CFile;->readUnsignedByte()I

    move-result v4

    .line 307
    invoke-virtual/range {p0 .. p0}, LServices/CFile;->readUnsignedByte()I

    move-result v5

    .line 308
    invoke-virtual/range {p0 .. p0}, LServices/CFile;->readUnsignedByte()I

    move-result v6

    .line 309
    invoke-virtual/range {p0 .. p0}, LServices/CFile;->readUnsignedByte()I

    move-result v7

    int-to-long v8, v3

    const-wide/32 v10, 0x1000000

    mul-long v8, v8, v10

    int-to-long v2, v2

    const-wide/32 v12, 0x10000

    mul-long v2, v2, v12

    add-long/2addr v8, v2

    int-to-long v1, v1

    const-wide/16 v14, 0x100

    mul-long v1, v1, v14

    add-long/2addr v8, v1

    int-to-long v0, v0

    add-long/2addr v8, v0

    int-to-long v0, v7

    mul-long v0, v0, v10

    int-to-long v2, v6

    mul-long v2, v2, v12

    add-long/2addr v0, v2

    int-to-long v2, v5

    mul-long v2, v2, v14

    add-long/2addr v0, v2

    int-to-long v2, v4

    add-long/2addr v0, v2

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    or-long/2addr v0, v8

    long-to-double v0, v0

    const-wide/high16 v2, 0x40f0000000000000L    # 65536.0

    .line 313
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public readAFloat()F
    .locals 5

    .line 291
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v0

    .line 292
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v1

    .line 293
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v2

    .line 294
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v3

    const/high16 v4, 0x1000000

    mul-int v3, v3, v4

    const/high16 v4, 0x10000

    mul-int v2, v2, v4

    add-int/2addr v3, v2

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v3, v1

    add-int/2addr v3, v0

    int-to-float v0, v3

    const/high16 v1, 0x47800000    # 65536.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public readAInt()I
    .locals 5

    .line 271
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v0

    .line 272
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v1

    .line 273
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v2

    .line 274
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v3

    const/high16 v4, 0x1000000

    mul-int v3, v3, v4

    const/high16 v4, 0x10000

    mul-int v2, v2, v4

    add-int/2addr v3, v2

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v3, v1

    add-int/2addr v3, v0

    return v3
.end method

.method public native readAShort()S
.end method

.method public readAString()Ljava/lang/String;
    .locals 10

    const-string v0, ""

    .line 374
    :try_start_0
    invoke-virtual {p0}, LServices/CFile;->getFilePointer()I

    move-result v1

    .line 375
    invoke-virtual {p0}, LServices/CFile;->unicode()Z

    move-result v2

    const-wide/16 v3, 0x1

    if-nez v2, :cond_2

    .line 380
    :cond_0
    invoke-virtual {p0}, LServices/CFile;->readUnsignedByte()I

    move-result v2

    if-nez v2, :cond_0

    .line 382
    invoke-virtual {p0}, LServices/CFile;->getFilePointer()I

    move-result v2

    int-to-long v5, v2

    .line 383
    invoke-virtual {p0, v1}, LServices/CFile;->seek(I)V

    add-int/lit8 v2, v1, 0x1

    int-to-long v7, v2

    cmp-long v2, v5, v7

    if-lez v2, :cond_1

    int-to-long v1, v1

    sub-long/2addr v5, v1

    sub-long/2addr v5, v3

    long-to-int v1, v5

    .line 386
    new-array v1, v1, [B

    .line 387
    invoke-virtual {p0, v1}, LServices/CFile;->read([B)I

    .line 389
    new-instance v2, Ljava/lang/String;

    const-string v3, "iso-8859-1"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v2, v0

    :goto_0
    const/4 v1, 0x1

    .line 391
    invoke-virtual {p0, v1}, LServices/CFile;->skipBytes(I)I

    goto :goto_2

    .line 398
    :cond_2
    invoke-virtual {p0}, LServices/CFile;->readAChar()C

    move-result v2

    if-nez v2, :cond_2

    .line 400
    invoke-virtual {p0}, LServices/CFile;->getFilePointer()I

    move-result v2

    int-to-long v5, v2

    .line 401
    invoke-virtual {p0, v1}, LServices/CFile;->seek(I)V

    add-int/lit8 v2, v1, 0x2

    int-to-long v7, v2

    const/4 v2, 0x2

    cmp-long v9, v5, v7

    if-lez v9, :cond_3

    int-to-long v7, v1

    sub-long/2addr v5, v7

    sub-long/2addr v5, v3

    long-to-int v1, v5

    .line 404
    div-int/2addr v1, v2

    .line 405
    new-array v1, v1, [C

    .line 406
    invoke-virtual {p0, v1}, LServices/CFile;->readAChar([C)V

    .line 407
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    goto :goto_1

    :cond_3
    move-object v3, v0

    .line 409
    :goto_1
    invoke-virtual {p0, v2}, LServices/CFile;->skipBytes(I)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, v3

    :goto_2
    return-object v2

    :catchall_0
    return-object v0
.end method

.method public readAString(I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 321
    :try_start_0
    invoke-virtual {p0}, LServices/CFile;->unicode()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    .line 323
    new-array v0, p1, [B

    .line 324
    invoke-virtual {p0, v0}, LServices/CFile;->read([B)I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_1

    .line 328
    aget-byte v3, v0, v2

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 334
    :cond_1
    :goto_1
    new-array p1, v2, [B

    :goto_2
    if-ge v1, v2, :cond_2

    .line 337
    aget-byte v3, v0, v1

    aput-byte v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 340
    :cond_2
    new-instance v0, Ljava/lang/String;

    const-string v1, "iso-8859-1"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v0

    .line 344
    :cond_3
    new-array v0, p1, [C

    .line 345
    invoke-virtual {p0, v0}, LServices/CFile;->readAChar([C)V

    const/4 v2, 0x0

    :goto_3
    if-ge v2, p1, :cond_5

    .line 349
    aget-char v3, v0, v2

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 355
    :cond_5
    :goto_4
    new-array p1, v2, [C

    :goto_5
    if-ge v1, v2, :cond_6

    .line 358
    aget-char v3, v0, v1

    aput-char v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 360
    :cond_6
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([C)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string p1, ""

    return-object p1
.end method

.method public native readByte()B
.end method

.method public native readUnsignedByte()I
.end method

.method public native rooted()Z
.end method

.method public native seek(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation
.end method

.method public seek(J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    long-to-int p2, p1

    .line 133
    invoke-virtual {p0, p2}, LServices/CFile;->seek(I)V

    return-void
.end method

.method public native setUnicode(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "unicode"
        }
    .end annotation
.end method

.method public native skipBytes(I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "n"
        }
    .end annotation
.end method

.method public native unicode()Z
.end method
