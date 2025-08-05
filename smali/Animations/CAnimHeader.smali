.class public LAnimations/CAnimHeader;
.super Ljava/lang/Object;
.source "CAnimHeader.java"


# static fields
.field static final tableApprox:[[S


# instance fields
.field public ahAnimExists:[B

.field public ahAnimMax:I

.field public ahAnims:[LAnimations/CAnim;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x10

    new-array v0, v0, [[S

    const/4 v1, 0x4

    new-array v2, v1, [S

    .line 32
    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_3

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_4

    aput-object v2, v0, v1

    new-array v2, v1, [S

    fill-array-data v2, :array_5

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_6

    const/4 v3, 0x6

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_7

    const/4 v3, 0x7

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_8

    const/16 v3, 0x8

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_9

    const/16 v3, 0x9

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_a

    const/16 v3, 0xa

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_b

    const/16 v3, 0xb

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_c

    const/16 v3, 0xc

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_d

    const/16 v3, 0xd

    aput-object v2, v0, v3

    new-array v2, v1, [S

    fill-array-data v2, :array_e

    const/16 v3, 0xe

    aput-object v2, v0, v3

    new-array v1, v1, [S

    fill-array-data v1, :array_f

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sput-object v0, LAnimations/CAnimHeader;->tableApprox:[[S

    return-void

    nop

    :array_0
    .array-data 2
        0x3s
        0x1s
        0x2s
        0x0s
    .end array-data

    :array_1
    .array-data 2
        0x2s
        0x0s
        0x0s
        0x0s
    .end array-data

    :array_2
    .array-data 2
        0x1s
        0x0s
        0x0s
        0x0s
    .end array-data

    :array_3
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
    .end array-data

    :array_4
    .array-data 2
        0x0s
        0x0s
        0x0s
        0x0s
    .end array-data

    :array_5
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
    .end array-data

    :array_6
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
    .end array-data

    :array_7
    .array-data 2
        0x1s
        0x2s
        0x0s
        0x0s
    .end array-data

    :array_8
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
    .end array-data

    :array_9
    .array-data 2
        0x1s
        0x2s
        0x0s
        0x0s
    .end array-data

    :array_a
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
    .end array-data

    :array_b
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
    .end array-data

    :array_c
    .array-data 2
        0x0s
        0x0s
        0x0s
        0x0s
    .end array-data

    :array_d
    .array-data 2
        0x0s
        0x0s
        0x0s
        0x0s
    .end array-data

    :array_e
    .array-data 2
        0x0s
        0x0s
        0x0s
        0x0s
    .end array-data

    :array_f
    .array-data 2
        0x0s
        0x0s
        0x0s
        0x0s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enumElements(LBanks/IEnum;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enumImages"
        }
    .end annotation

    const/4 v0, 0x0

    .line 135
    :goto_0
    iget v1, p0, LAnimations/CAnimHeader;->ahAnimMax:I

    if-ge v0, v1, :cond_1

    .line 137
    iget-object v1, p0, LAnimations/CAnimHeader;->ahAnimExists:[B

    aget-byte v1, v1, v0

    if-eqz v1, :cond_0

    .line 139
    iget-object v1, p0, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, LAnimations/CAnim;->enumElements(LBanks/IEnum;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 62
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x2

    .line 64
    invoke-virtual {p1, v2}, LServices/CFile;->skipBytes(I)I

    .line 65
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v2

    iput v2, p0, LAnimations/CAnimHeader;->ahAnimMax:I

    .line 67
    new-array v2, v2, [S

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 69
    :goto_0
    iget v5, p0, LAnimations/CAnimHeader;->ahAnimMax:I

    if-ge v4, v5, :cond_0

    .line 71
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v5

    aput-short v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 74
    :cond_0
    new-array v4, v5, [LAnimations/CAnim;

    iput-object v4, p0, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    .line 75
    new-array v4, v5, [B

    iput-object v4, p0, LAnimations/CAnimHeader;->ahAnimExists:[B

    const/4 v4, 0x0

    .line 76
    :goto_1
    iget v5, p0, LAnimations/CAnimHeader;->ahAnimMax:I

    const/4 v6, 0x1

    if-ge v4, v5, :cond_2

    .line 78
    iget-object v5, p0, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    const/4 v7, 0x0

    aput-object v7, v5, v4

    .line 79
    iget-object v7, p0, LAnimations/CAnimHeader;->ahAnimExists:[B

    aput-byte v3, v7, v4

    .line 80
    aget-short v7, v2, v4

    if-eqz v7, :cond_1

    .line 82
    new-instance v7, LAnimations/CAnim;

    invoke-direct {v7}, LAnimations/CAnim;-><init>()V

    aput-object v7, v5, v4

    .line 83
    aget-short v5, v2, v4

    int-to-long v7, v5

    add-long/2addr v7, v0

    invoke-virtual {p1, v7, v8}, LServices/CFile;->seek(J)V

    .line 84
    iget-object v5, p0, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    aget-object v5, v5, v4

    invoke-virtual {v5, p1}, LAnimations/CAnim;->load(LServices/CFile;)V

    .line 85
    iget-object v5, p0, LAnimations/CAnimHeader;->ahAnimExists:[B

    aput-byte v6, v5, v4

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 91
    :goto_2
    iget v0, p0, LAnimations/CAnimHeader;->ahAnimMax:I

    if-ge p1, v0, :cond_8

    .line 93
    iget-object v0, p0, LAnimations/CAnimHeader;->ahAnimExists:[B

    aget-byte v0, v0, p1

    if-nez v0, :cond_6

    const/16 v0, 0xc

    if-ge p1, v0, :cond_4

    const/4 v0, 0x0

    :goto_3
    const/4 v1, 0x4

    if-ge v0, v1, :cond_4

    .line 102
    iget-object v1, p0, LAnimations/CAnimHeader;->ahAnimExists:[B

    sget-object v2, LAnimations/CAnimHeader;->tableApprox:[[S

    aget-object v4, v2, p1

    aget-short v4, v4, v0

    aget-byte v1, v1, v4

    if-eqz v1, :cond_3

    .line 105
    iget-object v1, p0, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    aget-object v2, v2, p1

    aget-short v0, v2, v0

    aget-object v0, v1, v0

    aput-object v0, v1, p1

    const/4 v0, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    :goto_4
    if-nez v0, :cond_7

    const/4 v0, 0x0

    .line 114
    :goto_5
    iget v1, p0, LAnimations/CAnimHeader;->ahAnimMax:I

    if-ge v0, v1, :cond_7

    .line 116
    iget-object v1, p0, LAnimations/CAnimHeader;->ahAnimExists:[B

    aget-byte v1, v1, v0

    if-eqz v1, :cond_5

    .line 118
    iget-object v1, p0, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    aget-object v0, v1, v0

    aput-object v0, v1, p1

    goto :goto_6

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 126
    :cond_6
    iget-object v0, p0, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    aget-object v0, v0, p1

    invoke-virtual {v0, p1}, LAnimations/CAnim;->approximate(I)V

    :cond_7
    :goto_6
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_8
    return-void
.end method
