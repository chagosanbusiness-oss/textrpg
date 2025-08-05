.class public LSprites/CSprite;
.super Ljava/lang/Object;
.source "CSprite.java"


# static fields
.field public static final EFFECTFLAG_ANTIALIAS:I = 0x20000000

.field public static final EFFECTFLAG_TRANSPARENT:I = 0x10000000

.field public static final EFFECT_SEMITRANSP:I = 0x1

.field public static final SF_ANTIALIASING:I = 0x20000000

.field public static final SF_BACKGROUND:I = 0x80000

.field public static final SF_COLBOX:I = 0x100

.field public static final SF_DISABLED:I = 0x800

.field public static final SF_FADE:I = 0x8000

.field public static final SF_FILLBACK:I = 0x400

.field public static final SF_HIDDEN:I = 0x80

.field public static final SF_INACTIF:I = 0x8

.field public static final SF_NOHOTSPOT:I = 0x400000

.field public static final SF_NOSAVE:I = 0x200

.field public static final SF_OBSTACLE:I = 0x10000

.field public static final SF_OWNERCOLMASK:I = 0x800000

.field public static final SF_OWNERDRAW:I = 0x2000

.field public static final SF_OWNERSAVE:I = 0x4000

.field public static final SF_PLATFORM:I = 0x20000

.field public static final SF_PRIVATE:I = 0x4

.field public static final SF_RAMBO:I = 0x1

.field public static final SF_REAF:I = 0x40

.field public static final SF_REAFINT:I = 0x1000

.field public static final SF_ROTATE_ANTIA:I = 0x200000

.field public static final SF_SCALE_RESAMPLE:I = 0x100000

.field public static final SF_TOHIDE:I = 0x10

.field public static final SF_TOKILL:I = 0x20

.field public static final SF_UPDATECOLLIST:I = 0x10000000


# instance fields
.field bank:LBanks/CImageBank;

.field public objNext:LSprites/CSprite;

.field public objPrev:LSprites/CSprite;

.field public sprAngle:F

.field public sprEffect:I

.field public sprEffectParam:I

.field public sprEffectShader:I

.field public sprExtraInfo:LObjects/CObject;

.field public sprFlags:I

.field public sprImg:S

.field public sprImgNew:S

.field public sprLayer:S

.field public sprRout:LSprites/IDrawable;

.field public sprScaleX:F

.field public sprScaleY:F

.field public sprX:I

.field public sprX1:I

.field public sprX1new:I

.field public sprX2:I

.field public sprX2new:I

.field public sprXnew:I

.field public sprY:I

.field public sprY1:I

.field public sprY1new:I

.field public sprY2:I

.field public sprY2new:I

.field public sprYnew:I

.field public sprZOrder:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 68
    iput-object v0, p0, LSprites/CSprite;->objNext:LSprites/CSprite;

    return-void
.end method

.method public constructor <init>(LBanks/CImageBank;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, LSprites/CSprite;->objPrev:LSprites/CSprite;

    .line 68
    iput-object v0, p0, LSprites/CSprite;->objNext:LSprites/CSprite;

    .line 142
    iput-object p1, p0, LSprites/CSprite;->bank:LBanks/CImageBank;

    const/4 p1, -0x1

    .line 144
    iput p1, p0, LSprites/CSprite;->sprEffectShader:I

    return-void
.end method


# virtual methods
.method public calcBoundingBox(SIIFFFLServices/CRect;)V
    .locals 6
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
            "newImg",
            "newX",
            "newY",
            "newAngle",
            "newScaleX",
            "newScaleY",
            "prc"
        }
    .end annotation

    const/4 v0, 0x0

    .line 445
    iput v0, p7, LServices/CRect;->bottom:I

    iput v0, p7, LServices/CRect;->right:I

    iput v0, p7, LServices/CRect;->top:I

    iput v0, p7, LServices/CRect;->left:I

    .line 448
    iget-object v1, p0, LSprites/CSprite;->bank:LBanks/CImageBank;

    invoke-virtual {v1, p1}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 452
    :cond_0
    invoke-virtual {p1}, LBanks/CImage;->getWidth()I

    move-result v1

    .line 453
    invoke-virtual {p1}, LBanks/CImage;->getHeight()I

    move-result v2

    .line 456
    iget v3, p0, LSprites/CSprite;->sprFlags:I

    const/high16 v4, 0x400000

    and-int/2addr v3, v4

    if-nez v3, :cond_1

    .line 458
    invoke-virtual {p1}, LBanks/CImage;->getYSpot()I

    move-result v3

    .line 459
    invoke-virtual {p1}, LBanks/CImage;->getXSpot()I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v4, p4, v4

    if-nez v4, :cond_4

    cmpl-float p4, p5, v5

    if-nez p4, :cond_2

    sub-int/2addr p2, p1

    .line 468
    iput p2, p7, LServices/CRect;->left:I

    .line 469
    iget p1, p7, LServices/CRect;->left:I

    add-int/2addr p1, v1

    iput p1, p7, LServices/CRect;->right:I

    goto :goto_1

    :cond_2
    int-to-float p1, p1

    mul-float p1, p1, p5

    float-to-int p1, p1

    sub-int/2addr p2, p1

    .line 475
    iput p2, p7, LServices/CRect;->left:I

    .line 476
    iget p1, p7, LServices/CRect;->left:I

    int-to-float p2, v1

    mul-float p2, p2, p5

    float-to-int p2, p2

    add-int/2addr p1, p2

    iput p1, p7, LServices/CRect;->right:I

    :goto_1
    cmpl-float p1, p6, v5

    if-nez p1, :cond_3

    sub-int/2addr p3, v3

    .line 482
    iput p3, p7, LServices/CRect;->top:I

    .line 483
    iget p1, p7, LServices/CRect;->top:I

    add-int/2addr p1, v2

    iput p1, p7, LServices/CRect;->bottom:I

    goto/16 :goto_4

    :cond_3
    int-to-float p1, v3

    mul-float p1, p1, p6

    float-to-int p1, p1

    sub-int/2addr p3, p1

    .line 489
    iput p3, p7, LServices/CRect;->top:I

    .line 490
    iget p1, p7, LServices/CRect;->top:I

    int-to-float p2, v2

    mul-float p2, p2, p6

    float-to-int p2, p2

    add-int/2addr p1, p2

    iput p1, p7, LServices/CRect;->bottom:I

    goto/16 :goto_4

    :cond_4
    cmpl-float v4, p5, v5

    if-eqz v4, :cond_5

    int-to-float p1, p1

    mul-float p1, p1, p5

    float-to-int p1, p1

    int-to-float v1, v1

    mul-float v1, v1, p5

    float-to-int v1, v1

    :cond_5
    cmpl-float p5, p6, v5

    if-eqz p5, :cond_6

    int-to-float p5, v3

    mul-float p5, p5, p6

    float-to-int v3, p5

    int-to-float p5, v2

    mul-float p5, p5, p6

    float-to-int v2, p5

    :cond_6
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v2, v2, -0x1

    const/high16 p5, 0x42b40000    # 90.0f

    cmpl-float p5, p4, p5

    if-nez p5, :cond_7

    neg-int p4, v1

    neg-int p1, p1

    move v1, p4

    move v0, v2

    :goto_2
    const/4 p4, 0x0

    const/4 p5, 0x0

    goto :goto_3

    :cond_7
    const/high16 p5, 0x43340000    # 180.0f

    cmpl-float p5, p4, p5

    if-nez p5, :cond_8

    neg-int p4, v2

    neg-int p5, v1

    neg-int p1, p1

    neg-int p6, v3

    move v3, p1

    move p1, p6

    const/4 v1, 0x0

    goto :goto_3

    :cond_8
    const/high16 p5, 0x43870000    # 270.0f

    cmpl-float p5, p4, p5

    if-nez p5, :cond_9

    neg-int p4, v2

    neg-int v3, v3

    move v0, p4

    goto :goto_2

    :cond_9
    float-to-double p4, p4

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    .line 561
    invoke-static {p4, p5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p4, p4, v4

    const-wide v4, 0x4066800000000000L    # 180.0

    div-double/2addr p4, v4

    .line 562
    invoke-static {p4, p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float p6, v4

    .line 563
    invoke-static {p4, p5}, Ljava/lang/Math;->sin(D)D

    move-result-wide p4

    double-to-float p4, p4

    int-to-float p1, p1

    mul-float p5, p1, p6

    int-to-float v0, v3

    mul-float v3, v0, p4

    add-float/2addr p5, v3

    float-to-int v3, p5

    mul-float v0, v0, p6

    mul-float p1, p1, p4

    sub-float/2addr v0, p1

    float-to-int p1, v0

    int-to-float p5, v2

    mul-float v0, p5, p4

    float-to-int v0, v0

    int-to-float v1, v1

    mul-float p4, p4, v1

    float-to-int p4, p4

    neg-int p4, p4

    mul-float p5, p5, p6

    float-to-int p5, p5

    mul-float v1, v1, p6

    float-to-int p6, v1

    move v1, p4

    move p4, p5

    move p5, p6

    :goto_3
    add-int p6, v0, p5

    add-int v2, p4, v1

    sub-int/2addr p2, v3

    sub-int/2addr p3, p1

    add-int/2addr v0, p2

    add-int/2addr p4, p3

    add-int/2addr p6, p2

    add-int/2addr v2, p3

    add-int/2addr p5, p2

    add-int/2addr v1, p3

    .line 588
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->left:I

    .line 589
    iget p1, p7, LServices/CRect;->left:I

    invoke-static {p1, p6}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->left:I

    .line 590
    iget p1, p7, LServices/CRect;->left:I

    invoke-static {p1, p5}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->left:I

    .line 592
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->right:I

    .line 593
    iget p1, p7, LServices/CRect;->right:I

    invoke-static {p1, p6}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->right:I

    .line 594
    iget p1, p7, LServices/CRect;->right:I

    invoke-static {p1, p5}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->right:I

    .line 596
    iget p1, p7, LServices/CRect;->right:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, LServices/CRect;->right:I

    .line 598
    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->top:I

    .line 599
    iget p1, p7, LServices/CRect;->top:I

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->top:I

    .line 600
    iget p1, p7, LServices/CRect;->top:I

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->top:I

    .line 602
    invoke-static {p3, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->bottom:I

    .line 603
    iget p1, p7, LServices/CRect;->bottom:I

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->bottom:I

    .line 604
    iget p1, p7, LServices/CRect;->bottom:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p7, LServices/CRect;->bottom:I

    .line 606
    iget p1, p7, LServices/CRect;->bottom:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p7, LServices/CRect;->bottom:I

    :goto_4
    return-void
.end method

.method public draw()V
    .locals 14

    .line 614
    iget v0, p0, LSprites/CSprite;->sprX2:I

    if-ltz v0, :cond_7

    iget v0, p0, LSprites/CSprite;->sprY2:I

    if-ltz v0, :cond_7

    iget v0, p0, LSprites/CSprite;->sprY1:I

    sget v1, LOpenGL/GLRenderer;->limitY:I

    if-gt v0, v1, :cond_7

    iget v0, p0, LSprites/CSprite;->sprX1:I

    sget v1, LOpenGL/GLRenderer;->limitX:I

    if-le v0, v1, :cond_0

    goto/16 :goto_2

    .line 621
    :cond_0
    iget-object v0, p0, LSprites/CSprite;->bank:LBanks/CImageBank;

    iget-short v1, p0, LSprites/CSprite;->sprImg:S

    invoke-virtual {v0, v1}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 625
    :cond_1
    monitor-enter v0

    .line 627
    :try_start_0
    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 632
    :try_start_1
    iget v2, p0, LSprites/CSprite;->sprEffectShader:I

    const/4 v13, -0x1

    if-eq v2, v13, :cond_2

    .line 633
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v3, p0, LSprites/CSprite;->sprEffectShader:I

    invoke-virtual {v2, v3}, LOpenGL/GLRenderer;->setEffectShader(I)V

    .line 634
    iget v2, p0, LSprites/CSprite;->sprFlags:I

    const/16 v3, 0x40

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_3

    .line 635
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const-string v3, "fPixelWidth"

    iget v4, p0, LSprites/CSprite;->sprX2:I

    iget v5, p0, LSprites/CSprite;->sprX1:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    .line 636
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const-string v3, "fPixelHeight"

    iget v4, p0, LSprites/CSprite;->sprY2:I

    iget v5, p0, LSprites/CSprite;->sprY1:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    goto :goto_0

    .line 640
    :cond_2
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v2}, LOpenGL/GLRenderer;->removeEffectShader()V

    .line 643
    :cond_3
    :goto_0
    iget v2, p0, LSprites/CSprite;->sprFlags:I

    const/high16 v3, 0x400000

    and-int/2addr v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_4

    const/4 v8, 0x1

    goto :goto_1

    :cond_4
    const/4 v8, 0x0

    .line 645
    :goto_1
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v5, v5, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v5, v5, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v5, v5, 0x1000

    if-eqz v5, :cond_5

    const/4 v4, 0x1

    :cond_5
    iget v5, p0, LSprites/CSprite;->sprAngle:F

    iget v6, p0, LSprites/CSprite;->sprScaleX:F

    iget v7, p0, LSprites/CSprite;->sprScaleY:F

    iget v9, p0, LSprites/CSprite;->sprX:I

    iget v10, p0, LSprites/CSprite;->sprY:I

    iget v11, p0, LSprites/CSprite;->sprEffect:I

    iget v12, p0, LSprites/CSprite;->sprEffectParam:I

    move-object v3, v0

    invoke-virtual/range {v2 .. v12}, LOpenGL/GLRenderer;->renderScaledRotatedImage2(LOpenGL/ITexture;ZFFFIIIII)V

    .line 647
    iget v2, p0, LSprites/CSprite;->sprEffectShader:I

    if-eq v2, v13, :cond_6

    .line 648
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v2}, LOpenGL/GLRenderer;->removeEffectShader()V

    .line 649
    :cond_6
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 650
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_0
    move-exception v2

    .line 649
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2

    :catchall_1
    move-exception v1

    .line 650
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1

    :cond_7
    :goto_2
    return-void
.end method

.method public getSpriteAngle()F
    .locals 1

    .line 215
    iget v0, p0, LSprites/CSprite;->sprAngle:F

    return v0
.end method

.method public getSpriteAngleAntiA()Z
    .locals 2

    .line 219
    iget v0, p0, LSprites/CSprite;->sprFlags:I

    const/high16 v1, 0x200000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getSpriteFlags()I
    .locals 1

    .line 162
    iget v0, p0, LSprites/CSprite;->sprFlags:I

    return v0
.end method

.method public getSpriteLayer()I
    .locals 1

    .line 153
    iget-short v0, p0, LSprites/CSprite;->sprLayer:S

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getSpriteRect()LServices/CRect;
    .locals 2

    .line 228
    new-instance v0, LServices/CRect;

    invoke-direct {v0}, LServices/CRect;-><init>()V

    .line 229
    iget v1, p0, LSprites/CSprite;->sprX1new:I

    iput v1, v0, LServices/CRect;->left:I

    .line 230
    iget v1, p0, LSprites/CSprite;->sprX2new:I

    iput v1, v0, LServices/CRect;->right:I

    .line 231
    iget v1, p0, LSprites/CSprite;->sprY1new:I

    iput v1, v0, LServices/CRect;->top:I

    .line 232
    iget v1, p0, LSprites/CSprite;->sprY2new:I

    iput v1, v0, LServices/CRect;->bottom:I

    return-object v0
.end method

.method public getSpriteScaleResample()Z
    .locals 2

    .line 206
    iget v0, p0, LSprites/CSprite;->sprFlags:I

    const/high16 v1, 0x100000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getSpriteScaleX()F
    .locals 1

    .line 198
    iget v0, p0, LSprites/CSprite;->sprScaleX:F

    return v0
.end method

.method public getSpriteScaleY()F
    .locals 1

    .line 202
    iget v0, p0, LSprites/CSprite;->sprScaleY:F

    return v0
.end method

.method public killSpriteZone()V
    .locals 0

    return-void
.end method

.method public setSpriteColFlag(I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "colMode"
        }
    .end annotation

    .line 179
    iget v0, p0, LSprites/CSprite;->sprFlags:I

    and-int/lit8 v1, v0, 0x1

    and-int/lit8 v0, v0, -0x2

    or-int/2addr p1, v0

    .line 180
    iput p1, p0, LSprites/CSprite;->sprFlags:I

    return v1
.end method

.method public setSpriteFlags(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dwNewFlags"
        }
    .end annotation

    .line 167
    iget v0, p0, LSprites/CSprite;->sprFlags:I

    .line 168
    iput p1, p0, LSprites/CSprite;->sprFlags:I

    return v0
.end method

.method public updateBoundingBox()V
    .locals 14

    .line 239
    iget-object v0, p0, LSprites/CSprite;->bank:LBanks/CImageBank;

    iget-short v1, p0, LSprites/CSprite;->sprImgNew:S

    invoke-virtual {v0, v1}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v0

    if-nez v0, :cond_0

    .line 242
    iget v0, p0, LSprites/CSprite;->sprXnew:I

    iput v0, p0, LSprites/CSprite;->sprX1new:I

    add-int/lit8 v0, v0, 0x1

    .line 243
    iput v0, p0, LSprites/CSprite;->sprX2new:I

    .line 244
    iget v0, p0, LSprites/CSprite;->sprYnew:I

    iput v0, p0, LSprites/CSprite;->sprY1new:I

    add-int/lit8 v0, v0, 0x1

    .line 245
    iput v0, p0, LSprites/CSprite;->sprY2new:I

    return-void

    .line 249
    :cond_0
    invoke-virtual {v0}, LBanks/CImage;->getWidth()I

    move-result v1

    .line 250
    invoke-virtual {v0}, LBanks/CImage;->getHeight()I

    move-result v2

    .line 253
    iget v3, p0, LSprites/CSprite;->sprFlags:I

    const/high16 v4, 0x400000

    and-int/2addr v3, v4

    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 255
    invoke-virtual {v0}, LBanks/CImage;->getYSpot()I

    move-result v3

    .line 256
    invoke-virtual {v0}, LBanks/CImage;->getXSpot()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 260
    :goto_0
    iget v5, p0, LSprites/CSprite;->sprAngle:F

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    cmpl-float v6, v5, v6

    if-nez v6, :cond_4

    .line 263
    iget v4, p0, LSprites/CSprite;->sprScaleX:F

    cmpl-float v5, v4, v7

    if-nez v5, :cond_2

    .line 265
    iget v4, p0, LSprites/CSprite;->sprXnew:I

    sub-int/2addr v4, v0

    iput v4, p0, LSprites/CSprite;->sprX1new:I

    add-int/2addr v4, v1

    .line 266
    iput v4, p0, LSprites/CSprite;->sprX2new:I

    goto :goto_1

    .line 272
    :cond_2
    iget v5, p0, LSprites/CSprite;->sprXnew:I

    int-to-float v0, v0

    mul-float v0, v0, v4

    float-to-int v0, v0

    sub-int/2addr v5, v0

    iput v5, p0, LSprites/CSprite;->sprX1new:I

    int-to-float v0, v1

    mul-float v0, v0, v4

    float-to-int v0, v0

    add-int/2addr v5, v0

    .line 273
    iput v5, p0, LSprites/CSprite;->sprX2new:I

    .line 277
    :goto_1
    iget v0, p0, LSprites/CSprite;->sprScaleY:F

    cmpl-float v1, v0, v7

    if-nez v1, :cond_3

    .line 279
    iget v0, p0, LSprites/CSprite;->sprYnew:I

    sub-int/2addr v0, v3

    iput v0, p0, LSprites/CSprite;->sprY1new:I

    add-int/2addr v0, v2

    .line 280
    iput v0, p0, LSprites/CSprite;->sprY2new:I

    goto/16 :goto_4

    .line 286
    :cond_3
    iget v1, p0, LSprites/CSprite;->sprYnew:I

    int-to-float v3, v3

    mul-float v3, v3, v0

    float-to-int v3, v3

    sub-int/2addr v1, v3

    iput v1, p0, LSprites/CSprite;->sprY1new:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    float-to-int v0, v2

    add-int/2addr v1, v0

    .line 287
    iput v1, p0, LSprites/CSprite;->sprY2new:I

    goto/16 :goto_4

    .line 297
    :cond_4
    iget v6, p0, LSprites/CSprite;->sprScaleX:F

    cmpl-float v8, v6, v7

    if-eqz v8, :cond_5

    int-to-float v0, v0

    mul-float v0, v0, v6

    float-to-int v0, v0

    int-to-float v1, v1

    mul-float v1, v1, v6

    float-to-int v1, v1

    .line 305
    :cond_5
    iget v6, p0, LSprites/CSprite;->sprScaleY:F

    cmpl-float v7, v6, v7

    if-eqz v7, :cond_6

    int-to-float v3, v3

    mul-float v3, v3, v6

    float-to-int v3, v3

    int-to-float v2, v2

    mul-float v2, v2, v6

    float-to-int v2, v2

    :cond_6
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v2, v2, -0x1

    const/high16 v6, 0x42b40000    # 90.0f

    cmpl-float v6, v5, v6

    if-nez v6, :cond_7

    neg-int v1, v1

    neg-int v0, v0

    :goto_2
    move v5, v1

    move v4, v2

    const/4 v1, 0x0

    const/4 v2, 0x0

    goto :goto_3

    :cond_7
    const/high16 v6, 0x43340000    # 180.0f

    cmpl-float v6, v5, v6

    if-nez v6, :cond_8

    neg-int v2, v2

    neg-int v1, v1

    neg-int v0, v0

    neg-int v3, v3

    const/4 v5, 0x0

    move v13, v3

    move v3, v0

    move v0, v13

    goto :goto_3

    :cond_8
    const/high16 v6, 0x43870000    # 270.0f

    cmpl-float v6, v5, v6

    if-nez v6, :cond_9

    neg-int v2, v2

    neg-int v3, v3

    goto :goto_2

    :cond_9
    float-to-double v4, v5

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    .line 364
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    const-wide v6, 0x4066800000000000L    # 180.0

    div-double/2addr v4, v6

    .line 365
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 366
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    int-to-float v0, v0

    mul-float v5, v0, v6

    int-to-float v3, v3

    mul-float v7, v3, v4

    add-float/2addr v5, v7

    float-to-int v5, v5

    mul-float v3, v3, v6

    mul-float v0, v0, v4

    sub-float/2addr v3, v0

    float-to-int v0, v3

    int-to-float v2, v2

    mul-float v3, v2, v4

    float-to-int v3, v3

    int-to-float v1, v1

    mul-float v4, v4, v1

    float-to-int v4, v4

    neg-int v4, v4

    mul-float v2, v2, v6

    float-to-int v2, v2

    mul-float v1, v1, v6

    float-to-int v1, v1

    move v13, v4

    move v4, v3

    move v3, v5

    move v5, v13

    :goto_3
    add-int v6, v4, v1

    add-int v7, v2, v5

    .line 408
    iget v8, p0, LSprites/CSprite;->sprXnew:I

    sub-int v9, v8, v3

    .line 409
    iget v10, p0, LSprites/CSprite;->sprYnew:I

    sub-int v11, v10, v0

    sub-int v12, v8, v3

    add-int/2addr v4, v12

    sub-int v12, v10, v0

    add-int/2addr v2, v12

    sub-int v12, v8, v3

    add-int/2addr v6, v12

    sub-int v12, v10, v0

    add-int/2addr v7, v12

    sub-int/2addr v8, v3

    add-int/2addr v1, v8

    sub-int/2addr v10, v0

    add-int/2addr v5, v10

    .line 418
    invoke-static {v9, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprX1new:I

    .line 419
    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprX1new:I

    .line 420
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprX1new:I

    .line 422
    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprX2new:I

    .line 423
    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprX2new:I

    .line 424
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprX2new:I

    add-int/lit8 v0, v0, 0x1

    .line 426
    iput v0, p0, LSprites/CSprite;->sprX2new:I

    .line 428
    invoke-static {v11, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprY1new:I

    .line 429
    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprY1new:I

    .line 430
    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprY1new:I

    .line 432
    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprY2new:I

    .line 433
    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprY2new:I

    .line 434
    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, LSprites/CSprite;->sprY2new:I

    add-int/lit8 v0, v0, 0x1

    .line 436
    iput v0, p0, LSprites/CSprite;->sprY2new:I

    :goto_4
    return-void
.end method
