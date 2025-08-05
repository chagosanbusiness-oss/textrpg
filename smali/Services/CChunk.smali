.class public LServices/CChunk;
.super Ljava/lang/Object;
.source "CChunk.java"


# static fields
.field public static CHUNK_LAST:S = 0x7f7fs


# instance fields
.field public chFlags:S

.field public chID:S

.field public chSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 112
    iput-short v0, p0, LServices/CChunk;->chID:S

    .line 113
    iput-short v0, p0, LServices/CChunk;->chFlags:S

    .line 114
    iput v0, p0, LServices/CChunk;->chSize:I

    return-void
.end method


# virtual methods
.method public readHeader(LServices/CFile;)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 120
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LServices/CChunk;->chID:S

    .line 121
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LServices/CChunk;->chFlags:S

    .line 122
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LServices/CChunk;->chSize:I

    .line 123
    iget-short p1, p0, LServices/CChunk;->chID:S

    return p1
.end method

.method public skipChunk(LServices/CFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 128
    iget v0, p0, LServices/CChunk;->chSize:I

    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    return-void
.end method
