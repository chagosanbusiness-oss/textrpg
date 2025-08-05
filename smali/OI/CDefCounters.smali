.class public LOI/CDefCounters;
.super Ljava/lang/Object;
.source "CDefCounters.java"


# static fields
.field public static final BARFLAG_INVERSE:S = 0x100s

.field public static final CTA_ANIM:S = 0x4s

.field public static final CTA_DIGITS:S = 0x1s

.field public static final CTA_HBAR:S = 0x3s

.field public static final CTA_HIDDEN:S = 0x0s

.field public static final CTA_TEXT:S = 0x5s

.field public static final CTA_VBAR:S = 0x2s


# instance fields
.field public frames:[S

.field public nFrames:S

.field public ocBorderColor:I

.field public ocBorderSize:S

.field public ocColor1:I

.field public ocColor2:I

.field public ocFillType:S

.field public ocGradientFlags:I

.field public ocLineFlags:S

.field public ocShape:S

.field public odCx:I

.field public odCy:I

.field public odDisplayFlags:S

.field public odDisplayType:S

.field public odFont:S

.field public odPlayer:S


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, LOI/CDefCounters;->frames:[S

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

    .line 120
    iget-short v0, p0, LOI/CDefCounters;->odDisplayType:S

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v2, 0x4

    if-eq v0, v2, :cond_1

    const/4 p1, 0x5

    if-eq v0, p1, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_3

    .line 140
    iget-short p1, p0, LOI/CDefCounters;->odFont:S

    invoke-interface {p2, p1}, LBanks/IEnum;->enumerate(S)S

    move-result p1

    if-eq p1, v1, :cond_3

    .line 143
    iput-short p1, p0, LOI/CDefCounters;->odFont:S

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    .line 125
    :goto_0
    iget-short v0, p0, LOI/CDefCounters;->nFrames:S

    if-ge p2, v0, :cond_3

    if-eqz p1, :cond_2

    .line 129
    iget-object v0, p0, LOI/CDefCounters;->frames:[S

    aget-short v0, v0, p2

    invoke-interface {p1, v0}, LBanks/IEnum;->enumerate(S)S

    move-result v0

    if-eq v0, v1, :cond_2

    .line 132
    iget-object v2, p0, LOI/CDefCounters;->frames:[S

    aput-short v0, v2, p2

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    const/4 v0, 0x4

    .line 63
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    .line 64
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v1

    iput v1, p0, LOI/CDefCounters;->odCx:I

    .line 65
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v1

    iput v1, p0, LOI/CDefCounters;->odCy:I

    .line 66
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v1

    iput-short v1, p0, LOI/CDefCounters;->odPlayer:S

    .line 67
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v1

    iput-short v1, p0, LOI/CDefCounters;->odDisplayType:S

    .line 68
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v1

    iput-short v1, p0, LOI/CDefCounters;->odDisplayFlags:S

    .line 69
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v1

    iput-short v1, p0, LOI/CDefCounters;->odFont:S

    .line 71
    iget-short v1, p0, LOI/CDefCounters;->odDisplayType:S

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    const/4 v4, 0x3

    if-eq v1, v4, :cond_0

    if-eq v1, v0, :cond_4

    const/4 v0, 0x5

    if-eq v1, v0, :cond_0

    goto :goto_1

    .line 88
    :cond_0
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/CDefCounters;->ocBorderSize:S

    .line 89
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result v0

    iput v0, p0, LOI/CDefCounters;->ocBorderColor:I

    .line 90
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/CDefCounters;->ocShape:S

    .line 91
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/CDefCounters;->ocFillType:S

    .line 92
    iget-short v1, p0, LOI/CDefCounters;->ocShape:S

    if-ne v1, v2, :cond_1

    .line 94
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LOI/CDefCounters;->ocLineFlags:S

    goto :goto_1

    :cond_1
    if-eq v0, v2, :cond_3

    if-eq v0, v3, :cond_2

    goto :goto_1

    .line 104
    :cond_2
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result v0

    iput v0, p0, LOI/CDefCounters;->ocColor1:I

    .line 105
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result v0

    iput v0, p0, LOI/CDefCounters;->ocColor2:I

    .line 106
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LOI/CDefCounters;->ocGradientFlags:I

    goto :goto_1

    .line 101
    :cond_3
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result p1

    iput p1, p0, LOI/CDefCounters;->ocColor1:I

    goto :goto_1

    .line 77
    :cond_4
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/CDefCounters;->nFrames:S

    .line 78
    new-array v0, v0, [S

    iput-object v0, p0, LOI/CDefCounters;->frames:[S

    const/4 v0, 0x0

    .line 80
    :goto_0
    iget-short v1, p0, LOI/CDefCounters;->nFrames:S

    if-ge v0, v1, :cond_5

    .line 82
    iget-object v1, p0, LOI/CDefCounters;->frames:[S

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v2

    aput-short v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return-void
.end method
