.class public LOI/COIList;
.super Ljava/lang/Object;
.source "COIList.java"


# instance fields
.field currentOI:I

.field public oiHandleToIndex:[S

.field public oiLoaded:[B

.field public oiMaxHandle:S

.field public oiMaxIndex:S

.field public oiToLoad:[B

.field public ois:[LOI/COI;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enumElements(LBanks/IEnum;LBanks/IEnum;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "enumImages",
            "enumFonts"
        }
    .end annotation

    const/4 v0, 0x0

    .line 200
    :goto_0
    iget-short v1, p0, LOI/COIList;->oiMaxHandle:S

    if-ge v0, v1, :cond_1

    .line 202
    iget-object v1, p0, LOI/COIList;->oiLoaded:[B

    aget-byte v1, v1, v0

    if-eqz v1, :cond_0

    .line 204
    iget-object v1, p0, LOI/COIList;->ois:[LOI/COI;

    iget-object v2, p0, LOI/COIList;->oiHandleToIndex:[S

    aget-short v2, v2, v0

    aget-object v1, v1, v2

    invoke-virtual {v1, p1, p2}, LOI/COI;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getFirstOI()LOI/COI;
    .locals 2

    const/4 v0, 0x0

    .line 133
    :goto_0
    iget-short v1, p0, LOI/COIList;->oiMaxIndex:S

    if-ge v0, v1, :cond_1

    .line 135
    iget-object v1, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v1, v1, v0

    iget-short v1, v1, LOI/COI;->oiFlags:S

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_0

    .line 137
    iput v0, p0, LOI/COIList;->currentOI:I

    .line 138
    iget-object v1, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v0, v1, v0

    return-object v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNextOI()LOI/COI;
    .locals 2

    .line 145
    iget v0, p0, LOI/COIList;->currentOI:I

    iget-short v1, p0, LOI/COIList;->oiMaxIndex:S

    if-ge v0, v1, :cond_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 148
    iget-short v1, p0, LOI/COIList;->oiMaxIndex:S

    if-ge v0, v1, :cond_1

    .line 150
    iget-object v1, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v1, v1, v0

    iget-short v1, v1, LOI/COI;->oiFlags:S

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_0

    .line 152
    iput v0, p0, LOI/COIList;->currentOI:I

    .line 153
    iget-object v1, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v0, v1, v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOIFromHandle(S)LOI/COI;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 110
    iget-object v0, p0, LOI/COIList;->ois:[LOI/COI;

    iget-object v1, p0, LOI/COIList;->oiHandleToIndex:[S

    aget-short p1, v1, p1

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getOIFromIndex(S)LOI/COI;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 114
    iget-object v0, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public load(LServices/CFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 176
    :goto_0
    iget-short v2, p0, LOI/COIList;->oiMaxHandle:S

    if-ge v1, v2, :cond_3

    .line 178
    iget-object v2, p0, LOI/COIList;->oiToLoad:[B

    aget-byte v2, v2, v1

    if-eqz v2, :cond_1

    .line 180
    iget-object v2, p0, LOI/COIList;->oiLoaded:[B

    aget-byte v3, v2, v1

    if-eqz v3, :cond_0

    aget-byte v2, v2, v1

    if-eqz v2, :cond_2

    iget-object v2, p0, LOI/COIList;->ois:[LOI/COI;

    iget-object v3, p0, LOI/COIList;->oiHandleToIndex:[S

    aget-short v3, v3, v1

    aget-object v2, v2, v3

    iget v2, v2, LOI/COI;->oiLoadFlags:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_2

    .line 182
    :cond_0
    iget-object v2, p0, LOI/COIList;->ois:[LOI/COI;

    iget-object v3, p0, LOI/COIList;->oiHandleToIndex:[S

    aget-short v3, v3, v1

    aget-object v2, v2, v3

    invoke-virtual {v2, p1}, LOI/COI;->load(LServices/CFile;)V

    .line 183
    iget-object v2, p0, LOI/COIList;->oiLoaded:[B

    const/4 v3, 0x1

    aput-byte v3, v2, v1

    goto :goto_1

    .line 188
    :cond_1
    iget-object v2, p0, LOI/COIList;->oiLoaded:[B

    aget-byte v2, v2, v1

    if-eqz v2, :cond_2

    .line 190
    iget-object v2, p0, LOI/COIList;->ois:[LOI/COI;

    iget-object v3, p0, LOI/COIList;->oiHandleToIndex:[S

    aget-short v3, v3, v1

    aget-object v2, v2, v3

    invoke-virtual {v2}, LOI/COI;->unLoad()V

    .line 191
    iget-object v2, p0, LOI/COIList;->oiLoaded:[B

    aput-byte v0, v2, v1

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 195
    :cond_3
    invoke-virtual {p0}, LOI/COIList;->resetToLoad()V

    return-void
.end method

.method public preLoad(LServices/CFile;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, LOI/COIList;->oiMaxIndex:S

    .line 47
    new-array v0, v0, [LOI/COI;

    iput-object v0, p0, LOI/COIList;->ois:[LOI/COI;

    const/4 v0, 0x0

    .line 51
    iput-short v0, p0, LOI/COIList;->oiMaxHandle:S

    const/4 v1, 0x0

    .line 52
    :goto_0
    iget-short v2, p0, LOI/COIList;->oiMaxIndex:S

    if-ge v1, v2, :cond_3

    .line 54
    new-instance v2, LServices/CChunk;

    invoke-direct {v2}, LServices/CChunk;-><init>()V

    .line 56
    :goto_1
    iget-short v3, v2, LServices/CChunk;->chID:S

    sget-short v4, LServices/CChunk;->CHUNK_LAST:S

    if-eq v3, v4, :cond_2

    .line 58
    invoke-virtual {v2, p1}, LServices/CChunk;->readHeader(LServices/CFile;)S

    .line 59
    iget v3, v2, LServices/CChunk;->chSize:I

    if-nez v3, :cond_0

    goto :goto_1

    .line 61
    :cond_0
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v3

    iget v4, v2, LServices/CChunk;->chSize:I

    add-int/2addr v3, v4

    int-to-long v3, v3

    .line 62
    iget-short v5, v2, LServices/CChunk;->chID:S

    packed-switch v5, :pswitch_data_0

    :pswitch_0
    goto :goto_2

    .line 81
    :pswitch_1
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v5, v5, v1

    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v6

    iput v6, v5, LOI/COI;->oiEffectOffset:I

    .line 82
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v5, v5, v1

    iget v5, v5, LOI/COI;->oiEffectOffset:I

    if-eqz v5, :cond_1

    .line 83
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v5, v5, v1

    invoke-virtual {v5, p1}, LOI/COI;->loadEffectData(LServices/CFile;)V

    goto :goto_2

    .line 77
    :pswitch_2
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v5, v5, v1

    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v6

    iput v6, v5, LOI/COI;->oiFileOffset:I

    goto :goto_2

    .line 73
    :pswitch_3
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v5, v5, v1

    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, LOI/COI;->oiName:Ljava/lang/String;

    goto :goto_2

    .line 66
    :pswitch_4
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    new-instance v6, LOI/COI;

    invoke-direct {v6}, LOI/COI;-><init>()V

    aput-object v6, v5, v1

    .line 67
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v5, v5, v1

    invoke-virtual {v5, p1}, LOI/COI;->loadHeader(LServices/CFile;)V

    .line 68
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v5, v5, v1

    iget-short v5, v5, LOI/COI;->oiHandle:S

    iget-short v6, p0, LOI/COIList;->oiMaxHandle:S

    if-lt v5, v6, :cond_1

    .line 69
    iget-object v5, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v5, v5, v1

    iget-short v5, v5, LOI/COI;->oiHandle:S

    add-int/lit8 v5, v5, 0x1

    int-to-short v5, v5

    iput-short v5, p0, LOI/COIList;->oiMaxHandle:S

    .line 87
    :cond_1
    :goto_2
    invoke-virtual {p1, v3, v4}, LServices/CFile;->seek(J)V

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 92
    :cond_3
    iget-short p1, p0, LOI/COIList;->oiMaxHandle:S

    new-array p1, p1, [S

    iput-object p1, p0, LOI/COIList;->oiHandleToIndex:[S

    const/4 p1, 0x0

    .line 93
    :goto_3
    iget-short v1, p0, LOI/COIList;->oiMaxIndex:S

    if-ge p1, v1, :cond_4

    .line 95
    iget-object v1, p0, LOI/COIList;->oiHandleToIndex:[S

    iget-object v2, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v2, v2, p1

    iget-short v2, v2, LOI/COI;->oiHandle:S

    int-to-short v3, p1

    aput-short v3, v1, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 99
    :cond_4
    iget-short p1, p0, LOI/COIList;->oiMaxHandle:S

    new-array v1, p1, [B

    iput-object v1, p0, LOI/COIList;->oiToLoad:[B

    .line 100
    new-array p1, p1, [B

    iput-object p1, p0, LOI/COIList;->oiLoaded:[B

    const/4 p1, 0x0

    .line 102
    :goto_4
    iget-short v1, p0, LOI/COIList;->oiMaxHandle:S

    if-ge p1, v1, :cond_5

    .line 104
    iget-object v1, p0, LOI/COIList;->oiToLoad:[B

    aput-byte v0, v1, p1

    .line 105
    iget-object v1, p0, LOI/COIList;->oiLoaded:[B

    aput-byte v0, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x4444
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public resetOICurrent()V
    .locals 3

    const/4 v0, 0x0

    .line 121
    :goto_0
    iget-short v1, p0, LOI/COIList;->oiMaxIndex:S

    if-ge v0, v1, :cond_0

    .line 123
    iget-object v1, p0, LOI/COIList;->ois:[LOI/COI;

    aget-object v1, v1, v0

    iget-short v2, v1, LOI/COI;->oiFlags:S

    and-int/lit8 v2, v2, -0x11

    int-to-short v2, v2

    iput-short v2, v1, LOI/COI;->oiFlags:S

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public resetToLoad()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 164
    :goto_0
    iget-short v2, p0, LOI/COIList;->oiMaxHandle:S

    if-ge v1, v2, :cond_0

    .line 166
    iget-object v2, p0, LOI/COIList;->oiToLoad:[B

    aput-byte v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setOICurrent(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 128
    iget-object v0, p0, LOI/COIList;->ois:[LOI/COI;

    iget-object v1, p0, LOI/COIList;->oiHandleToIndex:[S

    aget-short p1, v1, p1

    aget-object p1, v0, p1

    iget-short v0, p1, LOI/COI;->oiFlags:S

    or-int/lit8 v0, v0, 0x10

    int-to-short v0, v0

    iput-short v0, p1, LOI/COI;->oiFlags:S

    return-void
.end method

.method public setToLoad(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "n"
        }
    .end annotation

    .line 171
    iget-object v0, p0, LOI/COIList;->oiToLoad:[B

    const/4 v1, 0x1

    aput-byte v1, v0, p1

    return-void
.end method
