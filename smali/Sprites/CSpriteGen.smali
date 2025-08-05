.class public LSprites/CSpriteGen;
.super Ljava/lang/Object;
.source "CSpriteGen.java"


# static fields
.field public static final AS_ACTIVATE:I = 0x2

.field public static final AS_DEACTIVATE:I = 0x0

.field public static final AS_DISABLE:I = 0x8

.field public static final AS_ENABLE:I = 0x4

.field public static final AS_REDRAW:I = 0x1

.field public static final AS_REDRAW_RECT:I = 0x20

.field public static final CM_BITMAP:S = 0x1s

.field public static final CM_BOX:S = 0x0s

.field public static final EFFECTFLAG_ANTIALIAS:I = 0x20000000

.field public static final EFFECTFLAG_TRANSPARENT:I = 0x10000000

.field public static final EFFECT_MASK:I = 0xffff

.field public static final EFFECT_NONE:I = 0x0

.field public static final EFFECT_SEMITRANSP:I = 0x1

.field public static final GS_BACKGROUND:I = 0x1

.field public static final GS_SAMELAYER:I = 0x2

.field public static final LAYER_ALL:S = -0x1s

.field public static final PSCF_CURRENTSURFACE:S = 0x1s

.field public static final PSCF_TEMPSURFACE:S = 0x2s

.field public static final PSF_HOTSPOT:I = 0x1

.field public static final PSF_NOTRANSP:I = 0x2

.field public static final SCF_BACKGROUND:I = 0x8

.field public static final SCF_EVENNOCOL:I = 0x4

.field public static final SCF_OBSTACLE:I = 0x1

.field public static final SCF_PLATFORM:I = 0x2


# instance fields
.field private actLayer:I

.field app:LApplication/CRunApp;

.field bank:LBanks/CImageBank;

.field public colMode:S

.field dstRect:Landroid/graphics/Rect;

.field public firstSprite:LSprites/CSprite;

.field frame:LApplication/CRunFrame;

.field public lastSprite:LSprites/CSprite;

.field srcRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(LBanks/CImageBank;LApplication/CRunApp;LApplication/CRunFrame;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "b",
            "a",
            "f"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 79
    iput-object v0, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    .line 80
    iput-object v0, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    .line 81
    iput-object p1, p0, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    .line 82
    iput-object p3, p0, LSprites/CSpriteGen;->frame:LApplication/CRunFrame;

    .line 83
    iput-object p2, p0, LSprites/CSpriteGen;->app:LApplication/CRunApp;

    .line 84
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, LSprites/CSpriteGen;->srcRect:Landroid/graphics/Rect;

    .line 85
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, LSprites/CSpriteGen;->dstRect:Landroid/graphics/Rect;

    return-void
.end method

.method private checkMask(LSprites/CSprite;LSprites/CMask;II)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "pMask",
            "x",
            "y"
        }
    .end annotation

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    .line 1843
    iget v0, p1, LSprites/CSprite;->sprY1:I

    sub-int/2addr p4, v0

    if-ltz p4, :cond_0

    .line 1844
    invoke-virtual {p2}, LSprites/CMask;->getHeight()I

    move-result v0

    if-ge p4, v0, :cond_0

    .line 1845
    invoke-virtual {p2}, LSprites/CMask;->getLineWidth()I

    move-result v0

    mul-int p4, p4, v0

    .line 1846
    iget p1, p1, LSprites/CSprite;->sprX1:I

    sub-int/2addr p3, p1

    if-ltz p3, :cond_0

    .line 1847
    invoke-virtual {p2}, LSprites/CMask;->getWidth()I

    move-result p1

    if-ge p3, p1, :cond_0

    .line 1848
    div-int/lit8 p1, p3, 0x10

    add-int/2addr p4, p1

    const p1, 0x8000

    and-int/lit8 p3, p3, 0xf

    shr-int/2addr p1, p3

    int-to-short p1, p1

    .line 1850
    invoke-virtual {p2, p4}, LSprites/CMask;->getRawValue(I)I

    move-result p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public activeSprite(LSprites/CSprite;ILServices/CRect;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "activeFlag",
            "reafRect"
        }
    .end annotation

    const/4 p3, 0x4

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/16 v2, 0x8

    if-eqz p1, :cond_5

    if-eqz p2, :cond_3

    if-eq p2, v1, :cond_4

    if-eq p2, v0, :cond_2

    if-eq p2, p3, :cond_1

    if-eq p2, v2, :cond_0

    goto/16 :goto_2

    .line 1078
    :cond_0
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit16 p2, p2, 0x800

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    goto/16 :goto_2

    .line 1073
    :cond_1
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p2, p2, -0x801

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    goto/16 :goto_2

    .line 1068
    :cond_2
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit8 p2, p2, -0x9

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    goto :goto_2

    .line 1059
    :cond_3
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/2addr p2, v2

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    .line 1063
    :cond_4
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 p2, p2, 0x40

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    goto :goto_2

    .line 1084
    :cond_5
    iget-object p1, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    :goto_0
    if-eqz p1, :cond_d

    if-eqz p2, :cond_a

    if-eq p2, v1, :cond_b

    if-eq p2, v0, :cond_9

    if-eq p2, p3, :cond_8

    if-eq p2, v2, :cond_7

    const/16 v3, 0x11

    if-eq p2, v3, :cond_6

    .line 1122
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v3, v3, -0x9

    iput v3, p1, LSprites/CSprite;->sprFlags:I

    goto :goto_1

    .line 1101
    :cond_6
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    const v4, 0x80080

    and-int/2addr v3, v4

    if-nez v3, :cond_c

    .line 1102
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 v3, v3, 0x40

    iput v3, p1, LSprites/CSprite;->sprFlags:I

    goto :goto_1

    .line 1118
    :cond_7
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit16 v3, v3, 0x800

    iput v3, p1, LSprites/CSprite;->sprFlags:I

    goto :goto_1

    .line 1113
    :cond_8
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v3, v3, -0x801

    iput v3, p1, LSprites/CSprite;->sprFlags:I

    goto :goto_1

    .line 1108
    :cond_9
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v3, v3, -0x9

    iput v3, p1, LSprites/CSprite;->sprFlags:I

    goto :goto_1

    .line 1089
    :cond_a
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    or-int/2addr v3, v2

    iput v3, p1, LSprites/CSprite;->sprFlags:I

    .line 1093
    :cond_b
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_c

    .line 1094
    iget v3, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 v3, v3, 0x40

    iput v3, p1, LSprites/CSprite;->sprFlags:I

    .line 1125
    :cond_c
    :goto_1
    iget-object p1, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    goto :goto_0

    :cond_d
    :goto_2
    return-void
.end method

.method public addOwnerDrawSprite(IIIISIIILObjects/CObject;LSprites/IDrawable;)LSprites/CSprite;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "x1",
            "y1",
            "x2",
            "y2",
            "wLayer",
            "nZOrder",
            "backSpr",
            "sFlags",
            "extraInfo",
            "sprProc"
        }
    .end annotation

    .line 210
    invoke-virtual {p0}, LSprites/CSpriteGen;->winAllocSprite()LSprites/CSprite;

    move-result-object p7

    .line 213
    iput p1, p7, LSprites/CSprite;->sprXnew:I

    iput p1, p7, LSprites/CSprite;->sprX:I

    .line 214
    iput p2, p7, LSprites/CSprite;->sprYnew:I

    iput p2, p7, LSprites/CSprite;->sprY:I

    .line 215
    iput p1, p7, LSprites/CSprite;->sprX1:I

    iput p1, p7, LSprites/CSprite;->sprX1new:I

    .line 216
    iput p2, p7, LSprites/CSprite;->sprY1:I

    iput p2, p7, LSprites/CSprite;->sprY1new:I

    .line 217
    iput p3, p7, LSprites/CSprite;->sprX2:I

    iput p3, p7, LSprites/CSprite;->sprX2new:I

    .line 218
    iput p4, p7, LSprites/CSprite;->sprY2:I

    iput p4, p7, LSprites/CSprite;->sprY2new:I

    mul-int/lit8 p5, p5, 0x2

    int-to-short p1, p5

    .line 220
    iput-short p1, p7, LSprites/CSprite;->sprLayer:S

    const/high16 p1, 0x80000

    and-int/2addr p1, p8

    if-nez p1, :cond_0

    .line 222
    iget-short p1, p7, LSprites/CSprite;->sprLayer:S

    add-int/lit8 p1, p1, 0x1

    int-to-short p1, p1

    iput-short p1, p7, LSprites/CSprite;->sprLayer:S

    .line 224
    :cond_0
    iput p6, p7, LSprites/CSprite;->sprZOrder:I

    .line 225
    iput-object p9, p7, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    .line 226
    iput-object p10, p7, LSprites/CSprite;->sprRout:LSprites/IDrawable;

    or-int/lit8 p1, p8, 0x40

    or-int/lit16 p1, p1, 0x2000

    .line 227
    iput p1, p7, LSprites/CSprite;->sprFlags:I

    .line 228
    iget p1, p7, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p1, p1, -0x1021

    iput p1, p7, LSprites/CSprite;->sprFlags:I

    if-eqz p9, :cond_1

    .line 229
    iget-object p1, p9, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz p1, :cond_1

    .line 231
    iget-object p1, p9, LObjects/CObject;->ros:LSprites/CRSpr;

    iget p1, p1, LSprites/CRSpr;->rsEffect:I

    iput p1, p7, LSprites/CSprite;->sprEffect:I

    .line 232
    iget-object p1, p9, LObjects/CObject;->ros:LSprites/CRSpr;

    iget p1, p1, LSprites/CRSpr;->rsEffectParam:I

    iput p1, p7, LSprites/CSprite;->sprEffectParam:I

    .line 233
    iget-object p1, p9, LObjects/CObject;->ros:LSprites/CRSpr;

    iget p1, p1, LSprites/CRSpr;->rsEffectShader:I

    iput p1, p7, LSprites/CSprite;->sprEffectShader:I

    goto :goto_0

    :cond_1
    const/high16 p1, 0x10000000

    .line 237
    iput p1, p7, LSprites/CSprite;->sprEffect:I

    const/4 p1, 0x0

    .line 238
    iput p1, p7, LSprites/CSprite;->sprEffectParam:I

    const/4 p1, -0x1

    .line 239
    iput p1, p7, LSprites/CSprite;->sprEffectShader:I

    :goto_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 241
    iput p1, p7, LSprites/CSprite;->sprScaleY:F

    iput p1, p7, LSprites/CSprite;->sprScaleX:F

    const/4 p1, 0x0

    .line 242
    iput p1, p7, LSprites/CSprite;->sprAngle:F

    .line 254
    invoke-virtual {p0, p7}, LSprites/CSpriteGen;->sortLastSprite(LSprites/CSprite;)V

    return-object p7
.end method

.method public addSprite(IISSIIILObjects/CObject;)LSprites/CSprite;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "xSpr",
            "ySpr",
            "iSpr",
            "wLayer",
            "nZOrder",
            "backSpr",
            "sFlags",
            "extraInfo"
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, LSprites/CSpriteGen;->winAllocSprite()LSprites/CSprite;

    move-result-object p6

    .line 156
    iget-object v0, p0, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    iput-object v0, p6, LSprites/CSprite;->bank:LBanks/CImageBank;

    or-int/lit8 v0, p7, 0x40

    .line 157
    iput v0, p6, LSprites/CSprite;->sprFlags:I

    .line 158
    iget v0, p6, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v0, v0, -0x7021

    iput v0, p6, LSprites/CSprite;->sprFlags:I

    mul-int/lit8 p4, p4, 0x2

    int-to-short p4, p4

    .line 160
    iput-short p4, p6, LSprites/CSprite;->sprLayer:S

    const/high16 p4, 0x80000

    and-int/2addr p4, p7

    if-nez p4, :cond_0

    .line 162
    iget-short p4, p6, LSprites/CSprite;->sprLayer:S

    add-int/lit8 p4, p4, 0x1

    int-to-short p4, p4

    iput-short p4, p6, LSprites/CSprite;->sprLayer:S

    .line 164
    :cond_0
    iput p5, p6, LSprites/CSprite;->sprZOrder:I

    .line 165
    iput p1, p6, LSprites/CSprite;->sprXnew:I

    iput p1, p6, LSprites/CSprite;->sprX:I

    .line 166
    iput p2, p6, LSprites/CSprite;->sprYnew:I

    iput p2, p6, LSprites/CSprite;->sprY:I

    .line 167
    iput-short p3, p6, LSprites/CSprite;->sprImgNew:S

    iput-short p3, p6, LSprites/CSprite;->sprImg:S

    .line 168
    iput-object p8, p6, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    const/high16 p1, 0x10000000

    .line 169
    iput p1, p6, LSprites/CSprite;->sprEffect:I

    const/4 p1, 0x0

    .line 170
    iput p1, p6, LSprites/CSprite;->sprEffectParam:I

    const/4 p1, -0x1

    .line 171
    iput p1, p6, LSprites/CSprite;->sprEffectShader:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 172
    iput p1, p6, LSprites/CSprite;->sprScaleY:F

    iput p1, p6, LSprites/CSprite;->sprScaleX:F

    const/4 p1, 0x0

    .line 173
    iput p1, p6, LSprites/CSprite;->sprAngle:F

    .line 185
    invoke-virtual {p6}, LSprites/CSprite;->updateBoundingBox()V

    .line 188
    iget p1, p6, LSprites/CSprite;->sprX1new:I

    iput p1, p6, LSprites/CSprite;->sprX1:I

    .line 189
    iget p1, p6, LSprites/CSprite;->sprY1new:I

    iput p1, p6, LSprites/CSprite;->sprY1:I

    .line 190
    iget p1, p6, LSprites/CSprite;->sprX2new:I

    iput p1, p6, LSprites/CSprite;->sprX2:I

    .line 191
    iget p1, p6, LSprites/CSprite;->sprY2new:I

    iput p1, p6, LSprites/CSprite;->sprY2:I

    .line 197
    invoke-virtual {p0, p6}, LSprites/CSpriteGen;->sortLastSprite(LSprites/CSprite;)V

    return-object p6
.end method

.method public delSprite(LSprites/CSprite;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ptSprToDel"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 1160
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p1, LSprites/CSprite;->sprFlags:I

    .line 1161
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 v0, v0, 0x60

    iput v0, p1, LSprites/CSprite;->sprFlags:I

    .line 1162
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_0

    iget v0, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    .line 1164
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v0, v0, -0x9

    iput v0, p1, LSprites/CSprite;->sprFlags:I

    :cond_0
    return-void
.end method

.method public delSpriteFast(LSprites/CSprite;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ptSpr"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1173
    invoke-virtual {p0, p1, v0}, LSprites/CSpriteGen;->killSprite(LSprites/CSprite;Z)V

    return-void
.end method

.method public getFirstSprite(II)LSprites/CSprite;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "dwFlags"
        }
    .end annotation

    .line 872
    iget-object v0, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    const/4 v1, -0x1

    if-eq p1, v1, :cond_0

    mul-int/lit8 p1, p1, 0x2

    and-int/lit8 p2, p2, 0x1

    if-nez p2, :cond_0

    add-int/lit8 p1, p1, 0x1

    :cond_0
    :goto_0
    if-eqz v0, :cond_3

    if-eq p1, v1, :cond_3

    .line 886
    iget-short p2, v0, LSprites/CSprite;->sprLayer:S

    if-ne p2, p1, :cond_1

    goto :goto_1

    .line 892
    :cond_1
    iget-short p2, v0, LSprites/CSprite;->sprLayer:S

    if-le p2, p1, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    .line 898
    :cond_2
    iget-object v0, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method public getLastSprite(II)LSprites/CSprite;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "dwFlags"
        }
    .end annotation

    .line 1506
    iget-object v0, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    const/4 v1, -0x1

    if-eq p1, v1, :cond_0

    mul-int/lit8 p1, p1, 0x2

    and-int/lit8 p2, p2, 0x1

    if-nez p2, :cond_0

    add-int/lit8 p1, p1, 0x1

    :cond_0
    :goto_0
    if-eqz v0, :cond_3

    if-eq p1, v1, :cond_3

    .line 1520
    iget-short p2, v0, LSprites/CSprite;->sprLayer:S

    if-ne p2, p1, :cond_1

    goto :goto_1

    .line 1526
    :cond_1
    iget-short p2, v0, LSprites/CSprite;->sprLayer:S

    if-ge p2, p1, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    .line 1532
    :cond_2
    iget-object v0, v0, LSprites/CSprite;->objPrev:LSprites/CSprite;

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method public getNextSprite(LSprites/CSprite;I)LSprites/CSprite;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pSpr",
            "dwFlags"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 905
    iget-short v1, p1, LSprites/CSprite;->sprLayer:S

    and-int/lit8 v2, p2, 0x1

    const/high16 v3, 0x80000

    if-eqz v2, :cond_2

    .line 909
    :cond_0
    iget-object p1, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-eqz p1, :cond_4

    .line 911
    iget v2, p1, LSprites/CSprite;->sprFlags:I

    and-int/2addr v2, v3

    if-nez v2, :cond_1

    and-int/lit8 v2, p2, 0x2

    if-eqz v2, :cond_0

    :goto_0
    move-object p1, v0

    goto :goto_1

    :cond_1
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_4

    .line 923
    iget-short p2, p1, LSprites/CSprite;->sprLayer:S

    if-eq p2, v1, :cond_4

    goto :goto_0

    .line 934
    :cond_2
    iget-object p1, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-eqz p1, :cond_4

    .line 936
    iget v2, p1, LSprites/CSprite;->sprFlags:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_3

    and-int/lit8 v2, p2, 0x2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_3
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_4

    .line 948
    iget-short p2, p1, LSprites/CSprite;->sprLayer:S

    if-eq p2, v1, :cond_4

    goto :goto_0

    :cond_4
    :goto_1
    return-object p1
.end method

.method public getPrevSprite(LSprites/CSprite;I)LSprites/CSprite;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pSpr",
            "dwFlags"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 964
    iget-short v1, p1, LSprites/CSprite;->sprLayer:S

    and-int/lit8 v2, p2, 0x1

    const/high16 v3, 0x80000

    if-eqz v2, :cond_2

    .line 968
    :cond_0
    iget-object p1, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-eqz p1, :cond_4

    .line 970
    iget v2, p1, LSprites/CSprite;->sprFlags:I

    and-int/2addr v2, v3

    if-nez v2, :cond_1

    and-int/lit8 v2, p2, 0x2

    if-eqz v2, :cond_0

    :goto_0
    move-object p1, v0

    goto :goto_1

    :cond_1
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_4

    .line 982
    iget-short p2, p1, LSprites/CSprite;->sprLayer:S

    if-eq p2, v1, :cond_4

    goto :goto_0

    .line 992
    :cond_2
    iget-object p1, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-eqz p1, :cond_4

    .line 994
    iget v2, p1, LSprites/CSprite;->sprFlags:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_3

    and-int/lit8 v2, p2, 0x2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_3
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_4

    .line 1006
    iget-short p2, p1, LSprites/CSprite;->sprLayer:S

    if-eq p2, v1, :cond_4

    goto :goto_0

    :cond_4
    :goto_1
    return-object p1
.end method

.method public getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "newImg",
            "nFlags",
            "newAngle",
            "newScaleX",
            "newScaleY"
        }
    .end annotation

    move-object v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 1230
    iget v2, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v2, v2, 0x2000

    if-nez v2, :cond_2

    const/4 v2, -0x1

    move v3, p2

    if-ne v3, v2, :cond_0

    .line 1235
    iget-short v0, v0, LSprites/CSprite;->sprImg:S

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eq v0, v2, :cond_3

    move-object v2, p0

    .line 1239
    iget-object v3, v2, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    invoke-virtual {v3, v0}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1241
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result v6

    move v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    invoke-virtual/range {v4 .. v10}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v0

    return-object v0

    :cond_1
    return-object v1

    :cond_2
    move-object v2, p0

    .line 1248
    iget-object v0, v0, LSprites/CSprite;->sprRout:LSprites/IDrawable;

    invoke-interface {v0}, LSprites/IDrawable;->spriteGetMask()LSprites/CMask;

    move-result-object v0

    return-object v0

    :cond_3
    move-object v2, p0

    return-object v1
.end method

.method public isSpriteAfter(LSprites/CSprite;LSprites/CSprite;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pSpr",
            "pSprDest"
        }
    .end annotation

    .line 858
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    iget-short v1, p2, LSprites/CSprite;->sprLayer:S

    const/4 v2, 0x1

    if-le v0, v1, :cond_0

    return v2

    .line 861
    :cond_0
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    iget-short v1, p2, LSprites/CSprite;->sprLayer:S

    const/4 v3, 0x0

    if-ge v0, v1, :cond_1

    return v3

    .line 864
    :cond_1
    iget p1, p1, LSprites/CSprite;->sprZOrder:I

    iget p2, p2, LSprites/CSprite;->sprZOrder:I

    if-le p1, p2, :cond_2

    return v2

    :cond_2
    return v3
.end method

.method public isSpriteBefore(LSprites/CSprite;LSprites/CSprite;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pSpr",
            "pSprDest"
        }
    .end annotation

    .line 845
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    iget-short v1, p2, LSprites/CSprite;->sprLayer:S

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    return v2

    .line 848
    :cond_0
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    iget-short v1, p2, LSprites/CSprite;->sprLayer:S

    const/4 v3, 0x0

    if-le v0, v1, :cond_1

    return v3

    .line 851
    :cond_1
    iget p1, p1, LSprites/CSprite;->sprZOrder:I

    iget p2, p2, LSprites/CSprite;->sprZOrder:I

    if-ge p1, p2, :cond_2

    return v2

    :cond_2
    return v3
.end method

.method public killSprite(LSprites/CSprite;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ptSprToKill",
            "bFast"
        }
    .end annotation

    .line 1139
    invoke-virtual {p1}, LSprites/CSprite;->killSpriteZone()V

    if-nez p2, :cond_0

    .line 1143
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p2, p2, 0x2000

    if-eqz p2, :cond_0

    .line 1144
    iget-object p2, p1, LSprites/CSprite;->sprRout:LSprites/IDrawable;

    invoke-interface {p2, p1}, LSprites/IDrawable;->spriteKill(LSprites/CSprite;)V

    .line 1148
    :cond_0
    invoke-virtual {p0, p1}, LSprites/CSpriteGen;->winFreeSprite(LSprites/CSprite;)V

    return-void
.end method

.method public modifOwnerDrawSprite(LSprites/CSprite;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "ptSprModif",
            "x1",
            "y1",
            "x2",
            "y2"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 382
    iput p2, p1, LSprites/CSprite;->sprX1new:I

    .line 383
    iput p3, p1, LSprites/CSprite;->sprY1new:I

    .line 384
    iput p4, p1, LSprites/CSprite;->sprX2new:I

    .line 385
    iput p5, p1, LSprites/CSprite;->sprY2new:I

    .line 388
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 p2, p2, 0x40

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    :cond_0
    return-void
.end method

.method public modifSprite(LSprites/CSprite;IIS)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10,
            0x10
        }
        names = {
            "ptSpr",
            "xSpr",
            "ySpr",
            "iSpr"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 266
    iget v0, p1, LSprites/CSprite;->sprXnew:I

    if-ne v0, p2, :cond_1

    :cond_0
    iget v0, p1, LSprites/CSprite;->sprYnew:I

    if-ne v0, p3, :cond_1

    iget-short v0, p1, LSprites/CSprite;->sprImgNew:S

    if-eq v0, p4, :cond_2

    .line 276
    :cond_1
    iput p2, p1, LSprites/CSprite;->sprXnew:I

    .line 277
    iput p3, p1, LSprites/CSprite;->sprYnew:I

    .line 278
    iput-short p4, p1, LSprites/CSprite;->sprImgNew:S

    .line 281
    invoke-virtual {p1}, LSprites/CSprite;->updateBoundingBox()V

    .line 284
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 p2, p2, 0x40

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    :cond_2
    return-void
.end method

.method public modifSpriteEffect(LSprites/CSprite;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10,
            0x10
        }
        names = {
            "ptSpr",
            "effect",
            "effectParam",
            "effectShader"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 364
    iput p2, p1, LSprites/CSprite;->sprEffect:I

    .line 365
    iput p3, p1, LSprites/CSprite;->sprEffectParam:I

    .line 366
    iput p4, p1, LSprites/CSprite;->sprEffectShader:I

    .line 369
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 p2, p2, 0x40

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    :cond_0
    return-void
.end method

.method public modifSpriteEx(LSprites/CSprite;IISFFZFZ)V
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x0,
            0x10
        }
        names = {
            "ptSpr",
            "xSpr",
            "ySpr",
            "iSpr",
            "fScaleX",
            "fScaleY",
            "bResample",
            "nAngle",
            "bAntiA"
        }
    .end annotation

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p9

    if-nez v0, :cond_0

    return-void

    .line 295
    :cond_0
    iget v8, v0, LSprites/CSprite;->sprFlags:I

    const/high16 v9, 0x100000

    and-int/2addr v8, v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v8, :cond_1

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    .line 296
    :goto_0
    iget v12, v0, LSprites/CSprite;->sprFlags:I

    const/high16 v13, 0x200000

    and-int/2addr v12, v13

    if-eqz v12, :cond_2

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    :goto_1
    const/high16 v11, 0x43b40000    # 360.0f

    rem-float v12, p8, v11

    const/4 v14, 0x0

    cmpg-float v15, v12, v14

    if-gez v15, :cond_3

    add-float/2addr v12, v11

    .line 311
    :cond_3
    iget v11, v0, LSprites/CSprite;->sprXnew:I

    if-ne v11, v1, :cond_4

    iget v11, v0, LSprites/CSprite;->sprYnew:I

    if-ne v11, v2, :cond_4

    iget-short v11, v0, LSprites/CSprite;->sprImgNew:S

    if-ne v11, v3, :cond_4

    iget v11, v0, LSprites/CSprite;->sprScaleX:F

    cmpl-float v11, v11, v4

    if-nez v11, :cond_4

    iget v11, v0, LSprites/CSprite;->sprScaleY:F

    cmpl-float v11, v11, v5

    if-nez v11, :cond_4

    iget v11, v0, LSprites/CSprite;->sprAngle:F

    cmpl-float v11, v11, v12

    if-nez v11, :cond_4

    if-ne v6, v8, :cond_4

    if-eq v10, v7, :cond_9

    .line 324
    :cond_4
    iput v1, v0, LSprites/CSprite;->sprXnew:I

    .line 325
    iput v2, v0, LSprites/CSprite;->sprYnew:I

    .line 326
    iput-short v3, v0, LSprites/CSprite;->sprImgNew:S

    .line 328
    iput v4, v0, LSprites/CSprite;->sprScaleX:F

    .line 329
    iget v1, v0, LSprites/CSprite;->sprScaleX:F

    cmpg-float v1, v1, v14

    if-gez v1, :cond_5

    .line 330
    iput v14, v0, LSprites/CSprite;->sprScaleX:F

    .line 331
    :cond_5
    iput v5, v0, LSprites/CSprite;->sprScaleY:F

    .line 332
    iget v1, v0, LSprites/CSprite;->sprScaleY:F

    cmpg-float v1, v1, v14

    if-gez v1, :cond_6

    .line 333
    iput v14, v0, LSprites/CSprite;->sprScaleY:F

    .line 334
    :cond_6
    iput v12, v0, LSprites/CSprite;->sprAngle:F

    .line 335
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    const v2, -0x300001

    and-int/2addr v1, v2

    iput v1, v0, LSprites/CSprite;->sprFlags:I

    if-eqz v6, :cond_7

    .line 337
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    or-int/2addr v1, v9

    iput v1, v0, LSprites/CSprite;->sprFlags:I

    :cond_7
    if-eqz v7, :cond_8

    .line 340
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    or-int/2addr v1, v13

    iput v1, v0, LSprites/CSprite;->sprFlags:I

    .line 344
    :cond_8
    invoke-virtual/range {p1 .. p1}, LSprites/CSprite;->updateBoundingBox()V

    .line 347
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    or-int/lit8 v1, v1, 0x40

    iput v1, v0, LSprites/CSprite;->sprFlags:I

    :cond_9
    return-void
.end method

.method public moveSpriteAfter(LSprites/CSprite;LSprites/CSprite;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pSprToMove",
            "pSprDest"
        }
    .end annotation

    .line 819
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    iget-short v1, p2, LSprites/CSprite;->sprLayer:S

    if-ne v0, v1, :cond_3

    .line 820
    iget-object v0, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    :goto_0
    if-eqz v0, :cond_0

    if-eq v0, p2, :cond_0

    .line 822
    iget-object v0, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_3

    .line 829
    :cond_1
    iget-object v0, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-nez v0, :cond_2

    goto :goto_1

    .line 833
    :cond_2
    invoke-virtual {p0, p1, v0}, LSprites/CSpriteGen;->swapSprites(LSprites/CSprite;LSprites/CSprite;)V

    if-ne v0, p2, :cond_1

    .line 837
    :goto_1
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p2, p2, 0x80

    if-nez p2, :cond_3

    const/4 p2, 0x1

    const/4 v0, 0x0

    .line 838
    invoke-virtual {p0, p1, p2, v0}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    :cond_3
    return-void
.end method

.method public moveSpriteBefore(LSprites/CSprite;LSprites/CSprite;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pSprToMove",
            "pSprDest"
        }
    .end annotation

    .line 791
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    iget-short v1, p2, LSprites/CSprite;->sprLayer:S

    if-ne v0, v1, :cond_3

    .line 792
    iget-object v0, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    :goto_0
    if-eqz v0, :cond_0

    if-eq v0, p2, :cond_0

    .line 794
    iget-object v0, v0, LSprites/CSprite;->objPrev:LSprites/CSprite;

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_3

    .line 801
    :cond_1
    iget-object v0, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-nez v0, :cond_2

    goto :goto_1

    .line 806
    :cond_2
    invoke-virtual {p0, p1, v0}, LSprites/CSpriteGen;->swapSprites(LSprites/CSprite;LSprites/CSprite;)V

    if-ne v0, p2, :cond_1

    .line 811
    :goto_1
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p2, p2, 0x80

    if-nez p2, :cond_3

    const/4 p2, 0x1

    const/4 v0, 0x0

    .line 812
    invoke-virtual {p0, p1, p2, v0}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    :cond_3
    return-void
.end method

.method public moveSpriteToBack(LSprites/CSprite;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pSpr"
        }
    .end annotation

    .line 765
    iget-object v0, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    if-eqz v0, :cond_3

    .line 766
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    .line 770
    :goto_0
    iget-object v1, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    if-eq p1, v1, :cond_2

    .line 771
    iget-object v1, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-nez v1, :cond_0

    goto :goto_1

    .line 776
    :cond_0
    iget-short v2, v1, LSprites/CSprite;->sprLayer:S

    if-ge v2, v0, :cond_1

    goto :goto_1

    .line 780
    :cond_1
    invoke-virtual {p0, v1, p1}, LSprites/CSpriteGen;->swapSprites(LSprites/CSprite;LSprites/CSprite;)V

    goto :goto_0

    .line 784
    :cond_2
    :goto_1
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 785
    invoke-virtual {p0, p1, v0, v1}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    :cond_3
    return-void
.end method

.method public moveSpriteToFront(LSprites/CSprite;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pSpr"
        }
    .end annotation

    .line 740
    iget-object v0, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    if-eqz v0, :cond_3

    .line 741
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    .line 744
    :goto_0
    iget-object v1, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    if-eq p1, v1, :cond_2

    .line 745
    iget-object v1, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-nez v1, :cond_0

    goto :goto_1

    .line 750
    :cond_0
    iget-short v2, v1, LSprites/CSprite;->sprLayer:S

    if-le v2, v0, :cond_1

    goto :goto_1

    .line 754
    :cond_1
    invoke-virtual {p0, p1, v1}, LSprites/CSpriteGen;->swapSprites(LSprites/CSprite;LSprites/CSprite;)V

    goto :goto_0

    .line 758
    :cond_2
    :goto_1
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 759
    invoke-virtual {p0, p1, v0, v1}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    :cond_3
    return-void
.end method

.method public pasteSpriteEffect(SIIIIII)V
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "iNum",
            "iX",
            "iY",
            "flags",
            "effect",
            "effectParam",
            "effectShader"
        }
    .end annotation

    move-object v0, p0

    move/from16 v1, p7

    .line 1327
    iget-object v2, v0, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    move v3, p1

    invoke-virtual {v2, p1}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v4

    if-nez v4, :cond_0

    goto :goto_4

    :cond_0
    const/4 v2, 0x1

    and-int/lit8 v3, p4, 0x1

    if-eqz v3, :cond_1

    .line 1334
    invoke-virtual {v4}, LBanks/CImage;->getXSpot()I

    move-result v5

    sub-int v5, p2, v5

    move v6, v5

    goto :goto_0

    :cond_1
    move v6, p2

    :goto_0
    if-eqz v3, :cond_2

    .line 1339
    invoke-virtual {v4}, LBanks/CImage;->getYSpot()I

    move-result v3

    sub-int v3, p3, v3

    move v7, v3

    goto :goto_1

    :cond_2
    move/from16 v7, p3

    :goto_1
    const/4 v12, -0x1

    if-eq v1, v12, :cond_3

    .line 1346
    sget-object v3, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v3, v1}, LOpenGL/GLRenderer;->setEffectShader(I)V

    .line 1347
    sget-object v3, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v4}, LBanks/CImage;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const-string v8, "fPixelWidth"

    invoke-virtual {v3, v8, v5}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    .line 1348
    sget-object v3, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v4}, LBanks/CImage;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const-string v8, "fPixelHeight"

    invoke-virtual {v3, v8, v5}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    goto :goto_2

    .line 1351
    :cond_3
    sget-object v3, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v3}, LOpenGL/GLRenderer;->removeEffectShader()V

    .line 1353
    :goto_2
    sget-object v3, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v5, v5, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v5, v5, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v5, v5, 0x1000

    if-eqz v5, :cond_4

    const/4 v5, 0x1

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_3
    const/4 v8, -0x1

    const/4 v9, -0x1

    move/from16 v10, p5

    move/from16 v11, p6

    invoke-virtual/range {v3 .. v11}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    if-eq v1, v12, :cond_5

    .line 1356
    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v1}, LOpenGL/GLRenderer;->removeEffectShader()V

    :cond_5
    :goto_4
    return-void
.end method

.method public setSpriteAngle(LSprites/CSprite;FZ)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "nAngle",
            "bAntiA"
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 515
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    const/high16 v1, 0x200000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/high16 v2, 0x43b40000    # 360.0f

    rem-float/2addr p2, v2

    const/4 v3, 0x0

    cmpg-float v3, p2, v3

    if-gez v3, :cond_1

    add-float/2addr p2, v2

    .line 520
    :cond_1
    iget v2, p1, LSprites/CSprite;->sprAngle:F

    cmpl-float v2, v2, p2

    if-nez v2, :cond_2

    if-eq v0, p3, :cond_4

    .line 521
    :cond_2
    iput p2, p1, LSprites/CSprite;->sprAngle:F

    .line 522
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    const v0, -0x200001

    and-int/2addr p2, v0

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    if-eqz p3, :cond_3

    .line 524
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/2addr p2, v1

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    .line 526
    :cond_3
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 p2, p2, 0x40

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    .line 528
    invoke-virtual {p1}, LSprites/CSprite;->updateBoundingBox()V

    :cond_4
    return-void
.end method

.method public setSpriteLayer(LSprites/CSprite;I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "nLayer"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    mul-int/lit8 p2, p2, 0x2

    .line 402
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    const/high16 v1, 0x80000

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    add-int/lit8 p2, p2, 0x1

    .line 408
    :cond_1
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    int-to-short v1, p2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_a

    .line 409
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    .line 410
    iput-short v1, p1, LSprites/CSprite;->sprLayer:S

    if-ge v0, p2, :cond_4

    .line 413
    iget-object p2, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    if-eqz p2, :cond_7

    .line 416
    :goto_0
    iget-object p2, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    if-eq p1, p2, :cond_7

    .line 417
    iget-object p2, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-nez p2, :cond_2

    goto :goto_2

    .line 421
    :cond_2
    iget-short v0, p2, LSprites/CSprite;->sprLayer:S

    if-le v0, v1, :cond_3

    goto :goto_2

    .line 425
    :cond_3
    iget v0, p1, LSprites/CSprite;->sprZOrder:I

    .line 426
    iget v3, p2, LSprites/CSprite;->sprZOrder:I

    .line 428
    invoke-virtual {p0, p1, p2}, LSprites/CSpriteGen;->swapSprites(LSprites/CSprite;LSprites/CSprite;)V

    .line 431
    iput v0, p1, LSprites/CSprite;->sprZOrder:I

    .line 432
    iput v3, p2, LSprites/CSprite;->sprZOrder:I

    goto :goto_0

    .line 436
    :cond_4
    iget-object p2, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    if-eqz p2, :cond_7

    .line 439
    :goto_1
    iget-object p2, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    if-eq p1, p2, :cond_7

    .line 440
    iget-object p2, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-nez p2, :cond_5

    goto :goto_2

    .line 444
    :cond_5
    iget-short v0, p2, LSprites/CSprite;->sprLayer:S

    if-gt v0, v1, :cond_6

    goto :goto_2

    .line 448
    :cond_6
    iget v0, p1, LSprites/CSprite;->sprZOrder:I

    .line 449
    iget v3, p2, LSprites/CSprite;->sprZOrder:I

    .line 451
    invoke-virtual {p0, p2, p1}, LSprites/CSpriteGen;->swapSprites(LSprites/CSprite;LSprites/CSprite;)V

    .line 454
    iput v0, p1, LSprites/CSprite;->sprZOrder:I

    .line 455
    iput v3, p2, LSprites/CSprite;->sprZOrder:I

    goto :goto_1

    .line 462
    :cond_7
    :goto_2
    iget-object p2, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-eqz p2, :cond_9

    .line 463
    iget-short v0, p2, LSprites/CSprite;->sprLayer:S

    iget-short v1, p1, LSprites/CSprite;->sprLayer:S

    if-eq v0, v1, :cond_8

    goto :goto_3

    .line 466
    :cond_8
    iget p2, p2, LSprites/CSprite;->sprZOrder:I

    add-int/2addr p2, v2

    iput p2, p1, LSprites/CSprite;->sprZOrder:I

    goto :goto_4

    .line 464
    :cond_9
    :goto_3
    iput v2, p1, LSprites/CSprite;->sprZOrder:I

    .line 470
    :cond_a
    :goto_4
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 p2, p2, 0x40

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    .line 473
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p2, p2, 0x80

    if-nez p2, :cond_b

    const/4 p2, 0x0

    .line 474
    invoke-virtual {p0, p1, v2, p2}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    :cond_b
    return-void
.end method

.method public setSpriteScale(LSprites/CSprite;FFZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "fScaleX",
            "fScaleY",
            "bResample"
        }
    .end annotation

    if-eqz p1, :cond_5

    const/4 v0, 0x0

    cmpg-float v1, p2, v0

    if-gez v1, :cond_0

    const/4 p2, 0x0

    :cond_0
    cmpg-float v1, p3, v0

    if-gez v1, :cond_1

    const/4 p3, 0x0

    .line 492
    :cond_1
    iget v0, p1, LSprites/CSprite;->sprFlags:I

    const/high16 v1, 0x100000

    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 494
    :goto_0
    iget v2, p1, LSprites/CSprite;->sprScaleX:F

    cmpl-float v2, v2, p2

    if-nez v2, :cond_3

    iget v2, p1, LSprites/CSprite;->sprScaleY:F

    cmpl-float v2, v2, p3

    if-nez v2, :cond_3

    if-eq p4, v0, :cond_5

    .line 496
    :cond_3
    iput p2, p1, LSprites/CSprite;->sprScaleX:F

    .line 497
    iput p3, p1, LSprites/CSprite;->sprScaleY:F

    .line 498
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 p2, p2, 0x40

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    .line 499
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    const p3, -0x100001

    and-int/2addr p2, p3

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    if-eqz p4, :cond_4

    .line 501
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/2addr p2, v1

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    .line 504
    :cond_4
    invoke-virtual {p1}, LSprites/CSprite;->updateBoundingBox()V

    :cond_5
    return-void
.end method

.method public showSprite(LSprites/CSprite;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "showFlag"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 1026
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p2, p2, -0x91

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    .line 1027
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit8 p2, p2, 0x8

    if-eqz p2, :cond_1

    .line 1028
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit8 p2, p2, 0x40

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    goto :goto_0

    .line 1034
    :cond_0
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p2, p2, 0x80

    if-nez p2, :cond_1

    .line 1038
    iget p2, p1, LSprites/CSprite;->sprFlags:I

    or-int/lit16 p2, p2, 0x80

    iput p2, p1, LSprites/CSprite;->sprFlags:I

    :cond_1
    :goto_0
    return-void
.end method

.method public sortLastSprite(LSprites/CSprite;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ptSprOrg"
        }
    .end annotation

    .line 553
    iget-short v0, p1, LSprites/CSprite;->sprLayer:S

    .line 554
    iget-object v1, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    :goto_0
    if-eqz v1, :cond_3

    .line 556
    iget-short v2, v1, LSprites/CSprite;->sprLayer:S

    if-lt v0, v2, :cond_0

    goto :goto_3

    .line 563
    :cond_0
    iget-object v2, v1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-nez v2, :cond_1

    .line 565
    iput-object p1, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    goto :goto_1

    .line 567
    :cond_1
    iput-object p1, v2, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 569
    :goto_1
    iget-object v2, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-nez v2, :cond_2

    .line 571
    iput-object v1, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    goto :goto_2

    .line 573
    :cond_2
    iput-object v1, v2, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 575
    :goto_2
    iget-object v2, v1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    iput-object v2, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 576
    iput-object p1, v1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 578
    iget-object v2, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    iput-object v2, v1, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 579
    iput-object v1, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 582
    iget-object v1, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    goto :goto_0

    :cond_3
    :goto_3
    if-eqz v1, :cond_7

    .line 586
    iget-short v2, v1, LSprites/CSprite;->sprLayer:S

    if-ne v0, v2, :cond_7

    .line 587
    iget v2, p1, LSprites/CSprite;->sprZOrder:I

    :goto_4
    if-eqz v1, :cond_7

    .line 589
    iget-short v3, v1, LSprites/CSprite;->sprLayer:S

    if-ne v0, v3, :cond_7

    .line 590
    iget v3, v1, LSprites/CSprite;->sprZOrder:I

    if-lt v2, v3, :cond_4

    goto :goto_7

    .line 597
    :cond_4
    iget-object v3, v1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-nez v3, :cond_5

    .line 599
    iput-object p1, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    goto :goto_5

    .line 601
    :cond_5
    iput-object p1, v3, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 603
    :goto_5
    iget-object v3, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-nez v3, :cond_6

    .line 605
    iput-object v1, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    goto :goto_6

    .line 607
    :cond_6
    iput-object v1, v3, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 609
    :goto_6
    iget-object v3, v1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    iput-object v3, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 610
    iput-object p1, v1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 612
    iget-object v3, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    iput-object v3, v1, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 613
    iput-object v1, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 616
    iget-object v1, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    goto :goto_4

    :cond_7
    :goto_7
    return-void
.end method

.method public spriteClear()V
    .locals 3

    .line 115
    iget-object v0, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    :goto_0
    if-eqz v0, :cond_2

    .line 118
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_0

    .line 120
    invoke-virtual {v0}, LSprites/CSprite;->killSpriteZone()V

    .line 121
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, LSprites/CSprite;->sprFlags:I

    .line 122
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    or-int/lit16 v1, v1, 0x80

    iput v1, v0, LSprites/CSprite;->sprFlags:I

    .line 125
    :cond_0
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_1

    .line 127
    iget-object v1, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    const/4 v2, 0x0

    .line 128
    invoke-virtual {p0, v0, v2}, LSprites/CSpriteGen;->killSprite(LSprites/CSprite;Z)V

    move-object v0, v1

    goto :goto_0

    .line 134
    :cond_1
    iget-object v0, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    goto :goto_0

    :cond_2
    return-void
.end method

.method public spriteCol_TestPoint(LSprites/CSprite;SIII)LSprites/CSprite;
    .locals 20
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "firstSpr",
            "nLayer",
            "xp",
            "yp",
            "dwFlags"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v10, p3

    move/from16 v11, p4

    if-nez v0, :cond_0

    .line 1588
    iget-object v0, v9, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    goto :goto_0

    .line 1590
    :cond_0
    iget-object v0, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    :goto_0
    const/4 v2, -0x1

    const/4 v13, 0x1

    if-ne v1, v2, :cond_1

    const/4 v14, 0x1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    :goto_1
    and-int/lit8 v3, p5, 0x4

    if-eqz v3, :cond_2

    const/4 v15, 0x1

    goto :goto_2

    :cond_2
    const/4 v15, 0x0

    :goto_2
    and-int/lit8 v16, p5, 0x8

    if-eqz v16, :cond_4

    if-eq v1, v2, :cond_3

    mul-int/lit8 v1, v1, 0x2

    int-to-short v1, v1

    :cond_3
    move-object v8, v0

    move v7, v1

    const/4 v5, 0x0

    goto :goto_3

    :cond_4
    if-eq v1, v2, :cond_5

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v13

    int-to-short v1, v1

    :cond_5
    move-object v8, v0

    move v7, v1

    const/4 v5, 0x1

    :goto_3
    if-eqz v8, :cond_11

    if-nez v14, :cond_7

    .line 1614
    iget-short v0, v8, LSprites/CSprite;->sprLayer:S

    if-ge v0, v7, :cond_6

    goto :goto_4

    .line 1617
    :cond_6
    iget-short v0, v8, LSprites/CSprite;->sprLayer:S

    if-le v0, v7, :cond_9

    goto/16 :goto_8

    .line 1620
    :cond_7
    iget-short v0, v8, LSprites/CSprite;->sprLayer:S

    and-int/2addr v0, v13

    if-eq v0, v5, :cond_9

    :cond_8
    :goto_4
    move/from16 v19, v5

    move/from16 v17, v7

    move-object v9, v8

    goto/16 :goto_7

    :cond_9
    if-nez v15, :cond_a

    .line 1625
    iget v0, v8, LSprites/CSprite;->sprFlags:I

    and-int/2addr v0, v13

    if-eqz v0, :cond_8

    .line 1626
    :cond_a
    iget v0, v8, LSprites/CSprite;->sprX1:I

    if-lt v10, v0, :cond_8

    iget v0, v8, LSprites/CSprite;->sprX2:I

    if-ge v10, v0, :cond_8

    iget v0, v8, LSprites/CSprite;->sprY1:I

    if-lt v11, v0, :cond_8

    iget v0, v8, LSprites/CSprite;->sprY2:I

    if-ge v11, v0, :cond_8

    .line 1628
    iget v0, v8, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v0, v0, 0x20

    if-nez v0, :cond_8

    if-eqz v16, :cond_c

    .line 1638
    iget v0, v8, LSprites/CSprite;->sprFlags:I

    const/high16 v1, 0x20000

    and-int/2addr v0, v1

    if-eqz v0, :cond_c

    and-int/lit8 v0, p5, 0x1

    if-eqz v0, :cond_b

    goto :goto_4

    :cond_b
    const/4 v3, 0x1

    goto :goto_5

    :cond_c
    const/4 v3, 0x0

    .line 1650
    :goto_5
    iget-short v0, v9, LSprites/CSpriteGen;->colMode:S

    if-eqz v0, :cond_f

    iget v0, v8, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_d

    goto :goto_6

    :cond_d
    const/4 v2, -0x1

    .line 1656
    iget v4, v8, LSprites/CSprite;->sprAngle:F

    iget v0, v8, LSprites/CSprite;->sprScaleX:F

    float-to-double v0, v0

    iget v6, v8, LSprites/CSprite;->sprScaleY:F

    float-to-double v12, v6

    move-wide/from16 v17, v0

    move-object/from16 v0, p0

    move-object v1, v8

    move/from16 v19, v5

    move-wide/from16 v5, v17

    move/from16 v17, v7

    move-object v9, v8

    move-wide v7, v12

    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v0

    if-nez v0, :cond_e

    return-object v9

    .line 1662
    :cond_e
    iget v1, v9, LSprites/CSprite;->sprY1:I

    sub-int v1, v11, v1

    if-ltz v1, :cond_10

    .line 1663
    invoke-virtual {v0}, LSprites/CMask;->getHeight()I

    move-result v2

    if-ge v1, v2, :cond_10

    .line 1664
    invoke-virtual {v0}, LSprites/CMask;->getLineWidth()I

    move-result v2

    mul-int v1, v1, v2

    .line 1665
    iget v2, v9, LSprites/CSprite;->sprX1:I

    sub-int v2, v10, v2

    if-ltz v2, :cond_10

    .line 1666
    invoke-virtual {v0}, LSprites/CMask;->getWidth()I

    move-result v3

    if-ge v2, v3, :cond_10

    .line 1667
    div-int/lit8 v3, v2, 0x10

    add-int/2addr v1, v3

    const v3, 0x8000

    and-int/lit8 v2, v2, 0xf

    shr-int v2, v3, v2

    int-to-short v2, v2

    .line 1669
    invoke-virtual {v0, v1}, LSprites/CMask;->getRawValue(I)I

    move-result v0

    and-int/2addr v0, v2

    if-eqz v0, :cond_10

    return-object v9

    :cond_f
    :goto_6
    move-object v9, v8

    return-object v9

    .line 1609
    :cond_10
    :goto_7
    iget-object v8, v9, LSprites/CSprite;->objNext:LSprites/CSprite;

    const/4 v13, 0x1

    move-object/from16 v9, p0

    move/from16 v7, v17

    move/from16 v5, v19

    goto/16 :goto_3

    :cond_11
    :goto_8
    const/4 v0, 0x0

    return-object v0
.end method

.method public spriteCol_TestPointOne(LSprites/CSprite;SIII)LSprites/CSprite;
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "firstSpr",
            "nLayer",
            "xp",
            "yp",
            "dwFlags"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne p2, v2, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    if-eq p2, v2, :cond_4

    mul-int/lit8 p2, p2, 0x2

    int-to-short p2, p2

    goto :goto_1

    :cond_2
    if-eq p2, v2, :cond_3

    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p2, v3

    int-to-short p2, p2

    :cond_3
    const/4 v1, 0x1

    :cond_4
    :goto_1
    if-nez v4, :cond_6

    .line 1713
    iget-short p5, p1, LSprites/CSprite;->sprLayer:S

    if-ge p5, p2, :cond_5

    return-object v0

    .line 1718
    :cond_5
    iget-short p5, p1, LSprites/CSprite;->sprLayer:S

    if-le p5, p2, :cond_7

    return-object v0

    .line 1724
    :cond_6
    iget-short p2, p1, LSprites/CSprite;->sprLayer:S

    and-int/2addr p2, v3

    if-eq p2, v1, :cond_7

    return-object v0

    .line 1733
    :cond_7
    iget p2, p1, LSprites/CSprite;->sprX1:I

    if-lt p3, p2, :cond_b

    iget p2, p1, LSprites/CSprite;->sprX2:I

    if-ge p3, p2, :cond_b

    iget p2, p1, LSprites/CSprite;->sprY1:I

    if-lt p4, p2, :cond_b

    iget p2, p1, LSprites/CSprite;->sprY2:I

    if-ge p4, p2, :cond_b

    const/4 v4, 0x0

    .line 1738
    iget-short p2, p0, LSprites/CSpriteGen;->colMode:S

    if-eqz p2, :cond_a

    iget p2, p1, LSprites/CSprite;->sprFlags:I

    and-int/lit16 p2, p2, 0x100

    if-eqz p2, :cond_8

    goto :goto_2

    :cond_8
    const/4 v3, -0x1

    .line 1744
    iget v5, p1, LSprites/CSprite;->sprAngle:F

    iget p2, p1, LSprites/CSprite;->sprScaleX:F

    float-to-double v6, p2

    iget p2, p1, LSprites/CSprite;->sprScaleY:F

    float-to-double v8, p2

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v9}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object p2

    if-nez p2, :cond_9

    return-object p1

    .line 1747
    :cond_9
    iget p5, p1, LSprites/CSprite;->sprY1:I

    sub-int/2addr p4, p5

    if-ltz p4, :cond_b

    .line 1748
    invoke-virtual {p2}, LSprites/CMask;->getHeight()I

    move-result p5

    if-ge p4, p5, :cond_b

    .line 1749
    invoke-virtual {p2}, LSprites/CMask;->getLineWidth()I

    move-result p5

    mul-int p4, p4, p5

    .line 1750
    iget p5, p1, LSprites/CSprite;->sprX1:I

    sub-int/2addr p3, p5

    if-ltz p3, :cond_b

    .line 1751
    invoke-virtual {p2}, LSprites/CMask;->getWidth()I

    move-result p5

    if-ge p3, p5, :cond_b

    .line 1752
    div-int/lit8 p5, p3, 0x10

    add-int/2addr p4, p5

    const p5, 0x8000

    and-int/lit8 p3, p3, 0xf

    shr-int p3, p5, p3

    int-to-short p3, p3

    .line 1754
    invoke-virtual {p2, p4}, LSprites/CMask;->getRawValue(I)I

    move-result p2

    and-int/2addr p2, p3

    if-eqz p2, :cond_b

    :cond_a
    :goto_2
    return-object p1

    :cond_b
    return-object v0
.end method

.method public spriteCol_TestRect(LSprites/CSprite;IIIIII)LSprites/CSprite;
    .locals 25
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "firstSpr",
            "nLayer",
            "xp",
            "yp",
            "wp",
            "hp",
            "dwFlags"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v10, p3

    move/from16 v11, p4

    if-nez v0, :cond_0

    .line 2287
    iget-object v0, v9, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    goto :goto_0

    .line 2289
    :cond_0
    iget-object v0, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    :goto_0
    const/4 v2, -0x1

    const/4 v13, 0x1

    if-ne v1, v2, :cond_1

    const/4 v14, 0x1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    :goto_1
    and-int/lit8 v3, p7, 0x4

    if-eqz v3, :cond_2

    const/4 v15, 0x1

    goto :goto_2

    :cond_2
    const/4 v15, 0x0

    :goto_2
    and-int/lit8 v16, p7, 0x8

    if-eqz v16, :cond_4

    if-eq v1, v2, :cond_3

    mul-int/lit8 v1, v1, 0x2

    :cond_3
    move-object v8, v0

    move v7, v1

    const/4 v5, 0x0

    goto :goto_3

    :cond_4
    if-eq v1, v2, :cond_5

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v13

    :cond_5
    move-object v8, v0

    move v7, v1

    const/4 v5, 0x1

    :goto_3
    if-eqz v8, :cond_11

    if-nez v14, :cond_7

    .line 2313
    iget-short v0, v8, LSprites/CSprite;->sprLayer:S

    if-ge v0, v7, :cond_6

    goto :goto_4

    .line 2316
    :cond_6
    iget-short v0, v8, LSprites/CSprite;->sprLayer:S

    if-le v0, v7, :cond_9

    goto/16 :goto_8

    .line 2319
    :cond_7
    iget-short v0, v8, LSprites/CSprite;->sprLayer:S

    and-int/2addr v0, v13

    if-eq v0, v5, :cond_9

    :cond_8
    :goto_4
    move/from16 v23, v5

    move/from16 v24, v7

    move-object v9, v8

    goto/16 :goto_7

    :cond_9
    if-nez v15, :cond_a

    .line 2324
    iget v0, v8, LSprites/CSprite;->sprFlags:I

    and-int/2addr v0, v13

    if-eqz v0, :cond_8

    .line 2325
    :cond_a
    iget v0, v8, LSprites/CSprite;->sprX2:I

    if-gt v10, v0, :cond_8

    add-int v0, v10, p5

    iget v1, v8, LSprites/CSprite;->sprX1:I

    if-le v0, v1, :cond_8

    iget v0, v8, LSprites/CSprite;->sprY2:I

    if-gt v11, v0, :cond_8

    add-int v0, v11, p6

    iget v1, v8, LSprites/CSprite;->sprY1:I

    if-le v0, v1, :cond_8

    .line 2327
    iget v0, v8, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v0, v0, 0x20

    if-nez v0, :cond_8

    if-eqz v16, :cond_c

    .line 2337
    iget v0, v8, LSprites/CSprite;->sprFlags:I

    const/high16 v1, 0x20000

    and-int/2addr v0, v1

    if-eqz v0, :cond_c

    and-int/lit8 v0, p7, 0x1

    if-eqz v0, :cond_b

    goto :goto_4

    :cond_b
    const/4 v0, 0x1

    goto :goto_5

    :cond_c
    const/4 v0, 0x0

    .line 2348
    :goto_5
    iget-short v1, v9, LSprites/CSpriteGen;->colMode:S

    if-eqz v1, :cond_f

    iget v1, v8, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_d

    goto :goto_6

    :cond_d
    const/4 v2, -0x1

    or-int/lit16 v3, v0, 0x1000

    .line 2354
    iget v4, v8, LSprites/CSprite;->sprAngle:F

    iget v0, v8, LSprites/CSprite;->sprScaleX:F

    float-to-double v0, v0

    iget v6, v8, LSprites/CSprite;->sprScaleY:F

    float-to-double v12, v6

    move-wide/from16 v17, v0

    move-object/from16 v0, p0

    move-object v1, v8

    move/from16 v23, v5

    move-wide/from16 v5, v17

    move/from16 v24, v7

    move-object v9, v8

    move-wide v7, v12

    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v17

    if-nez v17, :cond_e

    return-object v9

    :cond_e
    const/16 v18, 0x0

    .line 2359
    iget v0, v9, LSprites/CSprite;->sprX1:I

    sub-int v19, v10, v0

    iget v0, v9, LSprites/CSprite;->sprY1:I

    sub-int v20, v11, v0

    move/from16 v21, p5

    move/from16 v22, p6

    invoke-virtual/range {v17 .. v22}, LSprites/CMask;->testRect(IIIII)Z

    move-result v0

    if-eqz v0, :cond_10

    return-object v9

    :cond_f
    :goto_6
    move-object v9, v8

    return-object v9

    .line 2308
    :cond_10
    :goto_7
    iget-object v8, v9, LSprites/CSprite;->objNext:LSprites/CSprite;

    const/4 v13, 0x1

    move-object/from16 v9, p0

    move/from16 v5, v23

    move/from16 v7, v24

    goto/16 :goto_3

    :cond_11
    :goto_8
    const/4 v0, 0x0

    return-object v0
.end method

.method public spriteCol_TestRectOne(LSprites/CSprite;SIIIII)LSprites/CSprite;
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "firstSpr",
            "nLayer",
            "xp",
            "yp",
            "wp",
            "hp",
            "dwFlags"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v0, p2

    move/from16 v11, p3

    move/from16 v12, p4

    const/4 v13, 0x0

    if-nez v10, :cond_0

    return-object v13

    :cond_0
    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    and-int/lit8 v5, p7, 0x8

    if-eqz v5, :cond_2

    if-eq v0, v2, :cond_4

    mul-int/lit8 v0, v0, 0x2

    int-to-short v0, v0

    goto :goto_1

    :cond_2
    if-eq v0, v2, :cond_3

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v3

    int-to-short v0, v0

    :cond_3
    const/4 v1, 0x1

    :cond_4
    :goto_1
    if-nez v4, :cond_6

    .line 1794
    iget-short v1, v10, LSprites/CSprite;->sprLayer:S

    if-ge v1, v0, :cond_5

    return-object v13

    .line 1798
    :cond_5
    iget-short v1, v10, LSprites/CSprite;->sprLayer:S

    if-le v1, v0, :cond_7

    return-object v13

    .line 1803
    :cond_6
    iget-short v0, v10, LSprites/CSprite;->sprLayer:S

    and-int/2addr v0, v3

    if-eq v0, v1, :cond_7

    return-object v13

    .line 1811
    :cond_7
    div-int/lit8 v0, p5, 0x2

    add-int v14, v11, v0

    iget v1, v10, LSprites/CSprite;->sprX1:I

    if-lt v14, v1, :cond_d

    iget v1, v10, LSprites/CSprite;->sprX2:I

    sub-int v15, v11, v0

    if-lt v1, v15, :cond_d

    div-int/lit8 v0, p6, 0x2

    add-int v7, v12, v0

    iget v1, v10, LSprites/CSprite;->sprY1:I

    if-lt v7, v1, :cond_d

    iget v1, v10, LSprites/CSprite;->sprY2:I

    sub-int v8, v12, v0

    if-ge v1, v8, :cond_8

    goto :goto_3

    :cond_8
    const/4 v3, 0x0

    .line 1820
    iget-short v0, v9, LSprites/CSpriteGen;->colMode:S

    if-eqz v0, :cond_c

    iget v0, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_9

    goto :goto_2

    :cond_9
    const/4 v2, -0x1

    .line 1826
    iget v4, v10, LSprites/CSprite;->sprAngle:F

    iget v0, v10, LSprites/CSprite;->sprScaleX:F

    float-to-double v5, v0

    iget v0, v10, LSprites/CSprite;->sprScaleY:F

    float-to-double v0, v0

    move-wide/from16 v16, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 p2, v7

    move v13, v8

    move-wide/from16 v7, v16

    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v0

    if-nez v0, :cond_a

    return-object v10

    .line 1829
    :cond_a
    invoke-direct {v9, v10, v0, v11, v12}, LSprites/CSpriteGen;->checkMask(LSprites/CSprite;LSprites/CMask;II)Z

    move-result v1

    if-nez v1, :cond_c

    .line 1830
    invoke-direct {v9, v10, v0, v15, v13}, LSprites/CSpriteGen;->checkMask(LSprites/CSprite;LSprites/CMask;II)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-direct {v9, v10, v0, v14, v13}, LSprites/CSpriteGen;->checkMask(LSprites/CSprite;LSprites/CMask;II)Z

    move-result v1

    if-nez v1, :cond_c

    move/from16 v1, p2

    .line 1831
    invoke-direct {v9, v10, v0, v15, v1}, LSprites/CSpriteGen;->checkMask(LSprites/CSprite;LSprites/CMask;II)Z

    move-result v2

    if-nez v2, :cond_c

    invoke-direct {v9, v10, v0, v14, v1}, LSprites/CSpriteGen;->checkMask(LSprites/CSprite;LSprites/CMask;II)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_2

    :cond_b
    const/4 v0, 0x0

    return-object v0

    :cond_c
    :goto_2
    return-object v10

    :cond_d
    :goto_3
    move-object v0, v13

    return-object v0
.end method

.method public spriteCol_TestSprite(LSprites/CSprite;SIIFFFII)LSprites/CSprite;
    .locals 32
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "newImg",
            "newX",
            "newY",
            "newAngle",
            "newScaleX",
            "newScaleY",
            "subHt",
            "dwFlags"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p6

    move/from16 v12, p7

    move/from16 v0, p8

    const/4 v13, 0x0

    if-nez v10, :cond_0

    return-object v13

    .line 2116
    :cond_0
    iget v1, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v1, v1, 0x100

    const/4 v14, 0x0

    if-eqz v1, :cond_1

    .line 2117
    iput-short v14, v9, LSprites/CSpriteGen;->colMode:S

    .line 2120
    :cond_1
    iget-short v1, v10, LSprites/CSprite;->sprLayer:S

    and-int/lit8 v15, p9, 0x8

    const/16 v16, 0x1

    if-eqz v15, :cond_2

    and-int/lit8 v1, v1, -0x2

    :goto_0
    move v7, v1

    goto :goto_1

    .line 2128
    :cond_2
    iget v2, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_3

    return-object v13

    :cond_3
    or-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2153
    :goto_1
    iget v1, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_4

    .line 2155
    iget v1, v10, LSprites/CSprite;->sprX2:I

    iget v2, v10, LSprites/CSprite;->sprX1:I

    sub-int/2addr v1, v2

    add-int v1, p3, v1

    .line 2156
    iget v2, v10, LSprites/CSprite;->sprY2:I

    iget v3, v10, LSprites/CSprite;->sprY1:I

    sub-int/2addr v2, v3

    add-int v2, p4, v2

    move/from16 v8, p2

    move/from16 v6, p3

    move/from16 v3, p4

    move/from16 v5, p5

    move v4, v1

    goto :goto_3

    .line 2160
    :cond_4
    iget-object v1, v9, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    move/from16 v8, p2

    move/from16 v5, p5

    invoke-virtual {v1, v8, v5, v11, v12}, LBanks/CImageBank;->getImageInfoEx(SFFF)LBanks/CImageInfo;

    move-result-object v1

    .line 2161
    iget v2, v10, LSprites/CSprite;->sprFlags:I

    const/high16 v3, 0x400000

    and-int/2addr v2, v3

    if-nez v2, :cond_5

    .line 2163
    iget v2, v1, LBanks/CImageInfo;->xSpot:I

    sub-int v2, p3, v2

    .line 2164
    iget v3, v1, LBanks/CImageInfo;->ySpot:I

    sub-int v3, p4, v3

    goto :goto_2

    :cond_5
    move/from16 v2, p3

    move/from16 v3, p4

    .line 2166
    :goto_2
    iget v4, v1, LBanks/CImageInfo;->width:I

    add-int/2addr v4, v2

    .line 2167
    iget v1, v1, LBanks/CImageInfo;->height:I

    add-int/2addr v1, v3

    move v6, v2

    move v2, v1

    :goto_3
    if-eqz v0, :cond_7

    sub-int v1, v2, v3

    if-le v0, v1, :cond_6

    move v0, v1

    :cond_6
    sub-int/2addr v1, v0

    add-int/2addr v3, v1

    .line 2185
    :cond_7
    iget-object v1, v9, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    move-object/from16 v17, v13

    move-object/from16 v31, v1

    move v1, v0

    move-object/from16 v0, v31

    :goto_4
    if-eqz v0, :cond_17

    .line 2188
    iget-short v14, v0, LSprites/CSprite;->sprLayer:S

    if-ge v14, v7, :cond_9

    :cond_8
    :goto_5
    move-object v14, v0

    move v0, v1

    move/from16 v27, v2

    move/from16 v28, v3

    move v13, v4

    move/from16 v29, v6

    move/from16 v30, v7

    goto/16 :goto_9

    .line 2192
    :cond_9
    iget-short v14, v0, LSprites/CSprite;->sprLayer:S

    if-le v14, v7, :cond_a

    goto/16 :goto_b

    .line 2198
    :cond_a
    iget v14, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v14, v14, 0x1

    if-nez v14, :cond_b

    goto :goto_5

    .line 2204
    :cond_b
    iget v14, v0, LSprites/CSprite;->sprX2:I

    if-ge v6, v14, :cond_8

    iget v14, v0, LSprites/CSprite;->sprX1:I

    if-le v4, v14, :cond_8

    iget v14, v0, LSprites/CSprite;->sprY2:I

    if-ge v3, v14, :cond_8

    iget v14, v0, LSprites/CSprite;->sprY1:I

    if-le v2, v14, :cond_8

    if-ne v0, v10, :cond_c

    goto :goto_5

    .line 2212
    :cond_c
    iget v14, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v14, v14, 0x20

    if-nez v14, :cond_8

    if-eqz v15, :cond_e

    .line 2220
    iget v14, v0, LSprites/CSprite;->sprFlags:I

    const/high16 v18, 0x20000

    and-int v14, v14, v18

    if-eqz v14, :cond_e

    and-int/lit8 v14, p9, 0x1

    if-eqz v14, :cond_d

    goto :goto_5

    :cond_d
    const/4 v14, 0x1

    goto :goto_6

    :cond_e
    const/4 v14, 0x0

    .line 2233
    :goto_6
    iget-short v13, v9, LSprites/CSpriteGen;->colMode:S

    if-eqz v13, :cond_16

    iget v13, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v13, v13, 0x100

    if-eqz v13, :cond_f

    goto/16 :goto_8

    :cond_f
    if-nez v17, :cond_10

    const/16 v13, 0x1000

    move/from16 v19, v3

    move/from16 v18, v4

    float-to-double v3, v11

    move-wide/from16 v20, v3

    float-to-double v3, v12

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    move/from16 v26, v1

    move-object/from16 v1, p1

    move/from16 v27, v2

    move/from16 v2, p2

    move/from16 v28, v19

    move-wide/from16 v19, v20

    move-wide/from16 v21, v3

    move v3, v13

    move/from16 v13, v18

    move/from16 v4, p5

    move/from16 v29, v6

    move-wide/from16 v5, v19

    move/from16 v30, v7

    move-wide/from16 v7, v21

    .line 2243
    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v17

    move-object/from16 v7, v25

    if-nez v17, :cond_11

    return-object v7

    :cond_10
    move/from16 v26, v1

    move/from16 v27, v2

    move/from16 v28, v3

    move v13, v4

    move/from16 v29, v6

    move/from16 v30, v7

    move-object v7, v0

    :cond_11
    move-object/from16 v25, v17

    .line 2252
    invoke-virtual/range {v25 .. v25}, LSprites/CMask;->getHeight()I

    move-result v1

    move/from16 v0, v26

    if-eqz v0, :cond_13

    if-le v0, v1, :cond_12

    move v0, v1

    :cond_12
    sub-int/2addr v1, v0

    move/from16 v26, v0

    move/from16 v18, v1

    goto :goto_7

    :cond_13
    move/from16 v26, v0

    const/16 v18, 0x0

    :goto_7
    const/4 v2, -0x1

    or-int/lit16 v3, v14, 0x1000

    .line 2264
    iget v4, v7, LSprites/CSprite;->sprAngle:F

    iget v0, v7, LSprites/CSprite;->sprScaleX:F

    float-to-double v5, v0

    iget v0, v7, LSprites/CSprite;->sprScaleY:F

    float-to-double v0, v0

    move-wide/from16 v19, v0

    move-object/from16 v0, p0

    move-object v1, v7

    move-object v14, v7

    move-wide/from16 v7, v19

    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v21

    if-nez v21, :cond_14

    return-object v14

    :cond_14
    const/16 v22, 0x0

    .line 2269
    iget v0, v14, LSprites/CSprite;->sprX1:I

    iget v1, v14, LSprites/CSprite;->sprY1:I

    move-object/from16 v17, v25

    move/from16 v19, v29

    move/from16 v20, v28

    move/from16 v23, v0

    move/from16 v24, v1

    invoke-virtual/range {v17 .. v24}, LSprites/CMask;->testMask(IIILSprites/CMask;III)Z

    move-result v0

    if-eqz v0, :cond_15

    return-object v14

    :cond_15
    move-object/from16 v17, v25

    move/from16 v1, v26

    goto :goto_a

    :cond_16
    :goto_8
    move-object v14, v0

    return-object v14

    :goto_9
    move v1, v0

    .line 2185
    :goto_a
    iget-object v0, v14, LSprites/CSprite;->objNext:LSprites/CSprite;

    move/from16 v8, p2

    move/from16 v5, p5

    move v4, v13

    move/from16 v2, v27

    move/from16 v3, v28

    move/from16 v6, v29

    move/from16 v7, v30

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto/16 :goto_4

    :cond_17
    :goto_b
    move-object v0, v13

    return-object v0
.end method

.method public spriteCol_TestSprite_All(LSprites/CSprite;SIIFFFILjava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 35
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "ptSpr",
            "newImg",
            "newX",
            "newY",
            "newAngle",
            "newScaleX",
            "newScaleY",
            "dwFlags",
            "sprlist"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LSprites/CSprite;",
            "SIIFFFI",
            "Ljava/util/ArrayList<",
            "LSprites/CSprite;",
            ">;)",
            "Ljava/util/ArrayList<",
            "LObjects/CObject;",
            ">;"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p6

    move/from16 v12, p7

    move-object/from16 v13, p9

    .line 1870
    iget-short v0, v9, LSprites/CSpriteGen;->colMode:S

    const/4 v1, 0x0

    if-nez v10, :cond_0

    return-object v1

    .line 1876
    :cond_0
    iget v2, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v2, v2, 0x100

    if-eqz v2, :cond_1

    const/4 v15, 0x0

    goto :goto_0

    :cond_1
    move v15, v0

    .line 1880
    :goto_0
    iget-short v0, v10, LSprites/CSprite;->sprLayer:S

    and-int/lit8 v16, p8, 0x8

    const/16 v17, 0x1

    if-eqz v16, :cond_2

    and-int/lit8 v0, v0, -0x2

    :goto_1
    move v7, v0

    goto :goto_2

    .line 1888
    :cond_2
    iget v2, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_3

    return-object v1

    :cond_3
    or-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1912
    :goto_2
    iget v0, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_4

    .line 1914
    iget v0, v10, LSprites/CSprite;->sprX2:I

    iget v2, v10, LSprites/CSprite;->sprX1:I

    sub-int/2addr v0, v2

    add-int v0, p3, v0

    .line 1915
    iget v2, v10, LSprites/CSprite;->sprY2:I

    iget v3, v10, LSprites/CSprite;->sprY1:I

    sub-int/2addr v2, v3

    add-int v2, p4, v2

    move/from16 v8, p2

    move/from16 v6, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move v3, v0

    goto :goto_4

    .line 1919
    :cond_4
    iget-object v0, v9, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    move/from16 v8, p2

    move/from16 v5, p5

    invoke-virtual {v0, v8, v5, v11, v12}, LBanks/CImageBank;->getImageInfoEx(SFFF)LBanks/CImageInfo;

    move-result-object v0

    if-nez v0, :cond_5

    return-object v1

    .line 1923
    :cond_5
    iget v2, v10, LSprites/CSprite;->sprFlags:I

    const/high16 v3, 0x400000

    and-int/2addr v2, v3

    if-nez v2, :cond_6

    .line 1925
    iget v2, v0, LBanks/CImageInfo;->xSpot:I

    sub-int v2, p3, v2

    .line 1926
    iget v3, v0, LBanks/CImageInfo;->ySpot:I

    sub-int v3, p4, v3

    goto :goto_3

    :cond_6
    move/from16 v2, p3

    move/from16 v3, p4

    .line 1928
    :goto_3
    iget v4, v0, LBanks/CImageInfo;->width:I

    add-int/2addr v4, v2

    .line 1929
    iget v0, v0, LBanks/CImageInfo;->height:I

    add-int/2addr v0, v3

    move v6, v2

    move v2, v0

    move/from16 v33, v4

    move v4, v3

    move/from16 v3, v33

    :goto_4
    if-eqz v13, :cond_13

    move-object v14, v1

    const/4 v7, 0x0

    .line 1940
    :goto_5
    invoke-virtual/range {p9 .. p9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v7, v0, :cond_28

    .line 1942
    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LSprites/CSprite;

    .line 1950
    iget v5, v0, LSprites/CSprite;->sprX2:I

    if-ge v6, v5, :cond_12

    iget v5, v0, LSprites/CSprite;->sprX1:I

    if-le v3, v5, :cond_12

    iget v5, v0, LSprites/CSprite;->sprY2:I

    if-ge v4, v5, :cond_12

    iget v5, v0, LSprites/CSprite;->sprY1:I

    if-le v2, v5, :cond_12

    if-ne v0, v10, :cond_7

    goto/16 :goto_9

    :cond_7
    if-eqz v15, :cond_10

    .line 1956
    iget v5, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_8

    goto/16 :goto_8

    :cond_8
    if-nez v1, :cond_b

    const/16 v5, 0x1000

    move/from16 v19, v3

    move/from16 v18, v4

    float-to-double v3, v11

    move-wide/from16 v16, v3

    float-to-double v3, v12

    move-object v1, v0

    move-object/from16 v0, p0

    move-object/from16 v26, v1

    move-object/from16 v1, p1

    move v13, v2

    move/from16 v2, p2

    move-wide/from16 v33, v3

    move/from16 v4, v19

    move-wide/from16 v19, v33

    move v3, v5

    move v5, v4

    move/from16 p3, v18

    move/from16 v4, p5

    move/from16 v27, v5

    move/from16 p4, v6

    move-wide/from16 v5, v16

    move/from16 v16, v7

    move-wide/from16 v7, v19

    .line 1971
    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v1

    if-nez v1, :cond_a

    if-nez v14, :cond_9

    .line 1976
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    :cond_9
    move-object/from16 v7, v26

    .line 1978
    iget-object v0, v7, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_a

    :cond_a
    move-object/from16 v7, v26

    goto :goto_6

    :cond_b
    move v13, v2

    move/from16 v27, v3

    move/from16 p3, v4

    move/from16 p4, v6

    move/from16 v16, v7

    move-object v7, v0

    :goto_6
    move-object/from16 v17, v1

    const/4 v2, -0x1

    const/16 v3, 0x1000

    .line 1984
    iget v4, v7, LSprites/CSprite;->sprAngle:F

    iget v0, v7, LSprites/CSprite;->sprScaleX:F

    float-to-double v5, v0

    iget v0, v7, LSprites/CSprite;->sprScaleY:F

    float-to-double v0, v0

    move-wide/from16 v18, v0

    move-object/from16 v0, p0

    move-object v1, v7

    move-object v12, v7

    move-wide/from16 v7, v18

    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v22

    if-nez v22, :cond_d

    if-nez v14, :cond_c

    .line 1989
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 1991
    :cond_c
    iget-object v0, v12, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_d
    const/16 v19, 0x0

    const/16 v23, 0x0

    .line 1994
    iget v0, v12, LSprites/CSprite;->sprX1:I

    iget v1, v12, LSprites/CSprite;->sprY1:I

    move-object/from16 v18, v17

    move/from16 v20, p4

    move/from16 v21, p3

    move/from16 v24, v0

    move/from16 v25, v1

    invoke-virtual/range {v18 .. v25}, LSprites/CMask;->testMask(IIILSprites/CMask;III)Z

    move-result v0

    if-eqz v0, :cond_f

    if-nez v14, :cond_e

    .line 1998
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 2000
    :cond_e
    iget-object v0, v12, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f
    :goto_7
    move-object/from16 v1, v17

    goto :goto_a

    :cond_10
    :goto_8
    move-object v12, v0

    move v13, v2

    move/from16 v27, v3

    move/from16 p3, v4

    move/from16 p4, v6

    move/from16 v16, v7

    if-nez v14, :cond_11

    .line 1960
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 1962
    :cond_11
    iget-object v0, v12, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_12
    :goto_9
    move v13, v2

    move/from16 v27, v3

    move/from16 p3, v4

    move/from16 p4, v6

    move/from16 v16, v7

    :goto_a
    add-int/lit8 v7, v16, 0x1

    move/from16 v8, p2

    move/from16 v4, p3

    move/from16 v6, p4

    move/from16 v5, p5

    move/from16 v12, p7

    move v2, v13

    move/from16 v3, v27

    move-object/from16 v13, p9

    goto/16 :goto_5

    :cond_13
    move v13, v2

    move/from16 v27, v3

    move/from16 p3, v4

    move/from16 p4, v6

    .line 2008
    iget-object v0, v9, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    move-object v12, v0

    move-object/from16 v26, v1

    :goto_b
    if-eqz v12, :cond_27

    .line 2011
    iget-short v0, v12, LSprites/CSprite;->sprLayer:S

    if-ge v0, v7, :cond_14

    :goto_c
    move/from16 v30, p3

    move/from16 v31, p4

    move/from16 v32, v7

    :goto_d
    move/from16 v29, v27

    :goto_e
    move/from16 v27, v15

    goto/16 :goto_16

    .line 2015
    :cond_14
    iget-short v0, v12, LSprites/CSprite;->sprLayer:S

    if-le v0, v7, :cond_15

    goto/16 :goto_17

    .line 2021
    :cond_15
    iget v0, v12, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_16

    goto :goto_c

    .line 2027
    :cond_16
    iget v0, v12, LSprites/CSprite;->sprX2:I

    move/from16 v8, p4

    if-ge v8, v0, :cond_26

    iget v0, v12, LSprites/CSprite;->sprX1:I

    move/from16 v5, v27

    if-le v5, v0, :cond_25

    iget v0, v12, LSprites/CSprite;->sprY2:I

    move/from16 v6, p3

    if-ge v6, v0, :cond_24

    iget v0, v12, LSprites/CSprite;->sprY1:I

    if-le v13, v0, :cond_24

    if-ne v12, v10, :cond_17

    goto/16 :goto_14

    :cond_17
    if-eqz v16, :cond_19

    .line 2041
    iget v0, v12, LSprites/CSprite;->sprFlags:I

    const/high16 v2, 0x20000

    and-int/2addr v0, v2

    if-eqz v0, :cond_19

    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_18

    goto/16 :goto_14

    :cond_18
    const/4 v4, 0x1

    goto :goto_f

    :cond_19
    const/4 v4, 0x0

    :goto_f
    if-eqz v15, :cond_22

    .line 2053
    iget v0, v12, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_1a

    goto/16 :goto_12

    :cond_1a
    if-nez v1, :cond_1c

    const/16 v3, 0x1000

    float-to-double v1, v11

    move/from16 v0, p7

    move/from16 v27, v15

    float-to-double v14, v0

    move-object/from16 v0, p0

    move-wide/from16 v18, v1

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v28, v4

    move/from16 v4, p5

    move/from16 v29, v5

    move/from16 v30, v6

    move-wide/from16 v5, v18

    move/from16 v32, v7

    move/from16 v31, v8

    move-wide v7, v14

    .line 2067
    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v1

    if-nez v1, :cond_1d

    if-nez v26, :cond_1b

    .line 2072
    new-instance v26, Ljava/util/ArrayList;

    invoke-direct/range {v26 .. v26}, Ljava/util/ArrayList;-><init>()V

    :cond_1b
    move-object/from16 v0, v26

    .line 2074
    iget-object v2, v12, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13

    :cond_1c
    move/from16 v28, v4

    move/from16 v29, v5

    move/from16 v30, v6

    move/from16 v32, v7

    move/from16 v31, v8

    move/from16 v27, v15

    :cond_1d
    move-object v14, v1

    const/4 v2, -0x1

    move/from16 v0, v28

    or-int/lit16 v3, v0, 0x1000

    .line 2079
    iget v4, v12, LSprites/CSprite;->sprAngle:F

    iget v0, v12, LSprites/CSprite;->sprScaleX:F

    float-to-double v5, v0

    iget v0, v12, LSprites/CSprite;->sprScaleY:F

    float-to-double v7, v0

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-virtual/range {v0 .. v8}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v22

    if-nez v22, :cond_1f

    if-nez v26, :cond_1e

    .line 2084
    new-instance v26, Ljava/util/ArrayList;

    invoke-direct/range {v26 .. v26}, Ljava/util/ArrayList;-><init>()V

    :cond_1e
    move-object/from16 v0, v26

    .line 2086
    iget-object v1, v12, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_10
    move-object/from16 v26, v0

    goto :goto_11

    :cond_1f
    const/16 v19, 0x0

    const/16 v23, 0x0

    .line 2089
    iget v0, v12, LSprites/CSprite;->sprX1:I

    iget v1, v12, LSprites/CSprite;->sprY1:I

    move-object/from16 v18, v14

    move/from16 v20, v31

    move/from16 v21, v30

    move/from16 v24, v0

    move/from16 v25, v1

    invoke-virtual/range {v18 .. v25}, LSprites/CMask;->testMask(IIILSprites/CMask;III)Z

    move-result v0

    if-eqz v0, :cond_21

    if-nez v26, :cond_20

    .line 2093
    new-instance v26, Ljava/util/ArrayList;

    invoke-direct/range {v26 .. v26}, Ljava/util/ArrayList;-><init>()V

    :cond_20
    move-object/from16 v0, v26

    .line 2095
    iget-object v1, v12, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_21
    :goto_11
    move-object v1, v14

    goto :goto_16

    :cond_22
    :goto_12
    move/from16 v29, v5

    move/from16 v30, v6

    move/from16 v32, v7

    move/from16 v31, v8

    move/from16 v27, v15

    if-nez v26, :cond_23

    .line 2057
    new-instance v26, Ljava/util/ArrayList;

    invoke-direct/range {v26 .. v26}, Ljava/util/ArrayList;-><init>()V

    :cond_23
    move-object/from16 v0, v26

    .line 2059
    iget-object v2, v12, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_13
    move-object/from16 v26, v0

    goto :goto_16

    :cond_24
    :goto_14
    move/from16 v29, v5

    move/from16 v30, v6

    goto :goto_15

    :cond_25
    move/from16 v30, p3

    move/from16 v29, v5

    :goto_15
    move/from16 v32, v7

    move/from16 v31, v8

    goto/16 :goto_e

    :cond_26
    move/from16 v30, p3

    move/from16 v32, v7

    move/from16 v31, v8

    goto/16 :goto_d

    .line 2008
    :goto_16
    iget-object v12, v12, LSprites/CSprite;->objNext:LSprites/CSprite;

    move/from16 v15, v27

    move/from16 v27, v29

    move/from16 p3, v30

    move/from16 p4, v31

    move/from16 v7, v32

    goto/16 :goto_b

    :cond_27
    :goto_17
    move-object/from16 v14, v26

    :cond_28
    return-object v14
.end method

.method public spriteDraw()V
    .locals 0

    .line 1502
    invoke-virtual {p0}, LSprites/CSpriteGen;->winDrawSprites()V

    return-void
.end method

.method public spriteUpdate()V
    .locals 2

    .line 1287
    iget-object v0, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    :goto_0
    if-eqz v0, :cond_1

    .line 1289
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v1, v1, 0x40

    if-eqz v1, :cond_0

    .line 1290
    iget v1, v0, LSprites/CSprite;->sprXnew:I

    iput v1, v0, LSprites/CSprite;->sprX:I

    .line 1291
    iget v1, v0, LSprites/CSprite;->sprYnew:I

    iput v1, v0, LSprites/CSprite;->sprY:I

    .line 1292
    iget v1, v0, LSprites/CSprite;->sprX1new:I

    iput v1, v0, LSprites/CSprite;->sprX1:I

    .line 1293
    iget v1, v0, LSprites/CSprite;->sprY1new:I

    iput v1, v0, LSprites/CSprite;->sprY1:I

    .line 1294
    iget v1, v0, LSprites/CSprite;->sprX2new:I

    iput v1, v0, LSprites/CSprite;->sprX2:I

    .line 1295
    iget v1, v0, LSprites/CSprite;->sprY2new:I

    iput v1, v0, LSprites/CSprite;->sprY2:I

    .line 1296
    iget v1, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v1, v1, 0x2000

    if-nez v1, :cond_0

    .line 1297
    iget-short v1, v0, LSprites/CSprite;->sprImgNew:S

    iput-short v1, v0, LSprites/CSprite;->sprImg:S

    .line 1287
    :cond_0
    iget-object v0, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public swapSprites(LSprites/CSprite;LSprites/CSprite;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sp1",
            "sp2"
        }
    .end annotation

    if-ne p1, p2, :cond_0

    return-void

    .line 627
    :cond_0
    iget-object v0, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 628
    iget-object v1, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 630
    iget-object v2, p2, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 631
    iget-object v3, p2, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 639
    iget v4, p1, LSprites/CSprite;->sprZOrder:I

    .line 640
    iget v5, p2, LSprites/CSprite;->sprZOrder:I

    iput v5, p1, LSprites/CSprite;->sprZOrder:I

    .line 641
    iput v4, p2, LSprites/CSprite;->sprZOrder:I

    if-ne v1, p2, :cond_4

    if-eqz v0, :cond_1

    .line 658
    iput-object p2, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 660
    :cond_1
    iput-object v0, p2, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 661
    iput-object p1, p2, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 662
    iput-object p2, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 663
    iput-object v3, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-eqz v3, :cond_2

    .line 665
    iput-object p1, v3, LSprites/CSprite;->objPrev:LSprites/CSprite;

    :cond_2
    if-nez v0, :cond_3

    .line 670
    iput-object p2, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    :cond_3
    if-nez v3, :cond_10

    .line 673
    iput-object p1, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    goto :goto_0

    :cond_4
    if-ne v3, p1, :cond_8

    if-eqz v2, :cond_5

    .line 688
    iput-object p1, v2, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 690
    :cond_5
    iput-object v2, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 691
    iput-object p2, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 692
    iput-object p1, p2, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 693
    iput-object v1, p2, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-eqz v1, :cond_6

    .line 695
    iput-object p2, v1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    :cond_6
    if-nez v2, :cond_7

    .line 700
    iput-object p1, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    :cond_7
    if-nez v1, :cond_10

    .line 703
    iput-object p2, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    goto :goto_0

    :cond_8
    if-eqz v0, :cond_9

    .line 707
    iput-object p2, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    :cond_9
    if-eqz v1, :cond_a

    .line 710
    iput-object p2, v1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 712
    :cond_a
    iput-object v2, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 713
    iput-object v3, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-eqz v2, :cond_b

    .line 715
    iput-object p1, v2, LSprites/CSprite;->objNext:LSprites/CSprite;

    :cond_b
    if-eqz v3, :cond_c

    .line 718
    iput-object p1, v3, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 720
    :cond_c
    iput-object v0, p2, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 721
    iput-object v1, p2, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-nez v0, :cond_d

    .line 725
    iput-object p2, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    :cond_d
    if-nez v2, :cond_e

    .line 728
    iput-object p1, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    :cond_e
    if-nez v1, :cond_f

    .line 731
    iput-object p2, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    :cond_f
    if-nez v3, :cond_10

    .line 734
    iput-object p1, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    :cond_10
    :goto_0
    return-void
.end method

.method public winAllocSprite()LSprites/CSprite;
    .locals 3

    .line 1543
    new-instance v0, LSprites/CSprite;

    iget-object v1, p0, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    invoke-direct {v0, v1}, LSprites/CSprite;-><init>(LBanks/CImageBank;)V

    .line 1544
    iget-object v1, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 1545
    iput-object v0, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    .line 1546
    iput-object v0, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    .line 1547
    iput-object v2, v0, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 1548
    iput-object v2, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    return-object v0

    .line 1551
    :cond_0
    iget-object v1, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    .line 1552
    iput-object v0, v1, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 1553
    iput-object v1, v0, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 1554
    iput-object v2, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 1555
    iput-object v0, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    return-object v0
.end method

.method public winDrawSprites()V
    .locals 21

    move-object/from16 v1, p0

    .line 1374
    iget-object v0, v1, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    if-nez v0, :cond_0

    return-void

    .line 1379
    :cond_0
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v2, v2, 0x1000

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/4 v5, 0x0

    .line 1383
    sget-object v6, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v6}, LOpenGL/GLRenderer;->removeEffectShader()V

    const/4 v15, -0x1

    .line 1385
    iput v15, v1, LSprites/CSpriteGen;->actLayer:I

    const/4 v6, -0x1

    const/4 v7, -0x1

    :goto_1
    if-eqz v0, :cond_f

    .line 1391
    iget v8, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v8, v8, 0x880

    if-eqz v8, :cond_2

    const/4 v4, -0x1

    goto/16 :goto_8

    .line 1395
    :cond_2
    iget-object v8, v1, LSprites/CSpriteGen;->frame:LApplication/CRunFrame;

    iget-object v8, v8, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    iget-short v9, v0, LSprites/CSprite;->sprLayer:S

    div-int/lit8 v9, v9, 0x2

    aget-object v8, v8, v9

    if-eqz v8, :cond_3

    .line 1396
    iget v9, v1, LSprites/CSpriteGen;->actLayer:I

    iget-short v10, v0, LSprites/CSprite;->sprLayer:S

    div-int/lit8 v10, v10, 0x2

    if-eq v9, v10, :cond_3

    .line 1401
    sget-object v9, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v9, v9, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {v8, v9}, LFrame/CLayer;->calculateTransformation(LApplication/CRunApp;)V

    .line 1402
    sget-object v9, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v8, v8, LFrame/CLayer;->transform:[F

    invoke-virtual {v9, v8}, LOpenGL/GLRenderer;->setTransformationMatrix([F)V

    .line 1403
    iget-short v8, v0, LSprites/CSprite;->sprLayer:S

    div-int/lit8 v8, v8, 0x2

    iput v8, v1, LSprites/CSpriteGen;->actLayer:I

    .line 1407
    :cond_3
    iget v8, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v8, v8, 0x2000

    const/16 v9, 0x40

    if-eqz v8, :cond_7

    .line 1408
    iget-object v8, v0, LSprites/CSprite;->sprRout:LSprites/IDrawable;

    if-eqz v8, :cond_6

    .line 1409
    iget v8, v0, LSprites/CSprite;->sprEffectShader:I

    if-eq v8, v6, :cond_5

    .line 1411
    iget v6, v0, LSprites/CSprite;->sprEffectShader:I

    if-eq v6, v15, :cond_4

    .line 1414
    sget-object v8, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v8, v6}, LOpenGL/GLRenderer;->setEffectShader(I)V

    .line 1415
    iget v8, v0, LSprites/CSprite;->sprFlags:I

    and-int/2addr v8, v9

    if-ne v8, v9, :cond_5

    .line 1417
    sget-object v8, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const-string v9, "fPixelWidth"

    iget v10, v0, LSprites/CSprite;->sprX2:I

    iget v11, v0, LSprites/CSprite;->sprX1:I

    sub-int/2addr v10, v11

    int-to-float v10, v10

    invoke-virtual {v8, v9, v10}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    .line 1418
    sget-object v8, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const-string v9, "fPixelHeight"

    iget v10, v0, LSprites/CSprite;->sprY2:I

    iget v11, v0, LSprites/CSprite;->sprY1:I

    sub-int/2addr v10, v11

    int-to-float v10, v10

    invoke-virtual {v8, v9, v10}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    goto :goto_2

    .line 1422
    :cond_4
    sget-object v8, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v8}, LOpenGL/GLRenderer;->removeEffectShader()V

    .line 1424
    :cond_5
    :goto_2
    iget-object v8, v0, LSprites/CSprite;->sprRout:LSprites/IDrawable;

    iget-object v9, v1, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    iget v10, v0, LSprites/CSprite;->sprX1:I

    iget v11, v0, LSprites/CSprite;->sprY1:I

    invoke-interface {v8, v0, v9, v10, v11}, LSprites/IDrawable;->spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V

    if-eq v6, v15, :cond_6

    .line 1429
    sget-object v8, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v8}, LOpenGL/GLRenderer;->removeEffectShader()V

    :cond_6
    const/4 v4, -0x1

    goto/16 :goto_7

    .line 1441
    :cond_7
    iget v8, v0, LSprites/CSprite;->sprX2:I

    if-ltz v8, :cond_6

    iget v8, v0, LSprites/CSprite;->sprY2:I

    if-ltz v8, :cond_6

    iget v8, v0, LSprites/CSprite;->sprY1:I

    sget v10, LOpenGL/GLRenderer;->limitY:I

    if-ge v8, v10, :cond_6

    iget v8, v0, LSprites/CSprite;->sprX1:I

    sget v10, LOpenGL/GLRenderer;->limitX:I

    if-ge v8, v10, :cond_6

    .line 1444
    iget-short v8, v0, LSprites/CSprite;->sprImg:S

    if-eq v8, v7, :cond_8

    .line 1446
    iget-short v7, v0, LSprites/CSprite;->sprImg:S

    .line 1447
    iget-object v5, v1, LSprites/CSpriteGen;->bank:LBanks/CImageBank;

    iget-short v8, v0, LSprites/CSprite;->sprImg:S

    invoke-virtual {v5, v8}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v5

    :cond_8
    move-object/from16 v16, v5

    move/from16 v17, v7

    if-eqz v16, :cond_e

    .line 1451
    monitor-enter v16

    .line 1453
    :try_start_0
    sget-object v18, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    monitor-enter v18
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1458
    :try_start_1
    iget v5, v0, LSprites/CSprite;->sprEffectShader:I

    if-eq v5, v6, :cond_b

    .line 1460
    iget v5, v0, LSprites/CSprite;->sprEffectShader:I

    if-eq v5, v15, :cond_9

    .line 1463
    sget-object v6, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v6, v5}, LOpenGL/GLRenderer;->setEffectShader(I)V

    .line 1464
    iget v6, v0, LSprites/CSprite;->sprFlags:I

    and-int/2addr v6, v9

    if-ne v6, v9, :cond_a

    .line 1466
    sget-object v6, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const-string v7, "fPixelWidth"

    iget v8, v0, LSprites/CSprite;->sprX2:I

    iget v9, v0, LSprites/CSprite;->sprX1:I

    sub-int/2addr v8, v9

    int-to-float v8, v8

    invoke-virtual {v6, v7, v8}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    .line 1467
    sget-object v6, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const-string v7, "fPixelHeight"

    iget v8, v0, LSprites/CSprite;->sprY2:I

    iget v9, v0, LSprites/CSprite;->sprY1:I

    sub-int/2addr v8, v9

    int-to-float v8, v8

    invoke-virtual {v6, v7, v8}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    goto :goto_3

    .line 1471
    :cond_9
    sget-object v6, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v6}, LOpenGL/GLRenderer;->removeEffectShader()V

    :cond_a
    :goto_3
    move v14, v5

    goto :goto_4

    :cond_b
    move v14, v6

    .line 1475
    :goto_4
    iget v5, v0, LSprites/CSprite;->sprFlags:I

    const/high16 v6, 0x400000

    and-int/2addr v5, v6

    if-nez v5, :cond_c

    const/4 v11, 0x1

    goto :goto_5

    :cond_c
    const/4 v11, 0x0

    .line 1477
    :goto_5
    sget-object v5, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v8, v0, LSprites/CSprite;->sprAngle:F

    iget v9, v0, LSprites/CSprite;->sprScaleX:F

    iget v10, v0, LSprites/CSprite;->sprScaleY:F

    iget v12, v0, LSprites/CSprite;->sprX:I

    iget v13, v0, LSprites/CSprite;->sprY:I

    iget v7, v0, LSprites/CSprite;->sprEffect:I

    iget v6, v0, LSprites/CSprite;->sprEffectParam:I

    move/from16 v19, v6

    move-object/from16 v6, v16

    move/from16 v20, v7

    move v7, v2

    move v3, v14

    move/from16 v14, v20

    const/4 v4, -0x1

    move/from16 v15, v19

    invoke-virtual/range {v5 .. v15}, LOpenGL/GLRenderer;->renderScaledRotatedImage2(LOpenGL/ITexture;ZFFFIIIII)V

    if-eq v3, v4, :cond_d

    .line 1480
    sget-object v5, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v5}, LOpenGL/GLRenderer;->removeEffectShader()V

    .line 1484
    :cond_d
    monitor-exit v18
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1485
    :try_start_2
    monitor-exit v16
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move v6, v3

    goto :goto_6

    :catchall_0
    move-exception v0

    .line 1484
    :try_start_3
    monitor-exit v18
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    :catchall_1
    move-exception v0

    .line 1485
    monitor-exit v16
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    :cond_e
    const/4 v4, -0x1

    :goto_6
    move-object/from16 v5, v16

    move/from16 v7, v17

    .line 1489
    :goto_7
    iget v3, v0, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v3, v3, -0x1041

    iput v3, v0, LSprites/CSprite;->sprFlags:I

    .line 1388
    :goto_8
    iget-object v0, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    const/4 v15, -0x1

    goto/16 :goto_1

    :cond_f
    const/4 v4, -0x1

    if-eq v6, v4, :cond_10

    .line 1494
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v0}, LOpenGL/GLRenderer;->removeEffectShader()V

    .line 1495
    :cond_10
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v0}, LOpenGL/GLRenderer;->resetTransformation()V

    return-void
.end method

.method public winFreeSprite(LSprites/CSprite;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "spr"
        }
    .end annotation

    .line 1560
    iget-object v0, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    if-nez v0, :cond_0

    .line 1561
    iget-object v0, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    iput-object v0, p0, LSprites/CSpriteGen;->firstSprite:LSprites/CSprite;

    goto :goto_0

    .line 1563
    :cond_0
    iget-object v0, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    iget-object v1, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    iput-object v1, v0, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 1565
    :goto_0
    iget-object v0, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    if-eqz v0, :cond_1

    .line 1566
    iget-object v0, p1, LSprites/CSprite;->objNext:LSprites/CSprite;

    iget-object p1, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    iput-object p1, v0, LSprites/CSprite;->objPrev:LSprites/CSprite;

    goto :goto_1

    .line 1568
    :cond_1
    iget-object p1, p1, LSprites/CSprite;->objPrev:LSprites/CSprite;

    iput-object p1, p0, LSprites/CSpriteGen;->lastSprite:LSprites/CSprite;

    :goto_1
    return-void
.end method

.method public winSetColMode(S)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    .line 1573
    iput-short p1, p0, LSprites/CSpriteGen;->colMode:S

    return-void
.end method
