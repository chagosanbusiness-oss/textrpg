.class public LBanks/CEffectBank;
.super Ljava/lang/Object;
.source "CEffectBank.java"


# instance fields
.field public effects:[LBanks/CEffect;

.field effectsBank:J

.field effectsOffset:[I

.field nEffects:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    const/4 v0, 0x0

    .line 36
    iput v0, p0, LBanks/CEffectBank;->nEffects:I

    return-void
.end method

.method private getFragmentBlock(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "block"
        }
    .end annotation

    const-string v0, "//@Begin_fragment"

    .line 154
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    const-string v1, "//@End"

    .line 155
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 157
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x13

    const-string v1, "\r\n//@End"

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method private getVertexBlock(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "block"
        }
    .end annotation

    const-string v0, "//@Begin_vertex"

    .line 142
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    const-string v1, "//@End"

    .line 143
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 145
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x11

    const-string v1, "\r\n//@End"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method


# virtual methods
.method public getEffectByName(Ljava/lang/String;)LBanks/CEffect;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    const/4 v0, 0x0

    .line 130
    :goto_0
    iget v1, p0, LBanks/CEffectBank;->nEffects:I

    if-ge v0, v1, :cond_1

    .line 132
    iget-object v1, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CEffect;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 133
    iget-object p1, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object p1, p1, v0

    return-object p1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getEffectFromIndex(I)LBanks/CEffect;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 122
    iget v0, p0, LBanks/CEffectBank;->nEffects:I

    if-ge p1, v0, :cond_0

    .line 123
    iget-object v0, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 70
    iget v0, p0, LBanks/CEffectBank;->nEffects:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public loadEffects(LServices/CFile;)V
    .locals 9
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

    .line 75
    :goto_0
    iget v2, p0, LBanks/CEffectBank;->nEffects:I

    if-ge v1, v2, :cond_3

    .line 77
    iget-object v2, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    new-instance v3, LBanks/CEffect;

    invoke-direct {v3}, LBanks/CEffect;-><init>()V

    aput-object v3, v2, v1

    .line 78
    iget-object v2, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v3, v2, v1

    if-eqz v3, :cond_2

    .line 80
    iget-wide v3, p0, LBanks/CEffectBank;->effectsBank:J

    iget-object v5, p0, LBanks/CEffectBank;->effectsOffset:[I

    aget v5, v5, v1

    int-to-long v5, v5

    add-long/2addr v3, v5

    .line 82
    aget-object v2, v2, v1

    iput v1, v2, LBanks/CEffect;->handle:I

    .line 83
    invoke-virtual {p1, v3, v4}, LServices/CFile;->seek(J)V

    .line 85
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    .line 86
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v5

    .line 87
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v6

    .line 88
    iget-object v7, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v7, v7, v1

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v8

    iput v8, v7, LBanks/CEffect;->options:I

    .line 89
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    .line 91
    invoke-virtual {p1, v0}, LServices/CFile;->setUnicode(Z)V

    int-to-long v7, v2

    add-long/2addr v7, v3

    .line 92
    invoke-virtual {p1, v7, v8}, LServices/CFile;->seek(J)V

    .line 93
    iget-object v2, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v2, v2, v1

    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v2, LBanks/CEffect;->name:Ljava/lang/String;

    int-to-long v7, v5

    add-long/2addr v7, v3

    .line 95
    invoke-virtual {p1, v7, v8}, LServices/CFile;->seek(J)V

    .line 96
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v2

    .line 97
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 98
    iget-object v5, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v5, v5, v1

    invoke-direct {p0, v2}, LBanks/CEffectBank;->getVertexBlock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, LBanks/CEffect;->vertexData:Ljava/lang/String;

    .line 99
    iget-object v5, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v5, v5, v1

    invoke-direct {p0, v2}, LBanks/CEffectBank;->getFragmentBlock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v5, LBanks/CEffect;->fragData:Ljava/lang/String;

    :cond_0
    if-eqz v6, :cond_1

    int-to-long v5, v6

    add-long/2addr v3, v5

    .line 103
    invoke-virtual {p1, v3, v4}, LServices/CFile;->seek(J)V

    .line 104
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v2

    int-to-long v5, v2

    .line 105
    iget-object v2, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v2, v2, v1

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v3

    iput v3, v2, LBanks/CEffect;->nParams:I

    .line 107
    iget-object v2, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v2, v2, v1

    iget v2, v2, LBanks/CEffect;->nParams:I

    if-eqz v2, :cond_1

    .line 108
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v8

    .line 109
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v7

    .line 111
    iget-object v2, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    aget-object v3, v2, v1

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, LBanks/CEffect;->fillParams(LServices/CFile;JII)V

    :cond_1
    const/4 v2, 0x1

    .line 115
    invoke-virtual {p1, v2}, LServices/CFile;->setUnicode(Z)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method public preLoad(LServices/CFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 45
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, LBanks/CEffectBank;->effectsBank:J

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LBanks/CEffectBank;->nEffects:I

    if-nez v0, :cond_0

    return-void

    .line 51
    :cond_0
    new-array v1, v0, [LBanks/CEffect;

    iput-object v1, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    .line 52
    new-array v0, v0, [I

    iput-object v0, p0, LBanks/CEffectBank;->effectsOffset:[I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 55
    :goto_0
    iget v2, p0, LBanks/CEffectBank;->nEffects:I

    if-ge v1, v2, :cond_1

    .line 57
    iget-object v2, p0, LBanks/CEffectBank;->effectsOffset:[I

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 60
    :cond_1
    :goto_1
    iget v1, p0, LBanks/CEffectBank;->nEffects:I

    if-ge v0, v1, :cond_2

    .line 62
    iget-object v1, p0, LBanks/CEffectBank;->effects:[LBanks/CEffect;

    new-instance v2, LBanks/CEffect;

    invoke-direct {v2}, LBanks/CEffect;-><init>()V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 65
    :cond_2
    invoke-virtual {p0, p1}, LBanks/CEffectBank;->loadEffects(LServices/CFile;)V

    return-void
.end method
