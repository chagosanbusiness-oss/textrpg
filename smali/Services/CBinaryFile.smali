.class public LServices/CBinaryFile;
.super Ljava/lang/Object;
.source "CBinaryFile.java"


# instance fields
.field public bUnicode:Z

.field public data:[B

.field public pointer:I


# direct methods
.method public constructor <init>([BZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "array",
            "unicode"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, LServices/CBinaryFile;->data:[B

    const/4 p1, 0x0

    .line 37
    iput p1, p0, LServices/CBinaryFile;->pointer:I

    .line 38
    iput-boolean p2, p0, LServices/CBinaryFile;->bUnicode:Z

    return-void
.end method


# virtual methods
.method public getFilePointer()I
    .locals 1

    .line 75
    iget v0, p0, LServices/CBinaryFile;->pointer:I

    return v0
.end method

.method public read([B)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    .line 48
    array-length v0, p1

    .line 50
    iget v1, p0, LServices/CBinaryFile;->pointer:I

    add-int/2addr v1, v0

    iget-object v2, p0, LServices/CBinaryFile;->data:[B

    array-length v2, v2

    const/4 v3, 0x0

    if-gt v1, v2, :cond_1

    :goto_0
    if-ge v3, v0, :cond_0

    .line 54
    iget-object v1, p0, LServices/CBinaryFile;->data:[B

    iget v2, p0, LServices/CBinaryFile;->pointer:I

    add-int/2addr v2, v3

    aget-byte v1, v1, v2

    aput-byte v1, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 56
    :cond_0
    iget p1, p0, LServices/CBinaryFile;->pointer:I

    add-int/2addr p1, v0

    iput p1, p0, LServices/CBinaryFile;->pointer:I

    return-void

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_2

    .line 61
    aput-byte v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public readByte()B
    .locals 4

    .line 88
    iget v0, p0, LServices/CBinaryFile;->pointer:I

    add-int/lit8 v1, v0, 0x1

    iget-object v2, p0, LServices/CBinaryFile;->data:[B

    array-length v3, v2

    if-gt v1, v3, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 90
    iput v1, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v0, v2, v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public readChar()C
    .locals 4

    .line 145
    iget v0, p0, LServices/CBinaryFile;->pointer:I

    add-int/lit8 v1, v0, 0x2

    iget-object v2, p0, LServices/CBinaryFile;->data:[B

    array-length v3, v2

    if-gt v1, v3, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 148
    iput v1, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v3, v1, 0x1

    .line 149
    iput v3, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v1, v0

    int-to-char v0, v1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public readChar([C)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    .line 157
    iget v0, p0, LServices/CBinaryFile;->pointer:I

    array-length v1, p1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget-object v1, p0, LServices/CBinaryFile;->data:[B

    array-length v1, v1

    if-gt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 161
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 163
    iget-object v1, p0, LServices/CBinaryFile;->data:[B

    iget v2, p0, LServices/CBinaryFile;->pointer:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v4, v3, 0x1

    .line 164
    iput v4, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v1, v1, v3

    and-int/lit16 v1, v1, 0xff

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v1, v2

    int-to-char v1, v1

    .line 165
    aput-char v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readColor()I
    .locals 5

    .line 132
    iget v0, p0, LServices/CBinaryFile;->pointer:I

    add-int/lit8 v1, v0, 0x4

    iget-object v2, p0, LServices/CBinaryFile;->data:[B

    array-length v3, v2

    if-gt v1, v3, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 134
    iput v1, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v3, v1, 0x1

    .line 135
    iput v3, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v4, v3, 0x1

    .line 136
    iput v4, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v4, v4, 0x1

    .line 137
    iput v4, p0, LServices/CBinaryFile;->pointer:I

    const/high16 v3, 0x10000

    mul-int v0, v0, v3

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v0, v1

    add-int/2addr v0, v2

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public readFloat()F
    .locals 6

    .line 121
    iget-object v0, p0, LServices/CBinaryFile;->data:[B

    iget v1, p0, LServices/CBinaryFile;->pointer:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v3, v2, 0x1

    .line 122
    iput v3, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v4, v3, 0x1

    .line 123
    iput v4, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v5, v4, 0x1

    .line 124
    iput v5, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v0, v0, v4

    and-int/lit16 v0, v0, 0xff

    const/high16 v4, 0x1000000

    mul-int v0, v0, v4

    const/high16 v4, 0x10000

    mul-int v3, v3, v4

    add-int/2addr v0, v3

    mul-int/lit16 v2, v2, 0x100

    add-int/2addr v0, v2

    add-int/2addr v0, v1

    int-to-double v0, v0

    const-wide/high16 v2, 0x40f0000000000000L    # 65536.0

    .line 126
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method

.method public readInt()I
    .locals 6

    .line 108
    iget v0, p0, LServices/CBinaryFile;->pointer:I

    add-int/lit8 v1, v0, 0x4

    iget-object v2, p0, LServices/CBinaryFile;->data:[B

    array-length v3, v2

    if-gt v1, v3, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 110
    iput v1, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v3, v1, 0x1

    .line 111
    iput v3, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v4, v3, 0x1

    .line 112
    iput v4, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v5, v4, 0x1

    .line 113
    iput v5, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v2, v2, v4

    and-int/lit16 v2, v2, 0xff

    const/high16 v4, 0x1000000

    mul-int v2, v2, v4

    const/high16 v4, 0x10000

    mul-int v3, v3, v4

    add-int/2addr v2, v3

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v2, v1

    add-int/2addr v2, v0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public readLogFont()LServices/CFontInfo;
    .locals 2

    .line 275
    new-instance v0, LServices/CFontInfo;

    invoke-direct {v0}, LServices/CFontInfo;-><init>()V

    .line 277
    invoke-virtual {p0}, LServices/CBinaryFile;->readInt()I

    move-result v1

    iput v1, v0, LServices/CFontInfo;->lfHeight:I

    .line 278
    iget v1, v0, LServices/CFontInfo;->lfHeight:I

    if-gez v1, :cond_0

    .line 280
    iget v1, v0, LServices/CFontInfo;->lfHeight:I

    neg-int v1, v1

    iput v1, v0, LServices/CFontInfo;->lfHeight:I

    :cond_0
    const/16 v1, 0xc

    .line 282
    invoke-virtual {p0, v1}, LServices/CBinaryFile;->skipBytes(I)V

    .line 283
    invoke-virtual {p0}, LServices/CBinaryFile;->readInt()I

    move-result v1

    iput v1, v0, LServices/CFontInfo;->lfWeight:I

    .line 284
    invoke-virtual {p0}, LServices/CBinaryFile;->readByte()B

    move-result v1

    iput-byte v1, v0, LServices/CFontInfo;->lfItalic:B

    .line 285
    invoke-virtual {p0}, LServices/CBinaryFile;->readByte()B

    move-result v1

    iput-byte v1, v0, LServices/CFontInfo;->lfUnderline:B

    .line 286
    invoke-virtual {p0}, LServices/CBinaryFile;->readByte()B

    move-result v1

    iput-byte v1, v0, LServices/CFontInfo;->lfStrikeOut:B

    const/4 v1, 0x5

    .line 287
    invoke-virtual {p0, v1}, LServices/CBinaryFile;->skipBytes(I)V

    const/16 v1, 0x20

    .line 288
    invoke-virtual {p0, v1}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    return-object v0
.end method

.method public readLogFont16()LServices/CFontInfo;
    .locals 3

    .line 295
    new-instance v0, LServices/CFontInfo;

    invoke-direct {v0}, LServices/CFontInfo;-><init>()V

    .line 297
    invoke-virtual {p0}, LServices/CBinaryFile;->readShort()S

    move-result v1

    iput v1, v0, LServices/CFontInfo;->lfHeight:I

    .line 298
    iget v1, v0, LServices/CFontInfo;->lfHeight:I

    if-gez v1, :cond_0

    .line 300
    iget v1, v0, LServices/CFontInfo;->lfHeight:I

    neg-int v1, v1

    iput v1, v0, LServices/CFontInfo;->lfHeight:I

    :cond_0
    const/4 v1, 0x6

    .line 302
    invoke-virtual {p0, v1}, LServices/CBinaryFile;->skipBytes(I)V

    .line 303
    invoke-virtual {p0}, LServices/CBinaryFile;->readShort()S

    move-result v1

    iput v1, v0, LServices/CFontInfo;->lfWeight:I

    .line 304
    invoke-virtual {p0}, LServices/CBinaryFile;->readByte()B

    move-result v1

    iput-byte v1, v0, LServices/CFontInfo;->lfItalic:B

    .line 305
    invoke-virtual {p0}, LServices/CBinaryFile;->readByte()B

    move-result v1

    iput-byte v1, v0, LServices/CFontInfo;->lfUnderline:B

    .line 306
    invoke-virtual {p0}, LServices/CBinaryFile;->readByte()B

    move-result v1

    iput-byte v1, v0, LServices/CFontInfo;->lfStrikeOut:B

    const/4 v1, 0x5

    .line 307
    invoke-virtual {p0, v1}, LServices/CBinaryFile;->skipBytes(I)V

    .line 308
    iget-boolean v1, p0, LServices/CBinaryFile;->bUnicode:Z

    const/4 v2, 0x0

    .line 309
    iput-boolean v2, p0, LServices/CBinaryFile;->bUnicode:Z

    const/16 v2, 0x20

    .line 310
    invoke-virtual {p0, v2}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    .line 311
    iput-boolean v1, p0, LServices/CBinaryFile;->bUnicode:Z

    return-object v0
.end method

.method public readShort()S
    .locals 4

    .line 97
    iget v0, p0, LServices/CBinaryFile;->pointer:I

    add-int/lit8 v1, v0, 0x2

    iget-object v2, p0, LServices/CBinaryFile;->data:[B

    array-length v3, v2

    if-gt v1, v3, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 99
    iput v1, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v3, v1, 0x1

    .line 100
    iput v3, p0, LServices/CBinaryFile;->pointer:I

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v1, v0

    int-to-short v0, v1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public readString()Ljava/lang/String;
    .locals 4

    .line 223
    invoke-virtual {p0}, LServices/CBinaryFile;->getFilePointer()I

    move-result v0

    .line 224
    iget-boolean v1, p0, LServices/CBinaryFile;->bUnicode:Z

    const-string v2, ""

    if-nez v1, :cond_2

    .line 229
    :cond_0
    invoke-virtual {p0}, LServices/CBinaryFile;->readByte()B

    move-result v1

    if-nez v1, :cond_0

    .line 231
    invoke-virtual {p0}, LServices/CBinaryFile;->getFilePointer()I

    move-result v1

    .line 232
    invoke-virtual {p0, v0}, LServices/CBinaryFile;->seek(I)V

    sub-int/2addr v1, v0

    const/4 v0, 0x1

    sub-int/2addr v1, v0

    if-lez v1, :cond_1

    .line 235
    new-array v1, v1, [B

    .line 236
    invoke-virtual {p0, v1}, LServices/CBinaryFile;->read([B)V

    .line 237
    invoke-virtual {p0, v0}, LServices/CBinaryFile;->skipBytes(I)V

    .line 241
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v3, "iso-8859-1"

    invoke-direct {v0, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    return-object v2

    .line 248
    :cond_1
    invoke-virtual {p0, v0}, LServices/CBinaryFile;->skipBytes(I)V

    return-object v2

    .line 256
    :cond_2
    invoke-virtual {p0}, LServices/CBinaryFile;->readChar()C

    move-result v1

    if-nez v1, :cond_2

    .line 258
    invoke-virtual {p0}, LServices/CBinaryFile;->getFilePointer()I

    move-result v1

    .line 259
    invoke-virtual {p0, v0}, LServices/CBinaryFile;->seek(I)V

    sub-int/2addr v1, v0

    const/4 v0, 0x2

    sub-int/2addr v1, v0

    if-lez v1, :cond_3

    .line 262
    div-int/2addr v1, v0

    .line 263
    new-array v1, v1, [C

    .line 264
    invoke-virtual {p0, v1}, LServices/CBinaryFile;->readChar([C)V

    .line 265
    invoke-virtual {p0, v0}, LServices/CBinaryFile;->skipBytes(I)V

    .line 266
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0

    .line 268
    :cond_3
    invoke-virtual {p0, v0}, LServices/CBinaryFile;->skipBytes(I)V

    return-object v2
.end method

.method public readString(I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 172
    iget-boolean v0, p0, LServices/CBinaryFile;->bUnicode:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    .line 174
    new-array v0, p1, [B

    .line 175
    invoke-virtual {p0, v0}, LServices/CBinaryFile;->read([B)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_1

    .line 179
    aget-byte v3, v0, v2

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 185
    :cond_1
    :goto_1
    new-array p1, v2, [B

    :goto_2
    if-ge v1, v2, :cond_2

    .line 188
    aget-byte v3, v0, v1

    aput-byte v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 192
    :cond_2
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "iso-8859-1"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string p1, ""

    return-object p1

    .line 201
    :cond_3
    new-array v0, p1, [C

    .line 202
    invoke-virtual {p0, v0}, LServices/CBinaryFile;->readChar([C)V

    const/4 v2, 0x0

    :goto_3
    if-ge v2, p1, :cond_5

    .line 206
    aget-char v3, v0, v2

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 212
    :cond_5
    :goto_4
    new-array p1, v2, [C

    :goto_5
    if-ge v1, v2, :cond_6

    .line 215
    aget-char v3, v0, v1

    aput-char v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 217
    :cond_6
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public seek(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    .line 80
    iget-object v0, p0, LServices/CBinaryFile;->data:[B

    array-length v0, v0

    if-gt p1, v0, :cond_0

    .line 82
    iput p1, p0, LServices/CBinaryFile;->pointer:I

    :cond_0
    return-void
.end method

.method public setUnicode(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "unicode"
        }
    .end annotation

    .line 43
    iput-boolean p1, p0, LServices/CBinaryFile;->bUnicode:Z

    return-void
.end method

.method public skipBytes(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "n"
        }
    .end annotation

    .line 67
    iget v0, p0, LServices/CBinaryFile;->pointer:I

    add-int v1, v0, p1

    iget-object v2, p0, LServices/CBinaryFile;->data:[B

    array-length v2, v2

    if-gt v1, v2, :cond_0

    add-int/2addr v0, p1

    .line 69
    iput v0, p0, LServices/CBinaryFile;->pointer:I

    :cond_0
    return-void
.end method

.method public skipString()V
    .locals 1

    .line 318
    iget-boolean v0, p0, LServices/CBinaryFile;->bUnicode:Z

    if-nez v0, :cond_1

    .line 323
    :cond_0
    invoke-virtual {p0}, LServices/CBinaryFile;->readByte()B

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 331
    :cond_1
    invoke-virtual {p0}, LServices/CBinaryFile;->readChar()C

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return-void
.end method
