.class public LAnimations/CAnim;
.super Ljava/lang/Object;
.source "CAnim.java"


# static fields
.field public static final ANIMID_APPEAR:S = 0x3s

.field public static final ANIMID_BOUNCE:S = 0x5s

.field public static final ANIMID_CLIMB:S = 0x9s

.field public static final ANIMID_CROUCH:S = 0xas

.field public static final ANIMID_DISAPPEAR:S = 0x4s

.field public static final ANIMID_FALL:S = 0x8s

.field public static final ANIMID_JUMP:S = 0x7s

.field public static final ANIMID_RUN:S = 0x2s

.field public static final ANIMID_SHOOT:S = 0x6s

.field public static final ANIMID_STOP:S = 0x0s

.field public static final ANIMID_UNCROUCH:S = 0xbs

.field public static final ANIMID_USER1:S = 0xcs

.field public static final ANIMID_WALK:S = 0x1s

.field public static final tableAnimTwoSpeeds:[B


# instance fields
.field public anAntiTrigo:[B

.field public anDirs:[LAnimations/CAnimDir;

.field public anTrigo:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 48
    fill-array-data v0, :array_0

    sput-object v0, LAnimations/CAnim;->tableAnimTwoSpeeds:[B

    return-void

    :array_0
    .array-data 1
        0x0t
        0x1t
        0x1t
        0x0t
        0x0t
        0x1t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public approximate(I)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "nAnim"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x20

    if-ge v1, v2, :cond_8

    .line 126
    iget-object v3, p0, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v4, v3, v1

    if-nez v4, :cond_6

    add-int/lit8 v3, v1, 0x1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_1

    and-int/lit8 v3, v3, 0x1f

    .line 132
    iget-object v5, p0, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v5, v5, v3

    if-eqz v5, :cond_0

    .line 134
    iget-object v5, p0, LAnimations/CAnim;->anTrigo:[B

    int-to-byte v6, v3

    aput-byte v6, v5, v1

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v5, v1, -0x1

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v2, :cond_3

    and-int/lit8 v5, v5, 0x1f

    .line 142
    iget-object v7, p0, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v7, v7, v5

    if-eqz v7, :cond_2

    .line 144
    iget-object v2, p0, LAnimations/CAnim;->anAntiTrigo:[B

    int-to-byte v7, v5

    aput-byte v7, v2, v1

    goto :goto_4

    :cond_2
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v5, -0x1

    goto :goto_3

    :cond_3
    :goto_4
    if-eq v3, v5, :cond_5

    if-ge v4, v6, :cond_4

    goto :goto_5

    :cond_4
    if-ge v6, v4, :cond_7

    .line 154
    iget-object v2, p0, LAnimations/CAnim;->anAntiTrigo:[B

    aget-byte v3, v2, v1

    or-int/lit8 v3, v3, 0x40

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    goto :goto_6

    .line 150
    :cond_5
    :goto_5
    iget-object v2, p0, LAnimations/CAnim;->anTrigo:[B

    aget-byte v3, v2, v1

    or-int/lit8 v3, v3, 0x40

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    goto :goto_6

    :cond_6
    const/16 v2, 0x10

    if-ge p1, v2, :cond_7

    .line 162
    sget-object v2, LAnimations/CAnim;->tableAnimTwoSpeeds:[B

    aget-byte v2, v2, p1

    if-nez v2, :cond_7

    .line 164
    aget-object v2, v3, v1

    aget-object v3, v3, v1

    iget-byte v3, v3, LAnimations/CAnimDir;->adMaxSpeed:B

    iput-byte v3, v2, LAnimations/CAnimDir;->adMinSpeed:B

    :cond_7
    :goto_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_8
    return-void
.end method

.method public enumElements(LBanks/IEnum;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enumImages"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x20

    if-ge v0, v1, :cond_1

    .line 110
    iget-object v1, p0, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v2, v1, v0

    if-eqz v2, :cond_0

    .line 112
    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, LAnimations/CAnimDir;->enumElements(LBanks/IEnum;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 79
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x20

    new-array v3, v2, [S

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_0

    .line 85
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v6

    aput-short v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    new-array v5, v2, [LAnimations/CAnimDir;

    .line 88
    iput-object v5, p0, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    new-array v5, v2, [B

    .line 89
    iput-object v5, p0, LAnimations/CAnim;->anTrigo:[B

    new-array v5, v2, [B

    .line 90
    iput-object v5, p0, LAnimations/CAnim;->anAntiTrigo:[B

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_2

    .line 93
    iget-object v6, p0, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    const/4 v7, 0x0

    aput-object v7, v6, v5

    .line 94
    iget-object v7, p0, LAnimations/CAnim;->anTrigo:[B

    aput-byte v4, v7, v5

    .line 95
    iget-object v7, p0, LAnimations/CAnim;->anAntiTrigo:[B

    aput-byte v4, v7, v5

    .line 96
    aget-short v7, v3, v5

    if-eqz v7, :cond_1

    .line 98
    new-instance v7, LAnimations/CAnimDir;

    invoke-direct {v7}, LAnimations/CAnimDir;-><init>()V

    aput-object v7, v6, v5

    .line 99
    aget-short v6, v3, v5

    int-to-long v6, v6

    add-long/2addr v6, v0

    invoke-virtual {p1, v6, v7}, LServices/CFile;->seek(J)V

    .line 100
    iget-object v6, p0, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v6, v6, v5

    invoke-virtual {v6, p1}, LAnimations/CAnimDir;->load(LServices/CFile;)V

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method
