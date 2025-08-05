.class public LOI/COCBackground;
.super LOI/COC;
.source "COCBackground.java"


# instance fields
.field public ocImage:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, LOI/COC;-><init>()V

    return-void
.end method


# virtual methods
.method public enumElements(LBanks/IEnum;LBanks/IEnum;)V
    .locals 0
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

    if-eqz p1, :cond_0

    .line 55
    iget-short p2, p0, LOI/COCBackground;->ocImage:S

    invoke-interface {p1, p2}, LBanks/IEnum;->enumerate(S)S

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 58
    iput-short p1, p0, LOI/COCBackground;->ocImage:S

    :cond_0
    return-void
.end method

.method public load(LServices/CFile;SLOI/COI;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "type",
            "pOi"
        }
    .end annotation

    const/4 p2, 0x4

    .line 42
    invoke-virtual {p1, p2}, LServices/CFile;->skipBytes(I)I

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LOI/COCBackground;->ocObstacleType:S

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LOI/COCBackground;->ocColMode:S

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p2

    iput p2, p0, LOI/COCBackground;->ocCx:I

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p2

    iput p2, p0, LOI/COCBackground;->ocCy:I

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LOI/COCBackground;->ocImage:S

    return-void
.end method

.method public spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "spr",
            "bank",
            "x",
            "y"
        }
    .end annotation

    return-void
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
