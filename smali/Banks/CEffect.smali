.class public LBanks/CEffect;
.super Ljava/lang/Object;
.source "CEffect.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field public static final EFFECTPARAM_FLOAT:I = 0x1

.field public static final EFFECTPARAM_INT:I = 0x0

.field public static final EFFECTPARAM_INTFLOAT4:I = 0x2

.field public static final EFFECTPARAM_SURFACE:I = 0x3


# instance fields
.field public effectParams:[LBanks/CEffectParam;

.field public fragData:Ljava/lang/String;

.field public handle:I

.field public nParams:I

.field public name:Ljava/lang/String;

.field public options:I

.field public vertexData:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clone()LBanks/CEffect;
    .locals 1

    .line 100
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LBanks/CEffect;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0}, LBanks/CEffect;->clone()LBanks/CEffect;

    move-result-object v0

    return-object v0
.end method

.method public copyParams()[LBanks/CEffectParam;
    .locals 6

    .line 110
    iget-object v0, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 113
    :cond_0
    array-length v0, v0

    new-array v2, v0, [LBanks/CEffectParam;

    const/4 v3, 0x0

    .line 115
    :goto_0
    iget-object v4, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    array-length v5, v4

    if-ge v3, v5, :cond_1

    .line 117
    new-instance v4, LBanks/CEffectParam;

    invoke-direct {v4}, LBanks/CEffectParam;-><init>()V

    aput-object v4, v2, v3

    .line 119
    aget-object v4, v2, v3

    iget-object v5, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object v5, v5, v3

    iget-object v5, v5, LBanks/CEffectParam;->name:Ljava/lang/String;

    iput-object v5, v4, LBanks/CEffectParam;->name:Ljava/lang/String;

    .line 120
    aget-object v4, v2, v3

    iget-object v5, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object v5, v5, v3

    iget v5, v5, LBanks/CEffectParam;->nValueType:I

    iput v5, v4, LBanks/CEffectParam;->nValueType:I

    .line 121
    aget-object v4, v2, v3

    iget-object v5, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object v5, v5, v3

    iget v5, v5, LBanks/CEffectParam;->nValue:I

    iput v5, v4, LBanks/CEffectParam;->nValue:I

    .line 122
    aget-object v4, v2, v3

    iget-object v5, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object v5, v5, v3

    iget v5, v5, LBanks/CEffectParam;->fValue:F

    iput v5, v4, LBanks/CEffectParam;->fValue:F

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 125
    :cond_1
    array-length v3, v4

    if-ne v0, v3, :cond_2

    move-object v1, v2

    :cond_2
    return-object v1
.end method

.method public fillParams(LServices/CFile;JII)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "paramOffset",
            "paramNameOffset",
            "paramTypeOffset"
        }
    .end annotation

    .line 53
    iget v0, p0, LBanks/CEffect;->nParams:I

    if-nez v0, :cond_0

    return-void

    .line 56
    :cond_0
    new-array v0, v0, [LBanks/CEffectParam;

    iput-object v0, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 58
    :goto_0
    iget v2, p0, LBanks/CEffect;->nParams:I

    if-ge v1, v2, :cond_1

    .line 59
    iget-object v2, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    new-instance v3, LBanks/CEffectParam;

    invoke-direct {v3}, LBanks/CEffectParam;-><init>()V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    int-to-long v1, p5

    add-long/2addr v1, p2

    .line 61
    invoke-virtual {p1, v1, v2}, LServices/CFile;->seek(J)V

    const/4 p5, 0x0

    .line 62
    :goto_1
    iget v1, p0, LBanks/CEffect;->nParams:I

    if-ge p5, v1, :cond_2

    .line 63
    iget-object v1, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object v1, v1, p5

    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result v2

    iput v2, v1, LBanks/CEffectParam;->nValueType:I

    add-int/lit8 p5, p5, 0x1

    goto :goto_1

    :cond_2
    int-to-long p4, p4

    add-long/2addr p2, p4

    .line 65
    invoke-virtual {p1, p2, p3}, LServices/CFile;->seek(J)V

    .line 66
    :goto_2
    iget p2, p0, LBanks/CEffect;->nParams:I

    if-ge v0, p2, :cond_3

    .line 67
    iget-object p2, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object p2, p2, v0

    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, LBanks/CEffectParam;->name:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method public fillValues(LServices/CFile;I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "file",
            "fileOffset"
        }
    .end annotation

    .line 73
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    .line 74
    invoke-virtual {p1, p2}, LServices/CFile;->seek(I)V

    .line 76
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p2

    .line 77
    iget v2, p0, LBanks/CEffect;->nParams:I

    if-ne p2, v2, :cond_1

    const/4 p2, 0x0

    .line 79
    :goto_0
    iget v2, p0, LBanks/CEffect;->nParams:I

    if-ge p2, v2, :cond_1

    .line 81
    iget-object v2, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object v2, v2, p2

    iget v2, v2, LBanks/CEffectParam;->nValueType:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    .line 88
    iget-object v2, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object v2, v2, p2

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v3

    iput v3, v2, LBanks/CEffectParam;->nValue:I

    goto :goto_1

    .line 84
    :cond_0
    iget-object v2, p0, LBanks/CEffect;->effectParams:[LBanks/CEffectParam;

    aget-object v2, v2, p2

    invoke-virtual {p1}, LServices/CFile;->readAFloat()F

    move-result v3

    iput v3, v2, LBanks/CEffectParam;->fValue:F

    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 93
    :cond_1
    invoke-virtual {p1, v0, v1}, LServices/CFile;->seek(J)V

    return-void
.end method
