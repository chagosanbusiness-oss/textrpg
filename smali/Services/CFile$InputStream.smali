.class public LServices/CFile$InputStream;
.super Ljava/io/InputStream;
.source "CFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/CFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "InputStream"
.end annotation


# instance fields
.field protected file:LServices/CFile;

.field protected mark:I

.field protected markExpires:I

.field protected streamBegin:J

.field protected streamEnd:J

.field final synthetic this$0:LServices/CFile;


# direct methods
.method public constructor <init>(LServices/CFile;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 143
    iput-object p1, p0, LServices/CFile$InputStream;->this$0:LServices/CFile;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public available()I
    .locals 4

    .line 158
    :try_start_0
    iget-wide v0, p0, LServices/CFile$InputStream;->streamEnd:J

    iget-object v2, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->getFilePointer()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v2, v2

    sub-long/2addr v0, v2

    long-to-int v1, v0

    return v1

    :catch_0
    const/4 v0, -0x1

    return v0
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public mark(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "readlimit"
        }
    .end annotation

    .line 180
    iget-object v0, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    iput v0, p0, LServices/CFile$InputStream;->mark:I

    add-int/2addr v0, p1

    .line 181
    iput v0, p0, LServices/CFile$InputStream;->markExpires:I

    return-void
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    iget-object v0, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    iget-wide v2, p0, LServices/CFile$InputStream;->streamEnd:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    const/4 v0, -0x1

    return v0

    .line 205
    :cond_0
    iget-object v0, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readUnsignedByte()I

    move-result v0

    return v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, LServices/CFile$InputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "b",
            "offset",
            "length"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    iget-object v0, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    int-to-long v2, p3

    add-long/2addr v2, v0

    .line 219
    iget-wide v4, p0, LServices/CFile$InputStream;->streamEnd:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    sub-long/2addr v4, v0

    long-to-int p3, v4

    :cond_0
    if-gtz p3, :cond_1

    const/4 p1, -0x1

    return p1

    .line 225
    :cond_1
    iget-object v0, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    invoke-virtual {v0, p1, p2, p3}, LServices/CFile;->read([BII)I

    move-result p1

    return p1
.end method

.method public reset()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    iget v0, p0, LServices/CFile$InputStream;->mark:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    iget v1, p0, LServices/CFile$InputStream;->markExpires:I

    if-gt v0, v1, :cond_0

    .line 190
    iget-object v0, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    iget v1, p0, LServices/CFile$InputStream;->mark:I

    invoke-virtual {v0, v1}, LServices/CFile;->seek(I)V

    return-void

    .line 188
    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "n"
        }
    .end annotation

    .line 196
    iget-object v0, p0, LServices/CFile$InputStream;->file:LServices/CFile;

    long-to-int p2, p1

    invoke-virtual {v0, p2}, LServices/CFile;->skipBytes(I)I

    move-result p1

    int-to-long p1, p1

    return-wide p1
.end method
