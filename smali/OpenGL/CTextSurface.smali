.class public LOpenGL/CTextSurface;
.super Ljava/lang/Object;
.source "CTextSurface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LOpenGL/CTextSurface$CTextTexture;
    }
.end annotation


# instance fields
.field public Imgheight:I

.field public Imgwidth:I

.field app:LApplication/CRunApp;

.field public density:I

.field drawOffset:I

.field effect:I

.field effectParam:I

.field public height:I

.field private layout:Landroid/text/StaticLayout;

.field prevColor:I

.field prevFlags:S

.field prevFont:LServices/CFontInfo;

.field prevText:Ljava/lang/String;

.field private spannable:Landroid/text/SpannableStringBuilder;

.field public textBitmap:Landroid/graphics/Bitmap;

.field public textCanvas:Landroid/graphics/Canvas;

.field public textPaint:Landroid/text/TextPaint;

.field textTexture:LOpenGL/CTextSurface$CTextTexture;

.field public txtAngle:F

.field public txtEffectShader:I

.field public txtScaleX:F

.field public txtScaleY:F

.field public txtShadowColor:I

.field public txtShadowEnabled:Z

.field public txtShadowRadius:F

.field public txtShadowdX:F

.field public txtShadowdY:F

.field public txtSpotX:I

.field public txtSpotY:I

.field public width:I


# direct methods
.method public constructor <init>(LApplication/CRunApp;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "app",
            "width",
            "height"
        }
    .end annotation

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    iput-object p1, p0, LOpenGL/CTextSurface;->app:LApplication/CRunApp;

    .line 128
    invoke-static {}, LServices/CServices;->deviceDensity()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, LOpenGL/CTextSurface;->density:I

    .line 130
    iput p2, p0, LOpenGL/CTextSurface;->width:I

    iput p2, p0, LOpenGL/CTextSurface;->Imgwidth:I

    .line 131
    iput p3, p0, LOpenGL/CTextSurface;->height:I

    iput p3, p0, LOpenGL/CTextSurface;->Imgheight:I

    .line 133
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1}, Landroid/text/TextPaint;-><init>()V

    iput-object p1, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    .line 136
    invoke-direct {p0, p2, p3}, LOpenGL/CTextSurface;->createTextBitmap(II)V

    const-string p1, ""

    .line 138
    iput-object p1, p0, LOpenGL/CTextSurface;->prevText:Ljava/lang/String;

    const/4 p1, 0x0

    .line 139
    iput-short p1, p0, LOpenGL/CTextSurface;->prevFlags:S

    const/4 p2, 0x0

    .line 140
    iput-object p2, p0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    .line 141
    iput p1, p0, LOpenGL/CTextSurface;->prevColor:I

    .line 143
    iput p1, p0, LOpenGL/CTextSurface;->drawOffset:I

    const/4 p2, 0x0

    .line 146
    iput p2, p0, LOpenGL/CTextSurface;->txtAngle:F

    const/high16 p3, 0x3f800000    # 1.0f

    .line 147
    iput p3, p0, LOpenGL/CTextSurface;->txtScaleX:F

    .line 148
    iput p3, p0, LOpenGL/CTextSurface;->txtScaleY:F

    .line 149
    iput p1, p0, LOpenGL/CTextSurface;->txtSpotX:I

    .line 150
    iput p1, p0, LOpenGL/CTextSurface;->txtSpotY:I

    .line 151
    iput-boolean p1, p0, LOpenGL/CTextSurface;->txtShadowEnabled:Z

    .line 152
    iput p2, p0, LOpenGL/CTextSurface;->txtShadowRadius:F

    .line 153
    iput p2, p0, LOpenGL/CTextSurface;->txtShadowdX:F

    .line 154
    iput p2, p0, LOpenGL/CTextSurface;->txtShadowdY:F

    .line 155
    iput p1, p0, LOpenGL/CTextSurface;->txtShadowColor:I

    return-void
.end method

.method private createTextBitmap(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bmpWidth",
            "bmpHeight"
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, LOpenGL/CTextSurface;->recycle()V

    mul-int v0, p1, p2

    .line 117
    iget v1, p0, LOpenGL/CTextSurface;->density:I

    mul-int v0, v0, v1

    int-to-long v0, v0

    invoke-static {v0, v1}, LServices/CServices;->checkFitsInMemoryAndCollect(J)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    const/4 p2, 0x0

    .line 119
    invoke-virtual {p1, p2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 120
    iget-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    if-nez p1, :cond_0

    .line 121
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1}, Landroid/graphics/Canvas;-><init>()V

    iput-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    :cond_0
    return-void
.end method


# virtual methods
.method public draw(IIII)V
    .locals 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "effect",
            "effectParam"
        }
    .end annotation

    move-object v0, p0

    .line 536
    iget-object v1, v0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, LOpenGL/CTextSurface$CTextTexture;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 537
    :cond_0
    invoke-virtual {p0}, LOpenGL/CTextSurface;->updateTexture()V

    .line 545
    :cond_1
    iget-object v1, v0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    invoke-virtual {v1}, LOpenGL/CTextSurface$CTextTexture;->getXSpot()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_3

    iget-object v1, v0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    invoke-virtual {v1}, LOpenGL/CTextSurface$CTextTexture;->getYSpot()I

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v10, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v10, 0x1

    :goto_1
    move/from16 v1, p3

    and-int/lit16 v4, v1, 0xfff

    const/16 v5, 0xd

    if-eq v4, v5, :cond_4

    if-nez v4, :cond_4

    const/16 v1, 0xe

    const/16 v13, 0xe

    goto :goto_2

    :cond_4
    move v13, v1

    .line 552
    :goto_2
    sget-object v4, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v5, v0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_5

    const/4 v6, 0x1

    goto :goto_3

    :cond_5
    const/4 v6, 0x0

    :goto_3
    iget v7, v0, LOpenGL/CTextSurface;->txtAngle:F

    iget v8, v0, LOpenGL/CTextSurface;->txtScaleX:F

    iget v9, v0, LOpenGL/CTextSurface;->txtScaleY:F

    iget v1, v0, LOpenGL/CTextSurface;->txtSpotX:I

    add-int v11, p1, v1

    iget v1, v0, LOpenGL/CTextSurface;->drawOffset:I

    add-int v1, p2, v1

    iget v2, v0, LOpenGL/CTextSurface;->txtSpotY:I

    add-int v12, v1, v2

    move/from16 v14, p4

    invoke-virtual/range {v4 .. v14}, LOpenGL/GLRenderer;->renderScaledRotatedImage2(LOpenGL/ITexture;ZFFFIIIII)V

    return-void
.end method

.method public enableShadow(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bShadow"
        }
    .end annotation

    .line 612
    iput-boolean p1, p0, LOpenGL/CTextSurface;->txtShadowEnabled:Z

    return-void
.end method

.method public getHeight()I
    .locals 1

    .line 581
    iget v0, p0, LOpenGL/CTextSurface;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 577
    iget v0, p0, LOpenGL/CTextSurface;->width:I

    return v0
.end method

.method public manualClear(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 530
    iget-object v0, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const v1, 0xffffff

    and-int/2addr p1, v1

    .line 531
    invoke-virtual {v0, p1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    :cond_0
    return-void
.end method

.method public manualDrawText(Ljava/lang/String;SLServices/CRect;ILServices/CFontInfo;Z)V
    .locals 15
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
            "s",
            "flags",
            "rect",
            "color",
            "font",
            "dynamic"
        }
    .end annotation

    move-object v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    .line 274
    iget-object v4, v0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-nez v4, :cond_0

    .line 275
    iget v4, v0, LOpenGL/CTextSurface;->Imgwidth:I

    iget v5, v0, LOpenGL/CTextSurface;->Imgheight:I

    invoke-direct {p0, v4, v5}, LOpenGL/CTextSurface;->createTextBitmap(II)V

    .line 276
    iget-object v4, v0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-nez v4, :cond_0

    return-void

    .line 279
    :cond_0
    iget-object v4, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    if-nez v4, :cond_2

    .line 280
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4}, Landroid/graphics/Canvas;-><init>()V

    iput-object v4, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    if-nez v4, :cond_1

    return-void

    .line 283
    :cond_1
    iget-object v5, v0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_2

    .line 284
    invoke-virtual {v4, v5}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    :cond_2
    const-string v4, "\\r"

    const-string v5, ""

    move-object/from16 v6, p1

    .line 287
    invoke-virtual {v6, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 289
    iget v4, v2, LServices/CRect;->right:I

    iget v5, v2, LServices/CRect;->left:I

    sub-int/2addr v4, v5

    .line 290
    iget v5, v2, LServices/CRect;->bottom:I

    iget v7, v2, LServices/CRect;->top:I

    sub-int/2addr v5, v7

    .line 292
    invoke-static {v6}, LServices/CServices;->containsRtlChars(Ljava/lang/String;)Z

    move-result v7

    invoke-static {v1, v7}, LServices/CServices;->textAlignment(IZ)Landroid/text/Layout$Alignment;

    move-result-object v9

    .line 294
    iget-object v7, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    sget-object v8, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v8, v8, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v8, v8, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v8, v8, 0x1000

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-eqz v8, :cond_3

    const/4 v8, 0x1

    goto :goto_0

    :cond_3
    const/4 v8, 0x0

    :goto_0
    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 295
    iget-object v7, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    const/high16 v8, -0x1000000

    or-int v8, p4, v8

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setColor(I)V

    .line 296
    iget-object v7, v0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    invoke-virtual {v3, v7}, LServices/CFontInfo;->equals(LServices/CFontInfo;)Z

    move-result v7

    if-eqz v7, :cond_4

    iget-object v7, v0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    iget-object v7, v7, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    if-eqz v7, :cond_4

    iget-object v7, v0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    iget-object v7, v7, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    iget-object v8, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    .line 298
    invoke-virtual {v8}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v8

    if-eq v7, v8, :cond_5

    .line 299
    :cond_4
    invoke-virtual/range {p5 .. p5}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    .line 300
    iput-object v3, v0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    .line 302
    :cond_5
    iget-object v7, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    iget-object v8, v0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    iget-object v8, v8, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 303
    iget-object v7, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    iget v8, v3, LServices/CFontInfo;->lfHeight:I

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 305
    iget-object v7, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 306
    iget-boolean v7, v0, LOpenGL/CTextSurface;->txtShadowEnabled:Z

    if-eqz v7, :cond_6

    .line 307
    iget-object v7, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    iget v8, v0, LOpenGL/CTextSurface;->txtShadowRadius:F

    iget v10, v0, LOpenGL/CTextSurface;->txtShadowdX:F

    iget v11, v0, LOpenGL/CTextSurface;->txtShadowdY:F

    iget v12, v0, LOpenGL/CTextSurface;->txtShadowColor:I

    invoke-virtual {v7, v8, v10, v11, v12}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 309
    :cond_6
    iget-object v7, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v7, v13}, Landroid/text/TextPaint;->setFilterBitmap(Z)V

    .line 311
    iget-byte v3, v3, LServices/CFontInfo;->lfUnderline:B

    if-eqz v3, :cond_7

    .line 312
    iget-object v3, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v3, v13}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    goto :goto_1

    .line 314
    :cond_7
    iget-object v3, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v3, v14}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 316
    :goto_1
    sget-short v3, LServices/CServices;->DT_SINGLELINE:S

    and-int/2addr v3, v1

    if-eqz v3, :cond_8

    .line 317
    iget-object v3, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 319
    :cond_8
    iget-object v7, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const/4 v12, 0x0

    move v8, v4

    .line 320
    invoke-static/range {v6 .. v12}, LServices/CServices;->FSStaticLayout(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)Landroid/text/StaticLayout;

    move-result-object v3

    iput-object v3, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    if-nez v3, :cond_9

    return-void

    .line 324
    :cond_9
    iget-object v3, v0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    .line 325
    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    float-to-double v6, v3

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v6, v8

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v3, v6

    if-gez v3, :cond_a

    goto :goto_2

    :cond_a
    const/4 v3, 0x0

    .line 328
    :goto_2
    iget-object v6, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v6}, Landroid/text/StaticLayout;->getHeight()I

    move-result v6

    .line 329
    iget-object v7, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v7}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v7

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v7, :cond_c

    .line 332
    iget-object v9, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v9, v8}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v9

    iget-object v10, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v10, v8}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v10

    sub-int/2addr v9, v10

    div-int v10, v6, v7

    if-le v9, v10, :cond_b

    .line 333
    iget-object v6, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v6, v8}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v6

    iget-object v9, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v9, v8}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v9

    sub-int/2addr v6, v9

    mul-int v6, v6, v7

    int-to-float v6, v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    :cond_b
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_c
    if-eqz p6, :cond_d

    .line 337
    sget-short v7, LServices/CServices;->DT_BOTTOM:S

    and-int/2addr v7, v1

    if-nez v7, :cond_d

    sget-short v7, LServices/CServices;->DT_VCENTER:S

    and-int/2addr v7, v1

    if-nez v7, :cond_d

    .line 339
    iget-object v6, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v6}, Landroid/text/StaticLayout;->getHeight()I

    move-result v6

    .line 340
    iput v4, v0, LOpenGL/CTextSurface;->width:I

    :cond_d
    if-eqz p6, :cond_12

    .line 343
    iget v7, v0, LOpenGL/CTextSurface;->Imgheight:I

    if-lt v7, v6, :cond_e

    iget v7, v0, LOpenGL/CTextSurface;->Imgwidth:I

    iget-object v8, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v8}, Landroid/text/StaticLayout;->getWidth()I

    move-result v8

    if-ge v7, v8, :cond_12

    .line 345
    :cond_e
    iget-object v2, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getHeight()I

    move-result v2

    invoke-virtual {p0, v4, v2, v13}, LOpenGL/CTextSurface;->resize(IIZ)V

    .line 346
    iget-object v2, v0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-nez v2, :cond_f

    return-void

    .line 349
    :cond_f
    iget-object v4, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v4, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 351
    iget-object v2, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    iget-object v4, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2, v4}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 360
    sget-short v2, LServices/CServices;->DT_BOTTOM:S

    and-int/2addr v2, v1

    if-eqz v2, :cond_10

    neg-int v1, v3

    .line 361
    iget-object v2, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getHeight()I

    move-result v2

    sub-int/2addr v2, v5

    sub-int/2addr v1, v2

    iput v1, v0, LOpenGL/CTextSurface;->drawOffset:I

    goto/16 :goto_5

    .line 362
    :cond_10
    sget-short v2, LServices/CServices;->DT_VCENTER:S

    and-int/2addr v1, v2

    if-eqz v1, :cond_11

    neg-int v1, v3

    .line 363
    iget-object v2, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getHeight()I

    move-result v2

    sub-int/2addr v2, v5

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, v0, LOpenGL/CTextSurface;->drawOffset:I

    goto :goto_5

    :cond_11
    neg-int v1, v3

    .line 365
    iput v1, v0, LOpenGL/CTextSurface;->drawOffset:I

    goto :goto_5

    .line 369
    :cond_12
    iget-object v4, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    iget-object v7, v0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v7}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 370
    iget-object v4, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v4}, Landroid/graphics/Canvas;->save()I

    .line 371
    iput v14, v0, LOpenGL/CTextSurface;->drawOffset:I

    .line 380
    sget-short v4, LServices/CServices;->DT_BOTTOM:S

    and-int/2addr v4, v1

    if-eqz v4, :cond_13

    .line 381
    iget-object v1, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    iget v4, v2, LServices/CRect;->left:I

    int-to-float v4, v4

    iget v2, v2, LServices/CRect;->bottom:I

    sub-int/2addr v6, v3

    sub-int/2addr v2, v6

    int-to-float v2, v2

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_4

    .line 382
    :cond_13
    sget-short v4, LServices/CServices;->DT_VCENTER:S

    and-int/2addr v1, v4

    if-eqz v1, :cond_14

    .line 383
    iget-object v1, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    iget v4, v2, LServices/CRect;->left:I

    int-to-float v4, v4

    iget v2, v2, LServices/CRect;->top:I

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v2, v5

    div-int/lit8 v6, v6, 0x2

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v6, v3

    sub-int/2addr v2, v6

    int-to-float v2, v2

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_4

    .line 385
    :cond_14
    iget-object v1, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    iget v4, v2, LServices/CRect;->left:I

    int-to-float v4, v4

    iget v2, v2, LServices/CRect;->top:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 388
    :goto_4
    iget-object v1, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    iget v2, v0, LOpenGL/CTextSurface;->Imgwidth:I

    iget v3, v0, LOpenGL/CTextSurface;->Imgheight:I

    invoke-virtual {v1, v14, v14, v2, v3}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 390
    iget-object v1, v0, LOpenGL/CTextSurface;->layout:Landroid/text/StaticLayout;

    iget-object v2, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v2}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 392
    iget-object v1, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 394
    :goto_5
    iget-object v1, v0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public manualDrawTextEllipsis(Ljava/lang/String;SLServices/CRect;ILServices/CFontInfo;ZI)V
    .locals 5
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
            "s",
            "flags",
            "rect",
            "color",
            "font",
            "dynamic",
            "ellipsis_mode"
        }
    .end annotation

    .line 400
    iget-object p6, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    if-nez p6, :cond_0

    .line 401
    new-instance p6, Landroid/graphics/Canvas;

    invoke-direct {p6}, Landroid/graphics/Canvas;-><init>()V

    iput-object p6, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    .line 404
    iget-object v0, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 405
    invoke-virtual {p6, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 408
    :cond_0
    iget p6, p3, LServices/CRect;->right:I

    iget v0, p3, LServices/CRect;->left:I

    sub-int/2addr p6, v0

    .line 409
    iget v0, p3, LServices/CRect;->bottom:I

    iget v1, p3, LServices/CRect;->top:I

    sub-int/2addr v0, v1

    .line 411
    invoke-static {p1}, LServices/CServices;->containsRtlChars(Ljava/lang/String;)Z

    move-result v1

    invoke-static {p2, v1}, LServices/CServices;->textAlignment(IZ)Landroid/text/Layout$Alignment;

    .line 413
    new-instance v1, Landroid/widget/TextView;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 417
    invoke-static {p6, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p6

    .line 418
    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 419
    invoke-virtual {v1, p6, v2}, Landroid/widget/TextView;->measure(II)V

    .line 421
    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p6

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, p6, v2}, Landroid/widget/TextView;->layout(IIII)V

    .line 423
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/high16 p6, -0x1000000

    or-int/2addr p4, p6

    .line 424
    invoke-virtual {v1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 425
    invoke-virtual {p5}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    move-result-object p4

    invoke-virtual {v1, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 426
    iget p4, p5, LServices/CFontInfo;->lfHeight:I

    int-to-float p4, p4

    invoke-virtual {v1, v3, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p4, 0x2

    const/4 p5, 0x1

    if-nez p7, :cond_1

    .line 430
    sget-object p6, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, p6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    goto :goto_0

    :cond_1
    if-ne p7, p5, :cond_2

    .line 434
    sget-object p6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, p6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    goto :goto_0

    :cond_2
    if-ne p7, p4, :cond_3

    .line 438
    sget-object p6, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, p6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 444
    :cond_3
    :goto_0
    sget-short p6, LServices/CServices;->DT_CENTER:S

    and-int/2addr p6, p2

    const/4 v2, 0x3

    const/4 v4, 0x5

    if-eqz p6, :cond_4

    const/4 v2, 0x1

    goto :goto_2

    .line 447
    :cond_4
    invoke-static {p1}, LServices/CServices;->containsRtlChars(Ljava/lang/String;)Z

    move-result p6

    if-nez p6, :cond_5

    .line 449
    sget-short p6, LServices/CServices;->DT_RIGHT:S

    and-int/2addr p6, p2

    if-eqz p6, :cond_7

    goto :goto_1

    .line 456
    :cond_5
    sget-short p6, LServices/CServices;->DT_RIGHT:S

    and-int/2addr p6, p2

    if-eqz p6, :cond_6

    goto :goto_2

    :cond_6
    :goto_1
    const/4 v2, 0x5

    .line 465
    :cond_7
    :goto_2
    sget-short p6, LServices/CServices;->DT_BOTTOM:S

    and-int/2addr p6, p2

    if-eqz p6, :cond_8

    or-int/lit8 p6, v2, 0x50

    goto :goto_3

    .line 467
    :cond_8
    sget-short p6, LServices/CServices;->DT_VCENTER:S

    and-int/2addr p6, p2

    if-eqz p6, :cond_9

    or-int/lit8 p6, v2, 0x10

    goto :goto_3

    :cond_9
    or-int/lit8 p6, v2, 0x30

    .line 472
    :goto_3
    invoke-virtual {v1, p6}, Landroid/widget/TextView;->setGravity(I)V

    .line 473
    invoke-virtual {v1, p5}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 477
    sget-short p6, LServices/CServices;->DT_SINGLELINE:S

    and-int/2addr p6, p2

    if-nez p6, :cond_a

    .line 478
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    goto :goto_4

    .line 481
    :cond_a
    sget p6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt p6, v2, :cond_b

    .line 482
    invoke-virtual {v1, p5}, Landroid/widget/TextView;->setMaxLines(I)V

    goto :goto_4

    :cond_b
    if-nez p7, :cond_c

    .line 486
    invoke-virtual {v1, p4}, Landroid/widget/TextView;->setMaxLines(I)V

    goto :goto_4

    .line 488
    :cond_c
    invoke-virtual {v1, p5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 491
    :goto_4
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 494
    iget-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    iget-object p5, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p5}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 495
    iget-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 497
    iget p1, p3, LServices/CRect;->left:I

    .line 499
    sget-short p5, LServices/CServices;->DT_BOTTOM:S

    and-int/2addr p5, p2

    if-eqz p5, :cond_d

    .line 500
    iget-object p2, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    int-to-float p1, p1

    iget p3, p3, LServices/CRect;->bottom:I

    invoke-virtual {v1}, Landroid/widget/TextView;->getHeight()I

    move-result p4

    sub-int/2addr p3, p4

    int-to-float p3, p3

    invoke-virtual {p2, p1, p3}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_5

    .line 501
    :cond_d
    sget-short p5, LServices/CServices;->DT_VCENTER:S

    and-int/2addr p2, p5

    if-eqz p2, :cond_e

    .line 502
    iget-object p2, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    int-to-float p1, p1

    iget p3, p3, LServices/CRect;->top:I

    div-int/2addr v0, p4

    add-int/2addr p3, v0

    invoke-virtual {v1}, Landroid/widget/TextView;->getHeight()I

    move-result p5

    div-int/2addr p5, p4

    sub-int/2addr p3, p5

    int-to-float p3, p3

    invoke-virtual {p2, p1, p3}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_5

    .line 504
    :cond_e
    iget-object p2, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    int-to-float p1, p1

    iget p3, p3, LServices/CRect;->top:I

    int-to-float p3, p3

    invoke-virtual {p2, p1, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 506
    :goto_5
    iget-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    iget p2, p0, LOpenGL/CTextSurface;->Imgwidth:I

    iget p3, p0, LOpenGL/CTextSurface;->Imgheight:I

    invoke-virtual {p1, v3, v3, p2, p3}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 508
    iget-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    .line 509
    iget-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 510
    iget-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public measureText(Ljava/lang/String;SLServices/CFontInfo;LServices/CRect;I)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "flags",
            "font",
            "rect",
            "newWidth"
        }
    .end annotation

    .line 184
    iget-object v0, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "\\r"

    const-string v1, ""

    .line 187
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 189
    iget-object p1, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 190
    iget-object p1, p0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    invoke-virtual {p3, p1}, LServices/CFontInfo;->equals(LServices/CFontInfo;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 191
    iget-object p1, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {p3}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 192
    :cond_1
    iget-object p1, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    iget v1, p3, LServices/CFontInfo;->lfHeight:I

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 194
    iget-byte p1, p3, LServices/CFontInfo;->lfUnderline:B

    const/4 p3, 0x0

    if-eqz p1, :cond_2

    .line 195
    iget-object p1, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    goto :goto_0

    .line 197
    :cond_2
    iget-object p1, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, p3}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    :goto_0
    if-nez p5, :cond_3

    .line 201
    iget p5, p0, LOpenGL/CTextSurface;->width:I

    goto :goto_1

    :cond_3
    const/4 p1, -0x1

    if-ne p5, p1, :cond_4

    .line 203
    iget-object p1, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p1

    float-to-int p5, p1

    .line 205
    :cond_4
    :goto_1
    invoke-static {v2}, LServices/CServices;->containsRtlChars(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p2, p1}, LServices/CServices;->textAlignment(IZ)Landroid/text/Layout$Alignment;

    move-result-object v5

    .line 206
    iget-object v3, p0, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v4, p5

    .line 207
    invoke-static/range {v2 .. v8}, LServices/CServices;->FSStaticLayout(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)Landroid/text/StaticLayout;

    move-result-object p1

    if-nez p1, :cond_5

    return-void

    .line 212
    :cond_5
    invoke-virtual {p1}, Landroid/text/StaticLayout;->getHeight()I

    move-result p2

    .line 213
    invoke-virtual {p1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v0

    :goto_2
    if-ge p3, v0, :cond_7

    .line 215
    invoke-virtual {p1, p3}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v1

    invoke-virtual {p1, p3}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v2

    sub-int/2addr v1, v2

    div-int v2, p2, v0

    if-le v1, v2, :cond_6

    .line 216
    invoke-virtual {p1, p3}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result p2

    invoke-virtual {p1, p3}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v1

    sub-int/2addr p2, v1

    mul-int p2, p2, v0

    int-to-float p2, p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    :cond_6
    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 220
    :cond_7
    iget p1, p4, LServices/CRect;->top:I

    add-int/2addr p1, p2

    iget p3, p4, LServices/CRect;->bottom:I

    if-gt p1, p3, :cond_8

    .line 221
    iget p1, p4, LServices/CRect;->bottom:I

    iget p2, p4, LServices/CRect;->top:I

    sub-int p2, p1, p2

    .line 223
    :cond_8
    iget p1, p4, LServices/CRect;->top:I

    add-int/2addr p1, p2

    iput p1, p4, LServices/CRect;->bottom:I

    .line 224
    iget p1, p4, LServices/CRect;->left:I

    add-int/2addr p1, p5

    iput p1, p4, LServices/CRect;->right:I

    return-void
.end method

.method public recycle()V
    .locals 2

    .line 558
    iget-object v0, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 560
    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 561
    iput-object v1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    .line 564
    :cond_0
    iget-object v0, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 566
    iget-object v0, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 567
    iput-object v1, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    .line 570
    :cond_1
    iget-object v0, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    if-eqz v0, :cond_2

    .line 571
    invoke-virtual {v0}, LOpenGL/CTextSurface$CTextTexture;->destroy()V

    .line 572
    :cond_2
    iput-object v1, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    return-void
.end method

.method public resize(IIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "backingOnly"
        }
    .end annotation

    if-nez p3, :cond_0

    .line 160
    iput p1, p0, LOpenGL/CTextSurface;->width:I

    .line 161
    iput p2, p0, LOpenGL/CTextSurface;->height:I

    .line 164
    :cond_0
    iget-object p3, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    if-lt p3, p1, :cond_1

    iget-object p3, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    if-lt p3, p2, :cond_1

    return-void

    .line 168
    :cond_1
    sget p3, LRuntime/SurfaceView;->maxSize:I

    if-lt p1, p3, :cond_2

    sget p1, LRuntime/SurfaceView;->maxSize:I

    :cond_2
    iput p1, p0, LOpenGL/CTextSurface;->Imgwidth:I

    .line 169
    sget p1, LRuntime/SurfaceView;->maxSize:I

    if-lt p2, p1, :cond_3

    sget p2, LRuntime/SurfaceView;->maxSize:I

    :cond_3
    iput p2, p0, LOpenGL/CTextSurface;->Imgheight:I

    .line 173
    :try_start_0
    iget p1, p0, LOpenGL/CTextSurface;->Imgwidth:I

    invoke-direct {p0, p1, p2}, LOpenGL/CTextSurface;->createTextBitmap(II)V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "Text too big to create ..."

    .line 175
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 176
    iput-object p1, p0, LOpenGL/CTextSurface;->textCanvas:Landroid/graphics/Canvas;

    .line 177
    iput-object p1, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    :goto_0
    return-void
.end method

.method public setAngle(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "angle"
        }
    .end annotation

    .line 586
    rem-int/lit16 p1, p1, 0x168

    int-to-float p1, p1

    iput p1, p0, LOpenGL/CTextSurface;->txtAngle:F

    return-void
.end method

.method public setDimension(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "w",
            "h"
        }
    .end annotation

    .line 228
    iput p1, p0, LOpenGL/CTextSurface;->width:I

    iput p1, p0, LOpenGL/CTextSurface;->Imgwidth:I

    .line 229
    iput p2, p0, LOpenGL/CTextSurface;->height:I

    iput p2, p0, LOpenGL/CTextSurface;->Imgheight:I

    return-void
.end method

.method public setHotSpot(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "spotX",
            "spotY"
        }
    .end annotation

    .line 601
    iput p1, p0, LOpenGL/CTextSurface;->txtSpotX:I

    .line 602
    iput p2, p0, LOpenGL/CTextSurface;->txtSpotY:I

    .line 603
    iget-object p2, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    if-eqz p2, :cond_0

    .line 605
    invoke-virtual {p2, p1}, LOpenGL/CTextSurface$CTextTexture;->setXSpot(I)V

    .line 606
    iget-object p1, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    iget p2, p0, LOpenGL/CTextSurface;->txtSpotY:I

    invoke-virtual {p1, p2}, LOpenGL/CTextSurface$CTextTexture;->setYSpot(I)V

    :cond_0
    return-void
.end method

.method public setScaleX(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scalex"
        }
    .end annotation

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 591
    iput p1, p0, LOpenGL/CTextSurface;->txtScaleX:F

    return-void
.end method

.method public setScaleY(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scaley"
        }
    .end annotation

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 596
    iput p1, p0, LOpenGL/CTextSurface;->txtScaleY:F

    return-void
.end method

.method public setShadowValues(FFFI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "radius",
            "dx",
            "dy",
            "color"
        }
    .end annotation

    .line 616
    iput p1, p0, LOpenGL/CTextSurface;->txtShadowRadius:F

    .line 617
    iput p2, p0, LOpenGL/CTextSurface;->txtShadowdX:F

    .line 618
    iput p3, p0, LOpenGL/CTextSurface;->txtShadowdY:F

    const/high16 p1, -0x1000000

    or-int/2addr p1, p4

    .line 619
    iput p1, p0, LOpenGL/CTextSurface;->txtShadowColor:I

    return-void
.end method

.method public setText(Ljava/lang/String;SILServices/CFontInfo;Z)Z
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
            "s",
            "flags",
            "color",
            "font",
            "dynamic"
        }
    .end annotation

    .line 234
    iget-object v0, p0, LOpenGL/CTextSurface;->prevText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, LOpenGL/CTextSurface;->prevColor:I

    if-ne p3, v0, :cond_0

    iget-short v0, p0, LOpenGL/CTextSurface;->prevFlags:S

    if-ne p2, v0, :cond_0

    iget-object v0, p0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    invoke-virtual {p4, v0}, LServices/CFontInfo;->equals(LServices/CFontInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 237
    :cond_0
    iget-object v0, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 238
    iget v0, p0, LOpenGL/CTextSurface;->Imgwidth:I

    iget v2, p0, LOpenGL/CTextSurface;->Imgheight:I

    invoke-direct {p0, v0, v2}, LOpenGL/CTextSurface;->createTextBitmap(II)V

    .line 239
    iget-object v0, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    return v1

    .line 243
    :cond_1
    invoke-virtual {p4}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    .line 244
    iput-object p4, p0, LOpenGL/CTextSurface;->prevFont:LServices/CFontInfo;

    .line 245
    iput-object p1, p0, LOpenGL/CTextSurface;->prevText:Ljava/lang/String;

    .line 246
    iput p3, p0, LOpenGL/CTextSurface;->prevColor:I

    .line 247
    iput-short p2, p0, LOpenGL/CTextSurface;->prevFlags:S

    const-string v0, "\\r"

    const-string v2, ""

    .line 249
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 250
    iget-object p1, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    const v0, 0xffffff

    and-int/2addr v0, p3

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 252
    new-instance v6, LServices/CRect;

    invoke-direct {v6}, LServices/CRect;-><init>()V

    .line 254
    iput v1, v6, LServices/CRect;->left:I

    .line 256
    iget p1, p0, LOpenGL/CTextSurface;->Imgwidth:I

    iget v0, p0, LOpenGL/CTextSurface;->width:I

    if-le p1, v0, :cond_2

    .line 257
    iput p1, v6, LServices/CRect;->right:I

    goto :goto_0

    .line 259
    :cond_2
    iput v0, v6, LServices/CRect;->right:I

    .line 261
    :goto_0
    iput v1, v6, LServices/CRect;->top:I

    .line 263
    iget p1, p0, LOpenGL/CTextSurface;->Imgheight:I

    iget v0, p0, LOpenGL/CTextSurface;->height:I

    if-le p1, v0, :cond_3

    .line 264
    iput p1, v6, LServices/CRect;->bottom:I

    goto :goto_1

    .line 266
    :cond_3
    iput v0, v6, LServices/CRect;->bottom:I

    :goto_1
    move-object v3, p0

    move v5, p2

    move v7, p3

    move-object v8, p4

    move v9, p5

    .line 268
    invoke-virtual/range {v3 .. v9}, LOpenGL/CTextSurface;->manualDrawText(Ljava/lang/String;SLServices/CRect;ILServices/CFontInfo;Z)V

    .line 269
    invoke-virtual {p0}, LOpenGL/CTextSurface;->updateTexture()V

    const/4 p1, 0x1

    return p1
.end method

.method public updateTexture()V
    .locals 3

    .line 515
    iget-object v0, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LOpenGL/CTextSurface$CTextTexture;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 516
    iget-object v0, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    new-instance v1, Ljava/lang/ref/WeakReference;

    iget-object v2, p0, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, LOpenGL/CTextSurface$CTextTexture;->updateWith(Ljava/lang/ref/WeakReference;Z)V

    goto :goto_0

    .line 519
    :cond_0
    new-instance v0, LOpenGL/CTextSurface$CTextTexture;

    invoke-direct {v0, p0}, LOpenGL/CTextSurface$CTextTexture;-><init>(LOpenGL/CTextSurface;)V

    iput-object v0, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    .line 521
    :goto_0
    iget-object v0, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    if-eqz v0, :cond_1

    .line 523
    iget v1, p0, LOpenGL/CTextSurface;->txtSpotX:I

    invoke-virtual {v0, v1}, LOpenGL/CTextSurface$CTextTexture;->setXSpot(I)V

    .line 524
    iget-object v0, p0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    iget v1, p0, LOpenGL/CTextSurface;->txtSpotY:I

    invoke-virtual {v0, v1}, LOpenGL/CTextSurface$CTextTexture;->setYSpot(I)V

    :cond_1
    return-void
.end method
