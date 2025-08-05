.class public LObjects/CLives;
.super LObjects/CObject;
.source "CLives.java"


# instance fields
.field public displayFlags:I

.field public rsBoxCx:I

.field public rsBoxCy:I

.field public rsColor1:I

.field public rsFont:S

.field public rsPlayer:S

.field public rsValue:LExpressions/CValue;

.field public textSurface:LOpenGL/CTextSurface;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, LObjects/CObject;-><init>()V

    return-void
.end method


# virtual methods
.method public display()V
    .locals 1

    .line 101
    iget-object v0, p0, LObjects/CLives;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->displayRoutine()V

    return-void
.end method

.method public draw()V
    .locals 21

    move-object/from16 v0, p0

    .line 237
    iget-object v1, v0, LObjects/CLives;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    if-nez v1, :cond_0

    return-void

    .line 241
    :cond_0
    iget-object v1, v0, LObjects/CLives;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 242
    iget-object v2, v0, LObjects/CLives;->ros:LSprites/CRSpr;

    iget v2, v2, LSprites/CRSpr;->rsEffect:I

    .line 243
    iget-object v3, v0, LObjects/CLives;->ros:LSprites/CRSpr;

    iget v11, v3, LSprites/CRSpr;->rsEffectParam:I

    .line 244
    iget-object v3, v0, LObjects/CLives;->ros:LSprites/CRSpr;

    iget v12, v3, LSprites/CRSpr;->rsEffectShader:I

    .line 246
    iget-object v3, v0, LObjects/CLives;->rsValue:LExpressions/CValue;

    invoke-virtual {v3}, LExpressions/CValue;->getInt()I

    move-result v3

    .line 247
    iget v4, v0, LObjects/CLives;->displayFlags:I

    invoke-static {v3, v4}, LServices/CServices;->intToString(II)Ljava/lang/String;

    move-result-object v13

    .line 250
    iget-short v4, v1, LOI/CDefCounters;->odDisplayType:S

    const/4 v5, 0x1

    const/4 v14, 0x0

    if-eq v4, v5, :cond_6

    const/4 v5, 0x4

    if-eq v4, v5, :cond_3

    const/4 v3, 0x5

    if-eq v4, v3, :cond_1

    goto/16 :goto_6

    .line 310
    :cond_1
    iget-short v3, v0, LObjects/CLives;->rsFont:S

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 313
    iget-short v3, v1, LOI/CDefCounters;->odFont:S

    .line 315
    :cond_2
    iget-object v1, v0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v1, v3}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object v1

    .line 317
    sget-short v3, LServices/CServices;->DT_RIGHT:S

    sget-short v4, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v3, v4

    sget-short v4, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v3, v4

    int-to-short v7, v3

    .line 318
    iget-object v3, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->bottom:I

    iget-object v4, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->top:I

    sub-int/2addr v3, v4

    if-eqz v3, :cond_e

    .line 320
    iget-object v5, v0, LObjects/CLives;->textSurface:LOpenGL/CTextSurface;

    iget v8, v0, LObjects/CLives;->rsColor1:I

    invoke-virtual {v1}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object v9

    const/4 v10, 0x1

    move-object v6, v13

    invoke-virtual/range {v5 .. v10}, LOpenGL/CTextSurface;->setText(Ljava/lang/String;SILServices/CFontInfo;Z)Z

    .line 321
    iget-object v1, v0, LObjects/CLives;->textSurface:LOpenGL/CTextSurface;

    iget-object v3, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->left:I

    iget-object v4, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->top:I

    invoke-virtual {v1, v3, v4, v2, v11}, LOpenGL/CTextSurface;->draw(IIII)V

    goto/16 :goto_6

    :cond_3
    if-eqz v3, :cond_e

    .line 255
    iget-object v4, v0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v4, v4, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v5, v1, LOI/CDefCounters;->frames:[S

    aget-short v5, v5, v14

    invoke-virtual {v4, v5}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v13

    .line 256
    iget-object v4, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v15, v4, LServices/CRect;->left:I

    .line 257
    iget-object v4, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->top:I

    .line 258
    iget-object v5, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v10, v5, LServices/CRect;->right:I

    .line 259
    iget-object v5, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v9, v5, LServices/CRect;->bottom:I

    if-nez v13, :cond_4

    goto/16 :goto_6

    :cond_4
    move v8, v4

    :goto_0
    if-ge v8, v9, :cond_e

    if-lez v3, :cond_e

    move/from16 v16, v3

    move v7, v15

    :goto_1
    if-ge v7, v10, :cond_5

    if-lez v16, :cond_5

    .line 266
    iget-object v3, v0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v4, v1, LOI/CDefCounters;->frames:[S

    aget-short v4, v4, v14

    const/16 v17, 0x0

    move v5, v7

    move v6, v8

    move/from16 v18, v7

    move/from16 v7, v17

    move/from16 v17, v8

    move v8, v2

    move/from16 v19, v9

    move v9, v11

    move/from16 v20, v10

    move v10, v12

    invoke-virtual/range {v3 .. v10}, LSprites/CSpriteGen;->pasteSpriteEffect(SIIIIII)V

    .line 264
    invoke-virtual {v13}, LBanks/CImage;->getWidth()I

    move-result v3

    add-int v7, v18, v3

    add-int/lit8 v16, v16, -0x1

    move/from16 v8, v17

    move/from16 v9, v19

    move/from16 v10, v20

    goto :goto_1

    :cond_5
    move/from16 v17, v8

    move/from16 v19, v9

    move/from16 v20, v10

    .line 262
    invoke-virtual {v13}, LBanks/CImage;->getHeight()I

    move-result v3

    add-int v8, v17, v3

    move/from16 v3, v16

    move/from16 v9, v19

    move/from16 v10, v20

    goto :goto_0

    .line 272
    :cond_6
    iget-object v3, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->left:I

    .line 273
    iget-object v4, v0, LObjects/CLives;->hoRect:LServices/CRect;

    iget v15, v4, LServices/CRect;->top:I

    move/from16 v16, v3

    const/4 v10, 0x0

    .line 277
    :goto_2
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v10, v3, :cond_e

    .line 279
    invoke-virtual {v13, v10}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_7

    .line 283
    iget-object v3, v1, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xa

    aget-short v3, v3, v4

    :goto_3
    move v9, v3

    goto :goto_5

    :cond_7
    const/16 v4, 0x2e

    if-ne v3, v4, :cond_8

    .line 287
    iget-object v3, v1, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xc

    aget-short v3, v3, v4

    goto :goto_3

    :cond_8
    const/16 v4, 0x2b

    if-ne v3, v4, :cond_9

    .line 291
    iget-object v3, v1, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xb

    aget-short v3, v3, v4

    goto :goto_3

    :cond_9
    const/16 v4, 0x65

    if-eq v3, v4, :cond_c

    const/16 v4, 0x45

    if-ne v3, v4, :cond_a

    goto :goto_4

    :cond_a
    const/16 v4, 0x30

    if-lt v3, v4, :cond_b

    const/16 v4, 0x39

    if-gt v3, v4, :cond_b

    .line 299
    iget-object v4, v1, LOI/CDefCounters;->frames:[S

    add-int/lit8 v3, v3, -0x30

    aget-short v3, v4, v3

    goto :goto_3

    :cond_b
    const/4 v9, 0x0

    goto :goto_5

    .line 295
    :cond_c
    :goto_4
    iget-object v3, v1, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xd

    aget-short v3, v3, v4

    goto :goto_3

    .line 301
    :goto_5
    iget-object v3, v0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v7, 0x0

    move v4, v9

    move/from16 v5, v16

    move v6, v15

    move v8, v2

    move v14, v9

    move v9, v11

    move/from16 v18, v10

    move v10, v12

    invoke-virtual/range {v3 .. v10}, LSprites/CSpriteGen;->pasteSpriteEffect(SIIIIII)V

    .line 302
    iget-object v3, v0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v3, v14}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v3

    if-eqz v3, :cond_d

    .line 304
    invoke-virtual {v3}, LBanks/CImage;->getWidth()I

    move-result v3

    add-int v16, v16, v3

    :cond_d
    add-int/lit8 v10, v18, 0x1

    const/4 v14, 0x0

    goto :goto_2

    :cond_e
    :goto_6
    return-void
.end method

.method public getCollisionMask(I)LSprites/CMask;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getFont()LServices/CFontInfo;
    .locals 3

    .line 335
    iget-object v0, p0, LObjects/CLives;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 336
    iget-short v1, v0, LOI/CDefCounters;->odDisplayType:S

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    .line 338
    iget-short v1, p0, LObjects/CLives;->rsFont:S

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 341
    iget-short v1, v0, LOI/CDefCounters;->odFont:S

    .line 343
    :cond_0
    iget-object v0, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v0, v1}, LBanks/CFontBank;->getFontInfoFromHandle(S)LServices/CFontInfo;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFontColor()I
    .locals 1

    .line 366
    iget v0, p0, LObjects/CLives;->rsColor1:I

    return v0
.end method

.method public getZoneInfos()V
    .locals 10

    const/4 v0, 0x1

    .line 115
    iput v0, p0, LObjects/CLives;->hoImgHeight:I

    iput v0, p0, LObjects/CLives;->hoImgWidth:I

    .line 116
    iget-object v1, p0, LObjects/CLives;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    if-nez v1, :cond_0

    return-void

    .line 120
    :cond_0
    iget-object v1, p0, LObjects/CLives;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 122
    iget-object v2, p0, LObjects/CLives;->rsValue:LExpressions/CValue;

    invoke-virtual {v2}, LExpressions/CValue;->getInt()I

    move-result v2

    .line 126
    iget v3, p0, LObjects/CLives;->displayFlags:I

    invoke-static {v2, v3}, LServices/CServices;->intToString(II)Ljava/lang/String;

    move-result-object v5

    .line 127
    iget-short v3, v1, LOI/CDefCounters;->odDisplayType:S

    const/4 v4, 0x0

    if-eq v3, v0, :cond_8

    const/4 v6, 0x4

    if-eq v3, v6, :cond_4

    const/4 v0, 0x5

    if-eq v3, v0, :cond_1

    goto/16 :goto_3

    .line 192
    :cond_1
    new-instance v0, LServices/CRect;

    invoke-direct {v0}, LServices/CRect;-><init>()V

    .line 194
    iget v2, p0, LObjects/CLives;->hoX:I

    iget-object v3, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v2, v3

    iput v2, v0, LServices/CRect;->left:I

    .line 195
    iget v2, p0, LObjects/CLives;->hoY:I

    iget-object v3, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v2, v3

    iput v2, v0, LServices/CRect;->top:I

    .line 196
    iget v2, v0, LServices/CRect;->left:I

    iget v3, p0, LObjects/CLives;->rsBoxCx:I

    add-int/2addr v2, v3

    iput v2, v0, LServices/CRect;->right:I

    .line 197
    iget v2, v0, LServices/CRect;->top:I

    iget v3, p0, LObjects/CLives;->rsBoxCy:I

    add-int/2addr v2, v3

    iput v2, v0, LServices/CRect;->bottom:I

    .line 198
    iget v2, v0, LServices/CRect;->right:I

    iget v3, v0, LServices/CRect;->left:I

    sub-int/2addr v2, v3

    int-to-short v2, v2

    iput v2, p0, LObjects/CLives;->hoImgWidth:I

    .line 199
    iget v2, v0, LServices/CRect;->bottom:I

    iget v3, v0, LServices/CRect;->top:I

    sub-int/2addr v2, v3

    int-to-short v2, v2

    iput v2, p0, LObjects/CLives;->hoImgHeight:I

    .line 200
    iput v4, p0, LObjects/CLives;->hoImgYSpot:I

    iput v4, p0, LObjects/CLives;->hoImgXSpot:I

    .line 203
    iget-short v2, p0, LObjects/CLives;->rsFont:S

    const/4 v3, -0x1

    if-ne v2, v3, :cond_2

    .line 206
    iget-short v2, v1, LOI/CDefCounters;->odFont:S

    .line 208
    :cond_2
    iget-object v1, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v1, v2}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object v1

    .line 212
    sget-short v2, LServices/CServices;->DT_RIGHT:S

    sget-short v3, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v2, v3

    sget-short v3, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v2, v3

    int-to-short v6, v2

    .line 213
    iget v2, v0, LServices/CRect;->right:I

    .line 215
    new-instance v3, LServices/CRect;

    invoke-direct {v3}, LServices/CRect;-><init>()V

    .line 216
    invoke-virtual {v3, v0}, LServices/CRect;->copyRect(LServices/CRect;)V

    .line 217
    iget-object v4, p0, LObjects/CLives;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {v1}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object v7

    const/4 v9, -0x1

    move-object v8, v3

    invoke-virtual/range {v4 .. v9}, LOpenGL/CTextSurface;->measureText(Ljava/lang/String;SLServices/CFontInfo;LServices/CRect;I)V

    .line 218
    iget v1, v3, LServices/CRect;->bottom:I

    iget v4, v3, LServices/CRect;->top:I

    sub-int/2addr v1, v4

    .line 220
    iput v2, v0, LServices/CRect;->right:I

    if-eqz v1, :cond_11

    .line 223
    iget v1, v3, LServices/CRect;->right:I

    iget v2, v3, LServices/CRect;->left:I

    sub-int/2addr v1, v2

    int-to-short v1, v1

    iput v1, p0, LObjects/CLives;->hoImgWidth:I

    iput v1, p0, LObjects/CLives;->hoImgXSpot:I

    .line 224
    iget v1, p0, LObjects/CLives;->hoImgHeight:I

    iget v2, v0, LServices/CRect;->bottom:I

    iget v3, v0, LServices/CRect;->top:I

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_3

    .line 226
    iget v1, v0, LServices/CRect;->bottom:I

    iget v0, v0, LServices/CRect;->top:I

    sub-int/2addr v1, v0

    int-to-short v0, v1

    iput v0, p0, LObjects/CLives;->hoImgHeight:I

    .line 228
    :cond_3
    iget v0, p0, LObjects/CLives;->hoImgHeight:I

    iput v0, p0, LObjects/CLives;->hoImgYSpot:I

    goto/16 :goto_3

    :cond_4
    if-eqz v2, :cond_7

    .line 132
    iget-object v3, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v1, v1, LOI/CDefCounters;->frames:[S

    aget-short v1, v1, v4

    invoke-virtual {v3, v1}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v1

    if-nez v1, :cond_5

    goto/16 :goto_3

    .line 135
    :cond_5
    invoke-virtual {v1}, LBanks/CImage;->getWidth()I

    move-result v3

    mul-int v3, v3, v2

    .line 136
    iget v4, p0, LObjects/CLives;->rsBoxCx:I

    if-gt v3, v4, :cond_6

    int-to-short v0, v3

    .line 138
    iput v0, p0, LObjects/CLives;->hoImgWidth:I

    .line 139
    invoke-virtual {v1}, LBanks/CImage;->getHeight()I

    move-result v0

    iput v0, p0, LObjects/CLives;->hoImgHeight:I

    goto/16 :goto_3

    .line 143
    :cond_6
    iput v4, p0, LObjects/CLives;->hoImgWidth:I

    .line 144
    iget v3, p0, LObjects/CLives;->rsBoxCx:I

    invoke-virtual {v1}, LBanks/CImage;->getWidth()I

    move-result v4

    div-int/2addr v3, v4

    add-int/2addr v3, v2

    sub-int/2addr v3, v0

    invoke-virtual {v1}, LBanks/CImage;->getHeight()I

    move-result v0

    mul-int v3, v3, v0

    iput v3, p0, LObjects/CLives;->hoImgHeight:I

    goto/16 :goto_3

    .line 148
    :cond_7
    iput v0, p0, LObjects/CLives;->hoImgHeight:I

    iput v0, p0, LObjects/CLives;->hoImgWidth:I

    goto/16 :goto_3

    :cond_8
    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 154
    :goto_0
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v0, v6, :cond_10

    .line 156
    invoke-virtual {v5, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x2d

    if-ne v6, v7, :cond_9

    .line 160
    iget-object v6, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xa

    aget-short v6, v6, v7

    goto :goto_2

    :cond_9
    const/16 v7, 0x2e

    if-ne v6, v7, :cond_a

    .line 164
    iget-object v6, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xc

    aget-short v6, v6, v7

    goto :goto_2

    :cond_a
    const/16 v7, 0x2b

    if-ne v6, v7, :cond_b

    .line 168
    iget-object v6, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xb

    aget-short v6, v6, v7

    goto :goto_2

    :cond_b
    const/16 v7, 0x65

    if-eq v6, v7, :cond_e

    const/16 v7, 0x45

    if-ne v6, v7, :cond_c

    goto :goto_1

    :cond_c
    const/16 v7, 0x30

    if-lt v6, v7, :cond_d

    const/16 v7, 0x39

    if-gt v6, v7, :cond_d

    .line 176
    iget-object v7, v1, LOI/CDefCounters;->frames:[S

    add-int/lit8 v6, v6, -0x30

    aget-short v6, v7, v6

    goto :goto_2

    :cond_d
    const/4 v6, 0x0

    goto :goto_2

    .line 172
    :cond_e
    :goto_1
    iget-object v6, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xd

    aget-short v6, v6, v7

    .line 178
    :goto_2
    iget-object v7, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v7, v6}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v6

    if-eqz v6, :cond_f

    .line 180
    invoke-virtual {v6}, LBanks/CImage;->getWidth()I

    move-result v7

    add-int/2addr v2, v7

    .line 181
    invoke-virtual {v6}, LBanks/CImage;->getHeight()I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_f
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 184
    :cond_10
    iput v2, p0, LObjects/CLives;->hoImgWidth:I

    .line 185
    iput v3, p0, LObjects/CLives;->hoImgHeight:I

    .line 186
    iput v2, p0, LObjects/CLives;->hoImgXSpot:I

    .line 187
    iput v3, p0, LObjects/CLives;->hoImgYSpot:I

    :cond_11
    :goto_3
    return-void
.end method

.method public handle()V
    .locals 4

    .line 78
    iget-object v0, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->getLives()[I

    move-result-object v0

    .line 79
    iget-short v1, p0, LObjects/CLives;->rsPlayer:S

    if-lez v1, :cond_0

    iget-object v1, p0, LObjects/CLives;->rsValue:LExpressions/CValue;

    invoke-virtual {v1}, LExpressions/CValue;->getInt()I

    move-result v1

    iget-short v2, p0, LObjects/CLives;->rsPlayer:S

    add-int/lit8 v3, v2, -0x1

    aget v3, v0, v3

    if-eq v1, v3, :cond_0

    .line 81
    iget-object v1, p0, LObjects/CLives;->rsValue:LExpressions/CValue;

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget v0, v0, v2

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 82
    iget-object v0, p0, LObjects/CLives;->roc:LObjects/CRCom;

    iput-boolean v3, v0, LObjects/CRCom;->rcChanged:Z

    .line 84
    :cond_0
    iget-object v0, p0, LObjects/CLives;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->handle()V

    .line 85
    iget-object v0, p0, LObjects/CLives;->roc:LObjects/CRCom;

    iget-boolean v0, v0, LObjects/CRCom;->rcChanged:Z

    if-eqz v0, :cond_1

    .line 87
    iget-object v0, p0, LObjects/CLives;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 88
    invoke-virtual {p0}, LObjects/CLives;->modif()V

    :cond_1
    return-void
.end method

.method public init(LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ocPtr",
            "cob"
        }
    .end annotation

    const/4 p1, -0x1

    .line 60
    iput-short p1, p0, LObjects/CLives;->rsFont:S

    const/4 p1, 0x0

    .line 61
    iput p1, p0, LObjects/CLives;->rsColor1:I

    const/4 p1, 0x1

    .line 62
    iput p1, p0, LObjects/CLives;->hoImgHeight:I

    iput p1, p0, LObjects/CLives;->hoImgWidth:I

    .line 64
    iget-object p2, p0, LObjects/CLives;->hoCommon:LOI/CObjectCommon;

    iget-object p2, p2, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 65
    iget v0, p2, LOI/CDefCounters;->odCx:I

    iput v0, p0, LObjects/CLives;->rsBoxCx:I

    iput v0, p0, LObjects/CLives;->hoImgWidth:I

    .line 66
    iget v0, p2, LOI/CDefCounters;->odCy:I

    iput v0, p0, LObjects/CLives;->rsBoxCy:I

    iput v0, p0, LObjects/CLives;->hoImgHeight:I

    .line 67
    iget v0, p2, LOI/CDefCounters;->ocColor1:I

    iput v0, p0, LObjects/CLives;->rsColor1:I

    .line 68
    iget-short v0, p2, LOI/CDefCounters;->odPlayer:S

    iput-short v0, p0, LObjects/CLives;->rsPlayer:S

    .line 69
    iget-short p2, p2, LOI/CDefCounters;->odDisplayFlags:S

    iput p2, p0, LObjects/CLives;->displayFlags:I

    .line 70
    new-instance p2, LExpressions/CValue;

    iget-object v0, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->getLives()[I

    move-result-object v0

    iget-short v1, p0, LObjects/CLives;->rsPlayer:S

    sub-int/2addr v1, p1

    aget p1, v0, v1

    invoke-direct {p2, p1}, LExpressions/CValue;-><init>(I)V

    iput-object p2, p0, LObjects/CLives;->rsValue:LExpressions/CValue;

    .line 72
    new-instance p1, LOpenGL/CTextSurface;

    iget-object p2, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, p0, LObjects/CLives;->hoImgWidth:I

    iget v1, p0, LObjects/CLives;->hoImgHeight:I

    invoke-direct {p1, p2, v0, v1}, LOpenGL/CTextSurface;-><init>(LApplication/CRunApp;II)V

    iput-object p1, p0, LObjects/CLives;->textSurface:LOpenGL/CTextSurface;

    return-void
.end method

.method public kill(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 107
    iget-object p1, p0, LObjects/CLives;->textSurface:LOpenGL/CTextSurface;

    if-eqz p1, :cond_0

    .line 108
    invoke-virtual {p1}, LOpenGL/CTextSurface;->recycle()V

    :cond_0
    return-void
.end method

.method public modif()V
    .locals 1

    .line 95
    iget-object v0, p0, LObjects/CLives;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->modifRoutine()V

    return-void
.end method

.method public setFont(LServices/CFontInfo;LServices/CRect;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "info",
            "pRc"
        }
    .end annotation

    .line 350
    iget-object v0, p0, LObjects/CLives;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 351
    iget-short v0, v0, LOI/CDefCounters;->odDisplayType:S

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    .line 353
    iget-object v0, p0, LObjects/CLives;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v0, p1}, LBanks/CFontBank;->addFont(LServices/CFontInfo;)S

    move-result p1

    iput-short p1, p0, LObjects/CLives;->rsFont:S

    if-eqz p2, :cond_0

    .line 356
    iget p1, p2, LServices/CRect;->right:I

    iget v0, p2, LServices/CRect;->left:I

    sub-int/2addr p1, v0

    iput p1, p0, LObjects/CLives;->rsBoxCx:I

    iput p1, p0, LObjects/CLives;->hoImgWidth:I

    .line 357
    iget p1, p2, LServices/CRect;->bottom:I

    iget p2, p2, LServices/CRect;->top:I

    sub-int/2addr p1, p2

    iput p1, p0, LObjects/CLives;->rsBoxCy:I

    iput p1, p0, LObjects/CLives;->hoImgHeight:I

    .line 359
    :cond_0
    invoke-virtual {p0}, LObjects/CLives;->modif()V

    .line 360
    iget-object p1, p0, LObjects/CLives;->roc:LObjects/CRCom;

    const/4 p2, 0x1

    iput-boolean p2, p1, LObjects/CRCom;->rcChanged:Z

    :cond_1
    return-void
.end method

.method public setFontColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    .line 371
    iput p1, p0, LObjects/CLives;->rsColor1:I

    .line 372
    invoke-virtual {p0}, LObjects/CLives;->modif()V

    .line 373
    iget-object p1, p0, LObjects/CLives;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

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

    .line 379
    invoke-virtual {p0}, LObjects/CLives;->draw()V

    return-void
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public spriteKill(LSprites/CSprite;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "spr"
        }
    .end annotation

    const/4 v0, 0x0

    .line 391
    iput-object v0, p1, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    return-void
.end method
