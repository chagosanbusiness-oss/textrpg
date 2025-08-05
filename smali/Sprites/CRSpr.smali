.class public LSprites/CRSpr;
.super Ljava/lang/Object;
.source "CRSpr.java"


# static fields
.field public static final RSFLAG_HIDDEN:S = 0x1s

.field public static final RSFLAG_INACTIVE:S = 0x2s

.field public static final RSFLAG_ROTATE_ANTIA:S = 0x10s

.field public static final RSFLAG_SCALE_RESAMPLE:S = 0x8s

.field public static final RSFLAG_SLEEPING:S = 0x4s

.field public static final RSFLAG_VISIBLE:S = 0x20s

.field public static final SPRTYPE_OWNERDRAW:S = 0x1s

.field public static final SPRTYPE_QUICKDISPLAY:S = 0x2s

.field public static final SPRTYPE_TRUESPRITE:S


# instance fields
.field public hoPtr:LObjects/CObject;

.field public rsBackColor:I

.field public rsCreaFlags:I

.field public rsEffect:I

.field public rsEffectParam:I

.field public rsEffectShader:I

.field public rsFadeCreaFlags:S

.field public rsFlags:S

.field public rsFlash:I

.field public rsFlashCpt:I

.field public rsLayer:S

.field public rsSpriteType:S

.field public rsTrans:LTransitions/CTrans;

.field public rsZOrder:I

.field public spriteGen:LSprites/CSpriteGen;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, LSprites/CRSpr;->rsTrans:LTransitions/CTrans;

    return-void
.end method


# virtual methods
.method public createSprite(LSprites/CSprite;)Z
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pSprBefore"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 328
    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v2, v2, 0x20

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    .line 330
    iget-object v5, v0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoX:I

    iget-object v6, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v6, v6, LRunLoop/CRun;->rhWindowX:I

    sub-int v6, v2, v6

    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoY:I

    iget-object v7, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v7, v7, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v7, v7, LRunLoop/CRun;->rhWindowY:I

    sub-int v7, v2, v7

    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v8, v2, LObjects/CRCom;->rcImage:S

    iget-short v9, v0, LSprites/CRSpr;->rsLayer:S

    iget v10, v0, LSprites/CRSpr;->rsZOrder:I

    iget v11, v0, LSprites/CRSpr;->rsBackColor:I

    iget v12, v0, LSprites/CRSpr;->rsCreaFlags:I

    iget-object v13, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    invoke-virtual/range {v5 .. v13}, LSprites/CSpriteGen;->addSprite(IISSIIILObjects/CObject;)LSprites/CSprite;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 335
    iget-object v5, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iput-object v2, v5, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    .line 336
    iget-object v5, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-short v6, v5, LObjects/CObject;->hoFlags:S

    or-int/lit8 v6, v6, 0x4

    int-to-short v6, v6

    iput-short v6, v5, LObjects/CObject;->hoFlags:S

    .line 338
    iget-object v5, v0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget v6, v0, LSprites/CRSpr;->rsEffect:I

    iget v7, v0, LSprites/CRSpr;->rsEffectParam:I

    iget v8, v0, LSprites/CRSpr;->rsEffectShader:I

    invoke-virtual {v5, v2, v6, v7, v8}, LSprites/CSpriteGen;->modifSpriteEffect(LSprites/CSprite;III)V

    if-eqz v1, :cond_0

    .line 341
    iget-object v5, v0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v5, v2, v1}, LSprites/CSpriteGen;->moveSpriteBefore(LSprites/CSprite;LSprites/CSprite;)V

    .line 342
    :cond_0
    iput-short v3, v0, LSprites/CRSpr;->rsSpriteType:S

    :cond_1
    return v4

    .line 350
    :cond_2
    iget v2, v0, LSprites/CRSpr;->rsCreaFlags:I

    or-int/lit16 v2, v2, 0x2008

    iput v2, v0, LSprites/CRSpr;->rsCreaFlags:I

    and-int/lit16 v5, v2, 0x100

    if-nez v5, :cond_3

    const/high16 v5, 0x800000

    or-int/2addr v2, v5

    .line 352
    iput v2, v0, LSprites/CRSpr;->rsCreaFlags:I

    .line 353
    :cond_3
    iget-short v2, v0, LSprites/CRSpr;->rsFlags:S

    or-int/lit8 v2, v2, 0x2

    int-to-short v2, v2

    iput-short v2, v0, LSprites/CRSpr;->rsFlags:S

    .line 354
    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-short v5, v2, LObjects/CObject;->hoFlags:S

    or-int/lit8 v5, v5, 0x20

    int-to-short v5, v5

    iput-short v5, v2, LObjects/CObject;->hoFlags:S

    .line 355
    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoRect:LServices/CRect;

    iget-object v5, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoX:I

    iget-object v6, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v6, v6, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v5, v6

    iget-object v6, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v5, v6

    iput v5, v2, LServices/CRect;->left:I

    .line 356
    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoRect:LServices/CRect;

    iget-object v5, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoY:I

    iget-object v6, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v6, v6, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v5, v6

    iget-object v6, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v5, v6

    iput v5, v2, LServices/CRect;->top:I

    .line 357
    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoRect:LServices/CRect;

    iget-object v5, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoRect:LServices/CRect;

    iget v5, v5, LServices/CRect;->left:I

    iget-object v6, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v5, v6

    iput v5, v2, LServices/CRect;->right:I

    .line 358
    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoRect:LServices/CRect;

    iget-object v5, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoRect:LServices/CRect;

    iget v5, v5, LServices/CRect;->top:I

    iget-object v6, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v5, v6

    iput v5, v2, LServices/CRect;->bottom:I

    .line 360
    iget-object v6, v0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoRect:LServices/CRect;

    iget v7, v2, LServices/CRect;->left:I

    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoRect:LServices/CRect;

    iget v8, v2, LServices/CRect;->top:I

    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoRect:LServices/CRect;

    iget v9, v2, LServices/CRect;->right:I

    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoRect:LServices/CRect;

    iget v10, v2, LServices/CRect;->bottom:I

    iget-short v11, v0, LSprites/CRSpr;->rsLayer:S

    iget v12, v0, LSprites/CRSpr;->rsZOrder:I

    iget v13, v0, LSprites/CRSpr;->rsBackColor:I

    iget v14, v0, LSprites/CRSpr;->rsCreaFlags:I

    iget-object v2, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    move-object v15, v2

    move-object/from16 v16, v2

    invoke-virtual/range {v6 .. v16}, LSprites/CSpriteGen;->addOwnerDrawSprite(IIIISIIILObjects/CObject;LSprites/IDrawable;)LSprites/CSprite;

    move-result-object v2

    if-nez v2, :cond_4

    return v3

    .line 366
    :cond_4
    iget-object v3, v0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iput-object v2, v3, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v1, :cond_5

    .line 368
    iget-object v3, v0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v3, v2, v1}, LSprites/CSpriteGen;->moveSpriteBefore(LSprites/CSprite;LSprites/CSprite;)V

    .line 369
    :cond_5
    iput-short v4, v0, LSprites/CRSpr;->rsSpriteType:S

    return v4
.end method

.method public displayRoutine()V
    .locals 12

    .line 148
    iget-short v0, p0, LSprites/CRSpr;->rsSpriteType:S

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto/16 :goto_2

    .line 163
    :cond_0
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_4

    .line 165
    iget-object v0, p0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v2, v2, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    goto :goto_2

    .line 151
    :cond_1
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_4

    .line 153
    iget-object v2, p0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v3, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iget-object v4, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowX:I

    sub-int v4, v0, v4

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iget-object v5, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhWindowY:I

    sub-int v5, v0, v5

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v6, v0, LObjects/CRCom;->rcImage:S

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v7, v0, LObjects/CRCom;->rcScaleX:F

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v8, v0, LObjects/CRCom;->rcScaleY:F

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v0, v0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v0, v0, 0x8

    const/4 v9, 0x0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iget-object v10, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v10, v10, LObjects/CObject;->roc:LObjects/CRCom;

    iget v10, v10, LObjects/CRCom;->rcAngle:F

    iget-object v11, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v11, v11, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v11, v11, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v11, v11, 0x10

    if-eqz v11, :cond_3

    const/4 v11, 0x1

    goto :goto_1

    :cond_3
    const/4 v11, 0x0

    :goto_1
    move v9, v0

    invoke-virtual/range {v2 .. v11}, LSprites/CSpriteGen;->modifSpriteEx(LSprites/CSprite;IISFFZFZ)V

    :cond_4
    :goto_2
    return-void
.end method

.method public handle()V
    .locals 6

    .line 179
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    .line 183
    iget-short v1, p0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_b

    .line 187
    iget v1, p0, LSprites/CRSpr;->rsFlash:I

    if-eqz v1, :cond_1

    .line 189
    iget v1, p0, LSprites/CRSpr;->rsFlashCpt:I

    iget v2, v0, LRunLoop/CRun;->rhTimerDelta:I

    sub-int/2addr v1, v2

    iput v1, p0, LSprites/CRSpr;->rsFlashCpt:I

    if-gez v1, :cond_1

    .line 192
    iget v1, p0, LSprites/CRSpr;->rsFlash:I

    iput v1, p0, LSprites/CRSpr;->rsFlashCpt:I

    .line 193
    iget-short v1, p0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v2, v1, 0x20

    if-nez v2, :cond_0

    or-int/lit8 v1, v1, 0x20

    int-to-short v1, v1

    .line 195
    iput-short v1, p0, LSprites/CRSpr;->rsFlags:S

    .line 196
    invoke-virtual {p0}, LSprites/CRSpr;->obShow()V

    goto :goto_0

    :cond_0
    and-int/lit8 v1, v1, -0x21

    int-to-short v1, v1

    .line 200
    iput-short v1, p0, LSprites/CRSpr;->rsFlags:S

    .line 201
    invoke-virtual {p0}, LSprites/CRSpr;->obHide()V

    .line 208
    :cond_1
    :goto_0
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz v1, :cond_2

    .line 209
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->rom:LMovements/CRMvt;

    invoke-virtual {v1}, LMovements/CRMvt;->move()V

    .line 213
    :cond_2
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcPlayer:I

    if-eqz v1, :cond_3

    return-void

    .line 215
    :cond_3
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_6

    .line 218
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, 0x2000

    if-nez v1, :cond_5

    iget-object v1, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->hdr2Options:I

    const/high16 v2, 0x4000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_5

    .line 220
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v1, v2

    .line 221
    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoY:I

    iget-object v3, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v2, v3

    .line 222
    iget-object v3, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v3, v1

    .line 223
    iget-object v4, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v4, v2

    .line 225
    iget v5, v0, LRunLoop/CRun;->rh3XMinimumKill:I

    if-lt v3, v5, :cond_4

    iget v3, v0, LRunLoop/CRun;->rh3XMaximumKill:I

    if-gt v1, v3, :cond_4

    iget v1, v0, LRunLoop/CRun;->rh3YMinimumKill:I

    if-lt v4, v1, :cond_4

    iget v1, v0, LRunLoop/CRun;->rh3YMaximumKill:I

    if-le v2, v1, :cond_5

    .line 226
    :cond_4
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-short v1, v1, LObjects/CObject;->hoNumber:S

    invoke-virtual {v0, v1}, LRunLoop/CRun;->destroy_Add(I)V

    :cond_5
    return-void

    .line 231
    :cond_6
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v1, v2

    .line 232
    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoY:I

    iget-object v3, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v2, v3

    .line 234
    iget-object v3, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v3, v1

    .line 235
    iget-object v4, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v4, v2

    .line 238
    iget v5, v0, LRunLoop/CRun;->rh3XMinimum:I

    if-lt v3, v5, :cond_7

    iget v5, v0, LRunLoop/CRun;->rh3XMaximum:I

    if-gt v1, v5, :cond_7

    iget v5, v0, LRunLoop/CRun;->rh3YMinimum:I

    if-lt v4, v5, :cond_7

    iget v5, v0, LRunLoop/CRun;->rh3YMaximum:I

    if-gt v2, v5, :cond_7

    return-void

    .line 243
    :cond_7
    iget v5, v0, LRunLoop/CRun;->rh3XMinimumKill:I

    if-lt v3, v5, :cond_9

    iget v3, v0, LRunLoop/CRun;->rh3XMaximumKill:I

    if-gt v1, v3, :cond_9

    iget v1, v0, LRunLoop/CRun;->rh3YMinimumKill:I

    if-lt v4, v1, :cond_9

    iget v1, v0, LRunLoop/CRun;->rh3YMaximumKill:I

    if-gt v2, v1, :cond_9

    .line 246
    iget-short v1, p0, LSprites/CRSpr;->rsFlags:S

    or-int/lit8 v1, v1, 0x4

    int-to-short v1, v1

    iput-short v1, p0, LSprites/CRSpr;->rsFlags:S

    .line 247
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, v1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v1, :cond_8

    .line 250
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, v1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    iget v1, v1, LSprites/CSprite;->sprZOrder:I

    iput v1, p0, LSprites/CRSpr;->rsZOrder:I

    .line 252
    iget-object v0, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, v1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {v0, v1}, LSprites/CSpriteGen;->delSpriteFast(LSprites/CSprite;)V

    .line 253
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput-object v1, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    :cond_8
    return-void

    .line 265
    :cond_9
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, 0x2000

    if-nez v1, :cond_a

    .line 267
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-short v1, v1, LObjects/CObject;->hoNumber:S

    invoke-virtual {v0, v1}, LRunLoop/CRun;->destroy_Add(I)V

    :cond_a
    return-void

    .line 276
    :cond_b
    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v1, v2

    .line 277
    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoY:I

    iget-object v3, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v2, v3

    .line 278
    iget-object v3, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v3, v1

    .line 279
    iget-object v4, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v4, v2

    .line 280
    iget v5, v0, LRunLoop/CRun;->rh3XMinimum:I

    if-lt v3, v5, :cond_c

    iget v3, v0, LRunLoop/CRun;->rh3XMaximum:I

    if-gt v1, v3, :cond_c

    iget v1, v0, LRunLoop/CRun;->rh3YMinimum:I

    if-lt v4, v1, :cond_c

    iget v0, v0, LRunLoop/CRun;->rh3YMaximum:I

    if-gt v2, v0, :cond_c

    .line 282
    iget-short v0, p0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v0, v0, -0x5

    int-to-short v0, v0

    iput-short v0, p0, LSprites/CRSpr;->rsFlags:S

    .line 283
    invoke-virtual {p0}, LSprites/CRSpr;->init2()V

    :cond_c
    return-void
.end method

.method public init1(LObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "ho",
            "ocPtr",
            "cobPtr"
        }
    .end annotation

    .line 77
    iput-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    .line 78
    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iput-object p1, p0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    .line 80
    iget p1, p3, LRunLoop/CCreateObjectInfo;->cobLayer:I

    int-to-short p1, p1

    iput-short p1, p0, LSprites/CRSpr;->rsLayer:S

    .line 81
    iget p1, p3, LRunLoop/CCreateObjectInfo;->cobZOrder:I

    iput p1, p0, LSprites/CRSpr;->rsZOrder:I

    const/4 p1, 0x0

    .line 83
    iput-short p1, p0, LSprites/CRSpr;->rsFlags:S

    const/4 p2, 0x1

    .line 85
    iput p2, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 86
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-short v0, v0, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v0, v0, 0x100

    if-nez v0, :cond_0

    .line 87
    iget v0, p0, LSprites/CRSpr;->rsCreaFlags:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 89
    :cond_0
    iput p1, p0, LSprites/CRSpr;->rsBackColor:I

    .line 90
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget p1, p1, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_1

    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-short p1, p1, LRunLoop/CObjInfo;->oilOCFlags2:S

    and-int/2addr p1, p2

    if-eqz p1, :cond_2

    .line 92
    :cond_1
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v0, p1, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v0, v0, -0x5

    iput v0, p1, LObjects/CObject;->hoOEFlags:I

    .line 93
    iget p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    or-int/lit16 p1, p1, 0x200

    iput p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 94
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-short p1, p1, LRunLoop/CObjInfo;->oilOCFlags2:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_2

    .line 96
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget p1, p1, LRunLoop/CObjInfo;->oilBackColor:I

    iput p1, p0, LSprites/CRSpr;->rsBackColor:I

    .line 97
    iget p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    or-int/lit16 p1, p1, 0x400

    iput p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 100
    :cond_2
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget p1, p1, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 p1, p1, 0x400

    if-eqz p1, :cond_3

    .line 101
    iget p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    or-int/lit16 p1, p1, 0x4000

    iput p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 102
    :cond_3
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-short p1, p1, LRunLoop/CObjInfo;->oilOCFlags2:S

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_4

    .line 103
    iget p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    or-int/lit16 p1, p1, 0x100

    iput p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 105
    :cond_4
    iget-short p1, p3, LRunLoop/CCreateObjectInfo;->cobFlags:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_5

    .line 107
    iget p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    or-int/lit16 p1, p1, 0x80

    iput p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 108
    iget-short p1, p0, LSprites/CRSpr;->rsFlags:S

    or-int/2addr p1, p2

    int-to-short p1, p1

    iput-short p1, p0, LSprites/CRSpr;->rsFlags:S

    .line 109
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-short p1, p1, LObjects/CObject;->hoType:S

    const/4 p2, 0x3

    if-ne p1, p2, :cond_6

    .line 110
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-short p2, p1, LObjects/CObject;->hoFlags:S

    or-int/lit16 p2, p2, 0x2000

    int-to-short p2, p2

    iput-short p2, p1, LObjects/CObject;->hoFlags:S

    goto :goto_0

    .line 114
    :cond_5
    iget-short p1, p0, LSprites/CRSpr;->rsFlags:S

    or-int/lit8 p1, p1, 0x20

    int-to-short p1, p1

    iput-short p1, p0, LSprites/CRSpr;->rsFlags:S

    .line 116
    :cond_6
    :goto_0
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget p1, p1, LRunLoop/CObjInfo;->oilInkEffect:I

    iput p1, p0, LSprites/CRSpr;->rsEffect:I

    .line 117
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget p1, p1, LRunLoop/CObjInfo;->oilEffectParam:I

    iput p1, p0, LSprites/CRSpr;->rsEffectParam:I

    const/4 p1, -0x1

    .line 118
    iput p1, p0, LSprites/CRSpr;->rsEffectShader:I

    .line 119
    iget p1, p0, LSprites/CRSpr;->rsEffect:I

    and-int/lit16 p1, p1, 0xfff

    const/16 p2, 0xd

    if-ne p1, p2, :cond_7

    .line 121
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p2, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget p2, p2, LRunLoop/CObjInfo;->oilIndexEffect:I

    iget-object p3, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p3, p3, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget p3, p3, LRunLoop/CObjInfo;->oilEffectParam:I

    invoke-virtual {p1, p2, p3}, LObjects/CObject;->checkOrCreateEffectIfNeeded(II)I

    move-result p1

    iput p1, p0, LSprites/CRSpr;->rsEffectShader:I

    .line 125
    :cond_7
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcMovementType:I

    if-nez p1, :cond_8

    .line 127
    iget-short p1, p0, LSprites/CRSpr;->rsFlags:S

    or-int/lit8 p1, p1, 0x2

    int-to-short p1, p1

    iput-short p1, p0, LSprites/CRSpr;->rsFlags:S

    .line 128
    iget p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 130
    :cond_8
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-boolean p1, p1, LRunLoop/CObjInfo;->oilAntialias:Z

    if-eqz p1, :cond_9

    .line 131
    iget p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    const/high16 p2, 0x20000000

    or-int/2addr p1, p2

    iput p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 133
    :cond_9
    iget p1, p0, LSprites/CRSpr;->rsCreaFlags:I

    int-to-short p1, p1

    iput-short p1, p0, LSprites/CRSpr;->rsFadeCreaFlags:S

    return-void
.end method

.method public init2()V
    .locals 1

    const/4 v0, 0x0

    .line 141
    invoke-virtual {p0, v0}, LSprites/CRSpr;->createSprite(LSprites/CSprite;)Z

    return-void
.end method

.method public kill(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fast"
        }
    .end annotation

    .line 389
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_1

    .line 392
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    iget v0, v0, LSprites/CSprite;->sprZOrder:I

    iput v0, p0, LSprites/CRSpr;->rsZOrder:I

    if-nez p1, :cond_0

    .line 397
    iget-object p1, p0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {p1, v0}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    goto :goto_0

    .line 401
    :cond_0
    iget-object p1, p0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {p1, v0}, LSprites/CSpriteGen;->delSpriteFast(LSprites/CSprite;)V

    .line 403
    :goto_0
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v0, 0x0

    iput-object v0, p1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    :cond_1
    return-void
.end method

.method public modifRoutine()V
    .locals 12

    .line 293
    iget-short v0, p0, LSprites/CRSpr;->rsSpriteType:S

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    .line 308
    :cond_0
    invoke-virtual {p0}, LSprites/CRSpr;->objGetZoneInfos()V

    .line 309
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_4

    .line 311
    iget-object v1, p0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v2, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoRect:LServices/CRect;

    iget v3, v0, LServices/CRect;->left:I

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoRect:LServices/CRect;

    iget v4, v0, LServices/CRect;->top:I

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoRect:LServices/CRect;

    iget v5, v0, LServices/CRect;->right:I

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoRect:LServices/CRect;

    iget v6, v0, LServices/CRect;->bottom:I

    invoke-virtual/range {v1 .. v6}, LSprites/CSpriteGen;->modifOwnerDrawSprite(LSprites/CSprite;IIII)V

    goto :goto_2

    .line 296
    :cond_1
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_4

    .line 298
    iget-object v2, p0, LSprites/CRSpr;->spriteGen:LSprites/CSpriteGen;

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v3, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iget-object v4, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowX:I

    sub-int v4, v0, v4

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iget-object v5, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhWindowY:I

    sub-int v5, v0, v5

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v6, v0, LObjects/CRCom;->rcImage:S

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v7, v0, LObjects/CRCom;->rcScaleX:F

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v8, v0, LObjects/CRCom;->rcScaleY:F

    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v0, v0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v0, v0, 0x8

    const/4 v9, 0x0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iget-object v10, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v10, v10, LObjects/CObject;->roc:LObjects/CRCom;

    iget v10, v10, LObjects/CRCom;->rcAngle:F

    iget-object v11, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v11, v11, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v11, v11, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v11, v11, 0x10

    if-eqz v11, :cond_3

    const/4 v11, 0x1

    goto :goto_1

    :cond_3
    const/4 v11, 0x0

    :goto_1
    move v9, v0

    invoke-virtual/range {v2 .. v11}, LSprites/CSpriteGen;->modifSpriteEx(LSprites/CSprite;IISFFZFZ)V

    .line 318
    :cond_4
    :goto_2
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    if-eqz v0, :cond_5

    .line 319
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    invoke-virtual {v0}, LObjects/CEffectEx;->refreshParamSurface()Z

    :cond_5
    return-void
.end method

.method public obHide()V
    .locals 3

    .line 434
    iget-short v0, p0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    or-int/2addr v0, v1

    int-to-short v0, v0

    .line 436
    iput-short v0, p0, LSprites/CRSpr;->rsFlags:S

    .line 437
    iget v0, p0, LSprites/CRSpr;->rsCreaFlags:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 438
    iget-short v0, p0, LSprites/CRSpr;->rsFadeCreaFlags:S

    or-int/lit16 v0, v0, 0x80

    int-to-short v0, v0

    iput-short v0, p0, LSprites/CRSpr;->rsFadeCreaFlags:S

    .line 439
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 440
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_0

    .line 442
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, v1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, LSprites/CSpriteGen;->showSprite(LSprites/CSprite;Z)V

    :cond_0
    return-void
.end method

.method public obShow()V
    .locals 3

    .line 456
    iget-short v0, p0, LSprites/CRSpr;->rsFlags:S

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 459
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoLayer:I

    aget-object v0, v0, v2

    .line 460
    iget v0, v0, LFrame/CLayer;->dwOptions:I

    const v2, 0x20010

    and-int/2addr v0, v2

    const/16 v2, 0x10

    if-ne v0, v2, :cond_0

    .line 462
    iget v0, p0, LSprites/CRSpr;->rsCreaFlags:I

    and-int/lit16 v0, v0, -0x81

    iput v0, p0, LSprites/CRSpr;->rsCreaFlags:I

    .line 463
    iget-short v0, p0, LSprites/CRSpr;->rsFadeCreaFlags:S

    and-int/lit16 v0, v0, -0x81

    int-to-short v0, v0

    iput-short v0, p0, LSprites/CRSpr;->rsFadeCreaFlags:S

    .line 464
    iget-short v0, p0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v0, v0, -0x2

    int-to-short v0, v0

    iput-short v0, p0, LSprites/CRSpr;->rsFlags:S

    .line 465
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-short v2, v0, LObjects/CObject;->hoFlags:S

    and-int/lit16 v2, v2, -0x2001

    int-to-short v2, v2

    iput-short v2, v0, LObjects/CObject;->hoFlags:S

    .line 466
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 467
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_0

    .line 469
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v2, v2, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {v0, v2, v1}, LSprites/CSpriteGen;->showSprite(LSprites/CSprite;Z)V

    :cond_0
    return-void
.end method

.method public objGetZoneInfos()V
    .locals 3

    .line 423
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    invoke-virtual {v0}, LObjects/CObject;->getZoneInfos()V

    .line 424
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoRect:LServices/CRect;

    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v1, v2

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v1, v2

    iput v1, v0, LServices/CRect;->left:I

    .line 425
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoRect:LServices/CRect;

    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->left:I

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v1, v2

    iput v1, v0, LServices/CRect;->right:I

    .line 426
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoRect:LServices/CRect;

    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoY:I

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v1, v2

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v1, v2

    iput v1, v0, LServices/CRect;->top:I

    .line 427
    iget-object v0, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoRect:LServices/CRect;

    iget-object v1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->top:I

    iget-object v2, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v1, v2

    iput v1, v0, LServices/CRect;->bottom:I

    return-void
.end method

.method public reInit_Spr(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fast"
        }
    .end annotation

    .line 411
    iget-object p1, p0, LSprites/CRSpr;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object p1, p1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz p1, :cond_0

    .line 413
    invoke-virtual {p0}, LSprites/CRSpr;->init2()V

    .line 415
    :cond_0
    invoke-virtual {p0}, LSprites/CRSpr;->displayRoutine()V

    return-void
.end method
