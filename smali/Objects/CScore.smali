.class public LObjects/CScore;
.super LObjects/CObject;
.source "CScore.java"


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

    .line 57
    invoke-direct {p0}, LObjects/CObject;-><init>()V

    return-void
.end method


# virtual methods
.method public display()V
    .locals 1

    .line 105
    iget-object v0, p0, LObjects/CScore;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->displayRoutine()V

    return-void
.end method

.method public draw()V
    .locals 18

    move-object/from16 v0, p0

    .line 228
    iget-object v1, v0, LObjects/CScore;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    if-nez v1, :cond_0

    return-void

    .line 232
    :cond_0
    iget-object v1, v0, LObjects/CScore;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 233
    iget-object v2, v0, LObjects/CScore;->ros:LSprites/CRSpr;

    iget v2, v2, LSprites/CRSpr;->rsEffect:I

    .line 234
    iget-object v3, v0, LObjects/CScore;->ros:LSprites/CRSpr;

    iget v11, v3, LSprites/CRSpr;->rsEffectParam:I

    .line 235
    iget-object v3, v0, LObjects/CScore;->ros:LSprites/CRSpr;

    iget v12, v3, LSprites/CRSpr;->rsEffectShader:I

    .line 236
    iget-object v3, v0, LObjects/CScore;->rsValue:LExpressions/CValue;

    invoke-virtual {v3}, LExpressions/CValue;->getInt()I

    move-result v3

    .line 238
    iget v4, v0, LObjects/CScore;->displayFlags:I

    invoke-static {v3, v4}, LServices/CServices;->intToString(II)Ljava/lang/String;

    move-result-object v13

    .line 240
    iget-short v3, v1, LOI/CDefCounters;->odDisplayType:S

    const/4 v4, 0x1

    if-eq v3, v4, :cond_3

    const/4 v4, 0x5

    if-eq v3, v4, :cond_1

    goto/16 :goto_4

    .line 280
    :cond_1
    iget-short v3, v0, LObjects/CScore;->rsFont:S

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 283
    iget-short v3, v1, LOI/CDefCounters;->odFont:S

    .line 285
    :cond_2
    iget-object v1, v0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v1, v3}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object v1

    .line 287
    sget-short v3, LServices/CServices;->DT_RIGHT:S

    sget-short v4, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v3, v4

    sget-short v4, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v3, v4

    int-to-short v7, v3

    .line 288
    iget-object v3, v0, LObjects/CScore;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->bottom:I

    iget-object v4, v0, LObjects/CScore;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->top:I

    sub-int/2addr v3, v4

    if-eqz v3, :cond_a

    .line 290
    iget-object v5, v0, LObjects/CScore;->textSurface:LOpenGL/CTextSurface;

    iget v8, v0, LObjects/CScore;->rsColor1:I

    invoke-virtual {v1}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object v9

    const/4 v10, 0x1

    move-object v6, v13

    invoke-virtual/range {v5 .. v10}, LOpenGL/CTextSurface;->setText(Ljava/lang/String;SILServices/CFontInfo;Z)Z

    .line 291
    iget-object v1, v0, LObjects/CScore;->textSurface:LOpenGL/CTextSurface;

    iget-object v3, v0, LObjects/CScore;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->left:I

    iget-object v4, v0, LObjects/CScore;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->top:I

    invoke-virtual {v1, v3, v4, v2, v11}, LOpenGL/CTextSurface;->draw(IIII)V

    goto/16 :goto_4

    .line 243
    :cond_3
    iget-object v3, v0, LObjects/CScore;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->left:I

    .line 244
    iget-object v4, v0, LObjects/CScore;->hoRect:LServices/CRect;

    iget v14, v4, LServices/CRect;->top:I

    move/from16 v16, v3

    const/4 v10, 0x0

    .line 248
    :goto_0
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v10, v3, :cond_a

    .line 250
    invoke-virtual {v13, v10}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_4

    .line 254
    iget-object v3, v1, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xa

    aget-short v3, v3, v4

    :goto_1
    move v9, v3

    goto :goto_3

    :cond_4
    const/16 v4, 0x2e

    if-ne v3, v4, :cond_5

    .line 258
    iget-object v3, v1, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xc

    aget-short v3, v3, v4

    goto :goto_1

    :cond_5
    const/16 v4, 0x2b

    if-ne v3, v4, :cond_6

    .line 262
    iget-object v3, v1, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xb

    aget-short v3, v3, v4

    goto :goto_1

    :cond_6
    const/16 v4, 0x65

    if-eq v3, v4, :cond_9

    const/16 v4, 0x45

    if-ne v3, v4, :cond_7

    goto :goto_2

    :cond_7
    const/16 v4, 0x30

    if-lt v3, v4, :cond_8

    const/16 v4, 0x39

    if-gt v3, v4, :cond_8

    .line 270
    iget-object v4, v1, LOI/CDefCounters;->frames:[S

    add-int/lit8 v3, v3, -0x30

    aget-short v3, v4, v3

    goto :goto_1

    :cond_8
    const/4 v9, 0x0

    goto :goto_3

    .line 266
    :cond_9
    :goto_2
    iget-object v3, v1, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xd

    aget-short v3, v3, v4

    goto :goto_1

    .line 272
    :goto_3
    iget-object v3, v0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v7, 0x0

    move v4, v9

    move/from16 v5, v16

    move v6, v14

    move v8, v2

    move v15, v9

    move v9, v11

    move/from16 v17, v10

    move v10, v12

    invoke-virtual/range {v3 .. v10}, LSprites/CSpriteGen;->pasteSpriteEffect(SIIIIII)V

    .line 273
    iget-object v3, v0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v3, v15}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v3

    .line 274
    invoke-virtual {v3}, LBanks/CImage;->getWidth()I

    move-result v3

    add-int v16, v16, v3

    add-int/lit8 v10, v17, 0x1

    goto :goto_0

    :cond_a
    :goto_4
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

    .line 305
    iget-object v0, p0, LObjects/CScore;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 306
    iget-short v1, v0, LOI/CDefCounters;->odDisplayType:S

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    .line 308
    iget-short v1, p0, LObjects/CScore;->rsFont:S

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 311
    iget-short v1, v0, LOI/CDefCounters;->odFont:S

    .line 313
    :cond_0
    iget-object v0, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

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

    .line 336
    iget v0, p0, LObjects/CScore;->rsColor1:I

    return v0
.end method

.method public getZoneInfos()V
    .locals 10

    const/4 v0, 0x1

    .line 119
    iput v0, p0, LObjects/CScore;->hoImgHeight:I

    iput v0, p0, LObjects/CScore;->hoImgWidth:I

    .line 120
    iget-object v1, p0, LObjects/CScore;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    if-nez v1, :cond_0

    return-void

    .line 124
    :cond_0
    iget-object v1, p0, LObjects/CScore;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 127
    iget-object v2, p0, LObjects/CScore;->rsValue:LExpressions/CValue;

    iget-byte v2, v2, LExpressions/CValue;->type:B

    if-nez v2, :cond_1

    .line 129
    iget-object v2, p0, LObjects/CScore;->rsValue:LExpressions/CValue;

    invoke-virtual {v2}, LExpressions/CValue;->getInt()I

    move-result v2

    goto :goto_0

    .line 133
    :cond_1
    iget-object v2, p0, LObjects/CScore;->rsValue:LExpressions/CValue;

    invoke-virtual {v2}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    double-to-int v2, v2

    .line 138
    :goto_0
    iget v3, p0, LObjects/CScore;->displayFlags:I

    invoke-static {v2, v3}, LServices/CServices;->intToString(II)Ljava/lang/String;

    move-result-object v5

    .line 139
    iget-short v2, v1, LOI/CDefCounters;->odDisplayType:S

    const/4 v3, 0x0

    if-eq v2, v0, :cond_5

    const/4 v0, 0x5

    if-eq v2, v0, :cond_2

    goto/16 :goto_4

    .line 183
    :cond_2
    new-instance v0, LServices/CRect;

    invoke-direct {v0}, LServices/CRect;-><init>()V

    .line 185
    iget v2, p0, LObjects/CScore;->hoX:I

    iget-object v4, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v2, v4

    iput v2, v0, LServices/CRect;->left:I

    .line 186
    iget v2, p0, LObjects/CScore;->hoY:I

    iget-object v4, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v2, v4

    iput v2, v0, LServices/CRect;->top:I

    .line 187
    iget v2, v0, LServices/CRect;->left:I

    iget v4, p0, LObjects/CScore;->rsBoxCx:I

    add-int/2addr v2, v4

    iput v2, v0, LServices/CRect;->right:I

    .line 188
    iget v2, v0, LServices/CRect;->top:I

    iget v4, p0, LObjects/CScore;->rsBoxCy:I

    add-int/2addr v2, v4

    iput v2, v0, LServices/CRect;->bottom:I

    .line 189
    iget v2, v0, LServices/CRect;->right:I

    iget v4, v0, LServices/CRect;->left:I

    sub-int/2addr v2, v4

    int-to-short v2, v2

    iput v2, p0, LObjects/CScore;->hoImgWidth:I

    .line 190
    iget v2, v0, LServices/CRect;->bottom:I

    iget v4, v0, LServices/CRect;->top:I

    sub-int/2addr v2, v4

    int-to-short v2, v2

    iput v2, p0, LObjects/CScore;->hoImgHeight:I

    .line 191
    iput v3, p0, LObjects/CScore;->hoImgYSpot:I

    iput v3, p0, LObjects/CScore;->hoImgXSpot:I

    .line 194
    iget-short v2, p0, LObjects/CScore;->rsFont:S

    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    .line 197
    iget-short v2, v1, LOI/CDefCounters;->odFont:S

    .line 199
    :cond_3
    iget-object v1, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v1, v2}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object v1

    .line 203
    sget-short v2, LServices/CServices;->DT_RIGHT:S

    sget-short v3, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v2, v3

    sget-short v3, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v2, v3

    int-to-short v6, v2

    .line 204
    iget v2, v0, LServices/CRect;->right:I

    .line 206
    new-instance v3, LServices/CRect;

    invoke-direct {v3}, LServices/CRect;-><init>()V

    .line 207
    invoke-virtual {v3, v0}, LServices/CRect;->copyRect(LServices/CRect;)V

    .line 208
    iget-object v4, p0, LObjects/CScore;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {v1}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object v7

    const/4 v9, -0x1

    move-object v8, v3

    invoke-virtual/range {v4 .. v9}, LOpenGL/CTextSurface;->measureText(Ljava/lang/String;SLServices/CFontInfo;LServices/CRect;I)V

    .line 209
    iget v1, v3, LServices/CRect;->bottom:I

    iget v4, v3, LServices/CRect;->top:I

    sub-int/2addr v1, v4

    .line 211
    iput v2, v0, LServices/CRect;->right:I

    if-eqz v1, :cond_e

    .line 214
    iget v1, v3, LServices/CRect;->right:I

    iget v2, v3, LServices/CRect;->left:I

    sub-int/2addr v1, v2

    int-to-short v1, v1

    iput v1, p0, LObjects/CScore;->hoImgWidth:I

    iput v1, p0, LObjects/CScore;->hoImgXSpot:I

    .line 215
    iget v1, p0, LObjects/CScore;->hoImgHeight:I

    iget v2, v0, LServices/CRect;->bottom:I

    iget v3, v0, LServices/CRect;->top:I

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_4

    .line 217
    iget v1, v0, LServices/CRect;->bottom:I

    iget v0, v0, LServices/CRect;->top:I

    sub-int/2addr v1, v0

    int-to-short v0, v1

    iput v0, p0, LObjects/CScore;->hoImgHeight:I

    .line 219
    :cond_4
    iget v0, p0, LObjects/CScore;->hoImgHeight:I

    iput v0, p0, LObjects/CScore;->hoImgYSpot:I

    goto/16 :goto_4

    :cond_5
    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 145
    :goto_1
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v0, v6, :cond_d

    .line 147
    invoke-virtual {v5, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x2d

    if-ne v6, v7, :cond_6

    .line 151
    iget-object v6, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xa

    aget-short v6, v6, v7

    goto :goto_3

    :cond_6
    const/16 v7, 0x2e

    if-ne v6, v7, :cond_7

    .line 155
    iget-object v6, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xc

    aget-short v6, v6, v7

    goto :goto_3

    :cond_7
    const/16 v7, 0x2b

    if-ne v6, v7, :cond_8

    .line 159
    iget-object v6, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xb

    aget-short v6, v6, v7

    goto :goto_3

    :cond_8
    const/16 v7, 0x65

    if-eq v6, v7, :cond_b

    const/16 v7, 0x45

    if-ne v6, v7, :cond_9

    goto :goto_2

    :cond_9
    const/16 v7, 0x30

    if-lt v6, v7, :cond_a

    const/16 v7, 0x39

    if-gt v6, v7, :cond_a

    .line 167
    iget-object v7, v1, LOI/CDefCounters;->frames:[S

    add-int/lit8 v6, v6, -0x30

    aget-short v6, v7, v6

    goto :goto_3

    :cond_a
    const/4 v6, 0x0

    goto :goto_3

    .line 163
    :cond_b
    :goto_2
    iget-object v6, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xd

    aget-short v6, v6, v7

    .line 169
    :goto_3
    iget-object v7, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v7, v6}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v6

    if-eqz v6, :cond_c

    .line 171
    invoke-virtual {v6}, LBanks/CImage;->getWidth()I

    move-result v7

    add-int/2addr v2, v7

    .line 172
    invoke-virtual {v6}, LBanks/CImage;->getHeight()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 175
    :cond_d
    iput v2, p0, LObjects/CScore;->hoImgWidth:I

    .line 176
    iput v4, p0, LObjects/CScore;->hoImgHeight:I

    .line 177
    iput v2, p0, LObjects/CScore;->hoImgXSpot:I

    .line 178
    iput v4, p0, LObjects/CScore;->hoImgYSpot:I

    :cond_e
    :goto_4
    return-void
.end method

.method public handle()V
    .locals 4

    .line 82
    iget-object v0, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->getScores()[I

    move-result-object v0

    .line 83
    iget-short v1, p0, LObjects/CScore;->rsPlayer:S

    if-lez v1, :cond_0

    iget-object v1, p0, LObjects/CScore;->rsValue:LExpressions/CValue;

    invoke-virtual {v1}, LExpressions/CValue;->getInt()I

    move-result v1

    iget-short v2, p0, LObjects/CScore;->rsPlayer:S

    add-int/lit8 v3, v2, -0x1

    aget v3, v0, v3

    if-eq v1, v3, :cond_0

    .line 85
    iget-object v1, p0, LObjects/CScore;->rsValue:LExpressions/CValue;

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget v0, v0, v2

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 86
    iget-object v0, p0, LObjects/CScore;->roc:LObjects/CRCom;

    iput-boolean v3, v0, LObjects/CRCom;->rcChanged:Z

    .line 88
    :cond_0
    iget-object v0, p0, LObjects/CScore;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->handle()V

    .line 89
    iget-object v0, p0, LObjects/CScore;->roc:LObjects/CRCom;

    iget-boolean v0, v0, LObjects/CRCom;->rcChanged:Z

    if-eqz v0, :cond_1

    .line 91
    iget-object v0, p0, LObjects/CScore;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 92
    invoke-virtual {p0}, LObjects/CScore;->modif()V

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

    .line 63
    iput-short p1, p0, LObjects/CScore;->rsFont:S

    const/4 p1, 0x0

    .line 64
    iput p1, p0, LObjects/CScore;->rsColor1:I

    const/4 p1, 0x1

    .line 65
    iput p1, p0, LObjects/CScore;->hoImgHeight:I

    iput p1, p0, LObjects/CScore;->hoImgWidth:I

    .line 67
    iget-object p2, p0, LObjects/CScore;->hoCommon:LOI/CObjectCommon;

    iget-object p2, p2, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 68
    iget v0, p2, LOI/CDefCounters;->odCx:I

    iput v0, p0, LObjects/CScore;->rsBoxCx:I

    iput v0, p0, LObjects/CScore;->hoImgWidth:I

    .line 69
    iget v0, p2, LOI/CDefCounters;->odCy:I

    iput v0, p0, LObjects/CScore;->rsBoxCy:I

    iput v0, p0, LObjects/CScore;->hoImgHeight:I

    .line 70
    iget v0, p2, LOI/CDefCounters;->ocColor1:I

    iput v0, p0, LObjects/CScore;->rsColor1:I

    .line 71
    iget-short v0, p2, LOI/CDefCounters;->odPlayer:S

    iput-short v0, p0, LObjects/CScore;->rsPlayer:S

    .line 72
    iget-short p2, p2, LOI/CDefCounters;->odDisplayFlags:S

    iput p2, p0, LObjects/CScore;->displayFlags:I

    .line 73
    iget-object p2, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {p2}, LApplication/CRunApp;->getScores()[I

    move-result-object p2

    .line 74
    new-instance v0, LExpressions/CValue;

    iget-short v1, p0, LObjects/CScore;->rsPlayer:S

    sub-int/2addr v1, p1

    aget p1, p2, v1

    invoke-direct {v0, p1}, LExpressions/CValue;-><init>(I)V

    iput-object v0, p0, LObjects/CScore;->rsValue:LExpressions/CValue;

    .line 76
    new-instance p1, LOpenGL/CTextSurface;

    iget-object p2, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, p0, LObjects/CScore;->hoImgWidth:I

    iget v1, p0, LObjects/CScore;->hoImgHeight:I

    invoke-direct {p1, p2, v0, v1}, LOpenGL/CTextSurface;-><init>(LApplication/CRunApp;II)V

    iput-object p1, p0, LObjects/CScore;->textSurface:LOpenGL/CTextSurface;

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

    .line 111
    iget-object p1, p0, LObjects/CScore;->textSurface:LOpenGL/CTextSurface;

    if-eqz p1, :cond_0

    .line 112
    invoke-virtual {p1}, LOpenGL/CTextSurface;->recycle()V

    :cond_0
    return-void
.end method

.method public modif()V
    .locals 1

    .line 99
    iget-object v0, p0, LObjects/CScore;->ros:LSprites/CRSpr;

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

    .line 320
    iget-object v0, p0, LObjects/CScore;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 321
    iget-short v0, v0, LOI/CDefCounters;->odDisplayType:S

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    .line 323
    iget-object v0, p0, LObjects/CScore;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v0, p1}, LBanks/CFontBank;->addFont(LServices/CFontInfo;)S

    move-result p1

    iput-short p1, p0, LObjects/CScore;->rsFont:S

    if-eqz p2, :cond_0

    .line 326
    iget p1, p2, LServices/CRect;->right:I

    iget v0, p2, LServices/CRect;->left:I

    sub-int/2addr p1, v0

    iput p1, p0, LObjects/CScore;->rsBoxCx:I

    iput p1, p0, LObjects/CScore;->hoImgWidth:I

    .line 327
    iget p1, p2, LServices/CRect;->bottom:I

    iget p2, p2, LServices/CRect;->top:I

    sub-int/2addr p1, p2

    iput p1, p0, LObjects/CScore;->rsBoxCy:I

    iput p1, p0, LObjects/CScore;->hoImgHeight:I

    .line 329
    :cond_0
    invoke-virtual {p0}, LObjects/CScore;->modif()V

    .line 330
    iget-object p1, p0, LObjects/CScore;->roc:LObjects/CRCom;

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

    .line 341
    iput p1, p0, LObjects/CScore;->rsColor1:I

    .line 342
    invoke-virtual {p0}, LObjects/CScore;->modif()V

    .line 343
    iget-object p1, p0, LObjects/CScore;->roc:LObjects/CRCom;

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

    .line 349
    invoke-virtual {p0}, LObjects/CScore;->draw()V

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

    .line 361
    iput-object v0, p1, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    return-void
.end method
