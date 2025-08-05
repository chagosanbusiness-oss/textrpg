.class public LOI/COCQBackdrop;
.super LOI/COC;
.source "COCQBackdrop.java"

# interfaces
.implements LSprites/IDrawable;


# static fields
.field public static final FILLTYPE_GRADIENT:S = 0x2s

.field public static final FILLTYPE_MOTIF:S = 0x3s

.field public static final FILLTYPE_NONE:S = 0x0s

.field public static final FILLTYPE_SOLID:S = 0x1s

.field public static final GRADIENT_HORIZONTAL:S = 0x0s

.field public static final GRADIENT_VERTICAL:S = 0x1s

.field public static final LINEF_INVX:S = 0x1s

.field public static final LINEF_INVY:S = 0x2s

.field public static final SHAPE_ELLIPSE:S = 0x3s

.field public static final SHAPE_LINE:S = 0x1s

.field public static final SHAPE_NONE:S = 0x0s

.field public static final SHAPE_RECTANGLE:S = 0x2s


# instance fields
.field public ocBorderColor:I

.field public ocBorderSize:S

.field public ocColor1:I

.field public ocColor2:I

.field private ocEffect:LObjects/CEffectEx;

.field public ocEffectShader:I

.field public ocFillType:S

.field public ocGradientFlags:I

.field public ocImage:S

.field public ocLineFlags:S

.field public ocShape:S

.field public pCOI:LOI/COI;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, LOI/COC;-><init>()V

    return-void
.end method


# virtual methods
.method public enumElements(LBanks/IEnum;LBanks/IEnum;)V
    .locals 1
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

    .line 112
    iget-short p2, p0, LOI/COCQBackdrop;->ocFillType:S

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    if-eqz p1, :cond_0

    .line 116
    iget-short p2, p0, LOI/COCQBackdrop;->ocImage:S

    invoke-interface {p1, p2}, LBanks/IEnum;->enumerate(S)S

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 119
    iput-short p1, p0, LOI/COCQBackdrop;->ocImage:S

    :cond_0
    return-void
.end method

.method public load(LServices/CFile;SLOI/COI;)V
    .locals 1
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

    .line 73
    iput-object p3, p0, LOI/COCQBackdrop;->pCOI:LOI/COI;

    const/4 p2, 0x4

    .line 75
    invoke-virtual {p1, p2}, LServices/CFile;->skipBytes(I)I

    .line 76
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LOI/COCQBackdrop;->ocObstacleType:S

    .line 77
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LOI/COCQBackdrop;->ocColMode:S

    .line 78
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p2

    iput p2, p0, LOI/COCQBackdrop;->ocCx:I

    .line 79
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p2

    iput p2, p0, LOI/COCQBackdrop;->ocCy:I

    .line 80
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LOI/COCQBackdrop;->ocBorderSize:S

    .line 81
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result p2

    iput p2, p0, LOI/COCQBackdrop;->ocBorderColor:I

    .line 82
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LOI/COCQBackdrop;->ocShape:S

    .line 84
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LOI/COCQBackdrop;->ocFillType:S

    .line 85
    iget-short p3, p0, LOI/COCQBackdrop;->ocShape:S

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    .line 87
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LOI/COCQBackdrop;->ocLineFlags:S

    goto :goto_0

    :cond_0
    if-eq p2, v0, :cond_3

    const/4 p3, 0x2

    if-eq p2, p3, :cond_2

    const/4 p3, 0x3

    if-eq p2, p3, :cond_1

    goto :goto_0

    .line 102
    :cond_1
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LOI/COCQBackdrop;->ocImage:S

    goto :goto_0

    .line 97
    :cond_2
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result p2

    iput p2, p0, LOI/COCQBackdrop;->ocColor1:I

    .line 98
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result p2

    iput p2, p0, LOI/COCQBackdrop;->ocColor2:I

    .line 99
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LOI/COCQBackdrop;->ocGradientFlags:I

    goto :goto_0

    .line 94
    :cond_3
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result p1

    iput p1, p0, LOI/COCQBackdrop;->ocColor2:I

    iput p1, p0, LOI/COCQBackdrop;->ocColor1:I

    :goto_0
    return-void
.end method

.method public spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V
    .locals 16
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

    move-object/from16 v1, p0

    .line 128
    iget v0, v1, LOI/COCQBackdrop;->ocCx:I

    .line 129
    iget v12, v1, LOI/COCQBackdrop;->ocCy:I

    .line 133
    sget-object v13, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    monitor-enter v13

    .line 135
    :try_start_0
    iget-short v2, v1, LOI/COCQBackdrop;->ocFillType:S

    const/4 v3, 0x3

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-eq v2, v15, :cond_3

    if-eq v2, v14, :cond_3

    if-eq v2, v3, :cond_0

    goto/16 :goto_2

    .line 138
    :cond_0
    iget-short v2, v1, LOI/COCQBackdrop;->ocImage:S

    move-object/from16 v4, p2

    invoke-virtual {v4, v2}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v4

    .line 140
    iget-short v2, v1, LOI/COCQBackdrop;->ocShape:S

    if-eq v2, v14, :cond_2

    if-eq v2, v3, :cond_1

    goto/16 :goto_2

    .line 148
    :cond_1
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v3, v1, LOI/COCQBackdrop;->pCOI:LOI/COI;

    iget v8, v3, LOI/COI;->oiInkEffect:I

    iget-object v3, v1, LOI/COCQBackdrop;->pCOI:LOI/COI;

    iget v9, v3, LOI/COI;->oiInkEffectParam:I

    move-object v3, v4

    move/from16 v4, p3

    move/from16 v5, p4

    move v6, v0

    move v7, v12

    invoke-virtual/range {v2 .. v9}, LOpenGL/GLRenderer;->renderPatternEllipse(LOpenGL/ITexture;IIIIII)V

    goto :goto_2

    .line 143
    :cond_2
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v3, v1, LOI/COCQBackdrop;->pCOI:LOI/COI;

    iget v8, v3, LOI/COI;->oiInkEffect:I

    iget-object v3, v1, LOI/COCQBackdrop;->pCOI:LOI/COI;

    iget v9, v3, LOI/COI;->oiInkEffectParam:I

    move-object v3, v4

    move/from16 v4, p3

    move/from16 v5, p4

    move v6, v0

    move v7, v12

    invoke-virtual/range {v2 .. v9}, LOpenGL/GLRenderer;->renderPattern(LOpenGL/ITexture;IIIIII)V

    goto :goto_2

    .line 157
    :cond_3
    iget-short v2, v1, LOI/COCQBackdrop;->ocShape:S

    const/4 v4, 0x0

    if-ne v2, v14, :cond_5

    .line 159
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v7, v1, LOI/COCQBackdrop;->ocColor1:I

    iget v8, v1, LOI/COCQBackdrop;->ocColor2:I

    iget v3, v1, LOI/COCQBackdrop;->ocGradientFlags:I

    and-int/2addr v3, v15

    if-eqz v3, :cond_4

    const/4 v9, 0x1

    goto :goto_0

    :cond_4
    const/4 v9, 0x0

    :goto_0
    iget-object v3, v1, LOI/COCQBackdrop;->pCOI:LOI/COI;

    iget v10, v3, LOI/COI;->oiInkEffect:I

    iget-object v3, v1, LOI/COCQBackdrop;->pCOI:LOI/COI;

    iget v11, v3, LOI/COI;->oiInkEffectParam:I

    move/from16 v3, p3

    move/from16 v4, p4

    move v5, v0

    move v6, v12

    .line 160
    invoke-virtual/range {v2 .. v11}, LOpenGL/GLRenderer;->renderGradient(IIIIIIZII)V

    goto :goto_2

    :cond_5
    if-ne v2, v3, :cond_7

    .line 165
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v7, v1, LOI/COCQBackdrop;->ocColor1:I

    iget v8, v1, LOI/COCQBackdrop;->ocColor2:I

    iget v3, v1, LOI/COCQBackdrop;->ocGradientFlags:I

    and-int/2addr v3, v15

    if-eqz v3, :cond_6

    const/4 v9, 0x1

    goto :goto_1

    :cond_6
    const/4 v9, 0x0

    :goto_1
    iget-object v3, v1, LOI/COCQBackdrop;->pCOI:LOI/COI;

    iget v10, v3, LOI/COI;->oiInkEffect:I

    iget-object v3, v1, LOI/COCQBackdrop;->pCOI:LOI/COI;

    iget v11, v3, LOI/COI;->oiInkEffectParam:I

    move/from16 v3, p3

    move/from16 v4, p4

    move v5, v0

    move v6, v12

    .line 166
    invoke-virtual/range {v2 .. v11}, LOpenGL/GLRenderer;->renderGradientEllipse(IIIIIIZII)V

    .line 173
    :cond_7
    :goto_2
    iget-short v2, v1, LOI/COCQBackdrop;->ocBorderSize:S

    if-lez v2, :cond_c

    .line 175
    iget-short v2, v1, LOI/COCQBackdrop;->ocShape:S

    if-eq v2, v15, :cond_9

    if-eq v2, v14, :cond_8

    goto :goto_5

    .line 193
    :cond_8
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v7, v1, LOI/COCQBackdrop;->ocBorderColor:I

    iget-short v8, v1, LOI/COCQBackdrop;->ocBorderSize:S

    move/from16 v3, p3

    move/from16 v4, p4

    move v5, v0

    move v6, v12

    invoke-virtual/range {v2 .. v8}, LOpenGL/GLRenderer;->renderRect(IIIIII)V

    goto :goto_5

    .line 179
    :cond_9
    iget-short v2, v1, LOI/COCQBackdrop;->ocLineFlags:S

    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_a

    add-int v3, p3, v0

    neg-int v0, v0

    move v5, v3

    goto :goto_3

    :cond_a
    move/from16 v5, p3

    :goto_3
    and-int/2addr v2, v14

    if-eqz v2, :cond_b

    add-int v2, p4, v12

    neg-int v12, v12

    move v6, v2

    goto :goto_4

    :cond_b
    move/from16 v6, p4

    .line 189
    :goto_4
    sget-object v4, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    add-int v7, v5, v0

    add-int v8, v6, v12

    iget v9, v1, LOI/COCQBackdrop;->ocBorderColor:I

    iget-short v10, v1, LOI/COCQBackdrop;->ocBorderSize:S

    invoke-virtual/range {v4 .. v10}, LOpenGL/GLRenderer;->renderLine(IIIIII)V

    .line 201
    :cond_c
    :goto_5
    monitor-exit v13

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
