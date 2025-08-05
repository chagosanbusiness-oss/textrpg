.class public LServices/UnicodeReader;
.super Ljava/io/Reader;
.source "UnicodeReader.java"


# static fields
.field private static final BOM_SIZE:I = 0x4


# instance fields
.field private final reader:Ljava/io/InputStreamReader;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "in",
            "defaultEncoding"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 43
    new-instance v2, Ljava/io/PushbackInputStream;

    invoke-direct {v2, p1, v0}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V

    const/4 p1, 0x0

    .line 44
    invoke-virtual {v2, v1, p1, v0}, Ljava/io/PushbackInputStream;->read([BII)I

    move-result v0

    .line 47
    aget-byte v3, v1, p1

    const/4 v4, 0x2

    const/4 v5, -0x1

    const/4 v6, 0x1

    const/16 v7, -0x11

    if-ne v3, v7, :cond_0

    aget-byte v3, v1, v6

    const/16 v7, -0x45

    if-ne v3, v7, :cond_0

    aget-byte v3, v1, v4

    const/16 v7, -0x41

    if-ne v3, v7, :cond_0

    add-int/lit8 p2, v0, -0x3

    const-string v3, "UTF-8"

    goto :goto_0

    .line 52
    :cond_0
    aget-byte v3, v1, p1

    const/4 v7, -0x2

    if-ne v3, v7, :cond_1

    aget-byte v3, v1, v6

    if-ne v3, v5, :cond_1

    add-int/lit8 p2, v0, -0x2

    const-string v3, "UTF-16BE"

    goto :goto_0

    .line 57
    :cond_1
    aget-byte v3, v1, p1

    if-ne v3, v5, :cond_2

    aget-byte v3, v1, v6

    if-ne v3, v7, :cond_2

    add-int/lit8 p2, v0, -0x2

    const-string v3, "UTF-16LE"

    goto :goto_0

    .line 62
    :cond_2
    aget-byte v3, v1, p1

    const/4 v8, 0x3

    if-nez v3, :cond_3

    aget-byte v3, v1, v6

    if-nez v3, :cond_3

    aget-byte v3, v1, v4

    if-ne v3, v7, :cond_3

    aget-byte v3, v1, v8

    if-ne v3, v5, :cond_3

    add-int/lit8 p2, v0, -0x4

    const-string v3, "UTF-32BE"

    goto :goto_0

    .line 67
    :cond_3
    aget-byte v3, v1, p1

    if-ne v3, v5, :cond_4

    aget-byte v3, v1, v6

    if-ne v3, v7, :cond_4

    aget-byte v3, v1, v4

    if-nez v3, :cond_4

    aget-byte v3, v1, v8

    if-nez v3, :cond_4

    add-int/lit8 p2, v0, -0x4

    const-string v3, "UTF-32LE"

    goto :goto_0

    :cond_4
    move-object v3, p2

    move p2, v0

    :goto_0
    if-lez p2, :cond_5

    sub-int/2addr v0, p2

    .line 81
    invoke-virtual {v2, v1, v0, p2}, Ljava/io/PushbackInputStream;->unread([BII)V

    goto :goto_1

    :cond_5
    if-ge p2, v5, :cond_6

    .line 85
    invoke-virtual {v2, v1, p1, p1}, Ljava/io/PushbackInputStream;->unread([BII)V

    :cond_6
    :goto_1
    if-nez v3, :cond_7

    .line 91
    new-instance p1, Ljava/io/InputStreamReader;

    invoke-direct {p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, LServices/UnicodeReader;->reader:Ljava/io/InputStreamReader;

    goto :goto_2

    .line 95
    :cond_7
    new-instance p1, Ljava/io/InputStreamReader;

    invoke-direct {p1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    iput-object p1, p0, LServices/UnicodeReader;->reader:Ljava/io/InputStreamReader;

    :goto_2
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget-object v0, p0, LServices/UnicodeReader;->reader:Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/io/InputStreamReader;->close()V

    return-void
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, LServices/UnicodeReader;->reader:Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/io/InputStreamReader;->getEncoding()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public read([CII)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "cbuf",
            "off",
            "len"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, LServices/UnicodeReader;->reader:Ljava/io/InputStreamReader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStreamReader;->read([CII)I

    move-result p1

    return p1
.end method
