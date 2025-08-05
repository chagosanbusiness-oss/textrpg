.class public abstract LObjects/CObject;
.super Ljava/lang/Object;
.source "CObject.java"

# interfaces
.implements LSprites/IDrawable;


# static fields
.field public static final HOF_DESTROYED:S = 0x1s

.field public static final HOF_FADEIN:S = 0x8s

.field public static final HOF_FADEOUT:S = 0x10s

.field public static final HOF_FLOAT:S = 0x4000s

.field public static final HOF_NOCOLLISION:S = 0x2000s

.field public static final HOF_OWNERDRAW:S = 0x20s

.field public static final HOF_REALSPRITE:S = 0x4s

.field public static final HOF_STRING:S = -0x8000s

.field public static final HOF_TRUEEVENT:S = 0x2s


# instance fields
.field public hoAdRunHeader:LRunLoop/CRun;

.field public hoBaseNoRepeat:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public hoCalculX:I

.field public hoCalculY:I

.field public hoCallRoutine:Z

.field public hoCommon:LOI/CObjectCommon;

.field public hoCreationId:S

.field public hoCurrentParam:I

.field public hoEffect:LObjects/CEffectEx;

.field public hoEventNumber:I

.field public hoEvents:I

.field public hoFlags:S

.field public hoHFII:S

.field public hoIdentifier:I

.field public hoImgHeight:I

.field public hoImgWidth:I

.field public hoImgXAP:I

.field public hoImgXSpot:I

.field public hoImgYAP:I

.field public hoImgYSpot:I

.field public hoLayer:I

.field public hoLimitFlags:S

.field public hoMT_NodeName:Ljava/lang/String;

.field public hoMark1:I

.field public hoMark2:I

.field public hoNextQuickDisplay:S

.field public hoNextSelected:S

.field public hoNumNext:S

.field public hoNumPrev:S

.field public hoNumber:S

.field public hoOEFlags:I

.field public hoOffsetValue:I

.field public hoOi:S

.field public hoOiList:LRunLoop/CObjInfo;

.field public hoPrevNoRepeat:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public hoRect:LServices/CRect;

.field public hoSelectedInOR:B

.field public hoType:S

.field public hoX:I

.field public hoY:I

.field public ifoTemp:LBanks/CImageInfo;

.field public isPaused:Z

.field private reinit:Z

.field public roa:LAnimations/CRAni;

.field public roc:LObjects/CRCom;

.field public rom:LMovements/CRMvt;

.field public ros:LSprites/CRSpr;

.field public rov:LValues/CRVal;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, LObjects/CObject;->hoPrevNoRepeat:Ljava/util/ArrayList;

    .line 81
    iput-object v0, p0, LObjects/CObject;->hoBaseNoRepeat:Ljava/util/ArrayList;

    .line 98
    new-instance v1, LServices/CRect;

    invoke-direct {v1}, LServices/CRect;-><init>()V

    iput-object v1, p0, LObjects/CObject;->hoRect:LServices/CRect;

    .line 128
    iput-object v0, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    const/4 v0, 0x0

    .line 130
    iput-boolean v0, p0, LObjects/CObject;->reinit:Z

    return-void
.end method


# virtual methods
.method public checkOrCreateEffectIfNeeded(II)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "index",
            "rgba"
        }
    .end annotation

    .line 379
    iget-object v0, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->effectBank:LBanks/CEffectBank;

    invoke-virtual {v0}, LBanks/CEffectBank;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_2

    .line 381
    iget-object v0, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    if-nez v0, :cond_1

    .line 383
    new-instance v0, LObjects/CEffectEx;

    iget-object v2, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-direct {v0, v2}, LObjects/CEffectEx;-><init>(LApplication/CRunApp;)V

    iput-object v0, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    .line 384
    invoke-virtual {v0, p1, p2}, LObjects/CEffectEx;->initialize(II)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 386
    invoke-virtual {p0}, LObjects/CObject;->fillEffectData()V

    .line 387
    iget-object p1, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    invoke-virtual {p1}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1

    :cond_0
    return v1

    .line 392
    :cond_1
    invoke-virtual {v0}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1

    :cond_2
    return v1
.end method

.method public checkOrCreateEffectIfNeeded(Ljava/lang/String;I)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "name",
            "rgba"
        }
    .end annotation

    .line 400
    iget-object v0, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->effectBank:LBanks/CEffectBank;

    invoke-virtual {v0}, LBanks/CEffectBank;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_3

    .line 402
    iget-object v0, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    if-nez v0, :cond_1

    .line 404
    new-instance v0, LObjects/CEffectEx;

    iget-object v2, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-direct {v0, v2}, LObjects/CEffectEx;-><init>(LApplication/CRunApp;)V

    iput-object v0, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    .line 405
    invoke-virtual {v0, p1, p2}, LObjects/CEffectEx;->initialize(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 406
    iget-object p1, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    invoke-virtual {p1}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1

    :cond_0
    return v1

    .line 410
    :cond_1
    invoke-virtual {v0}, LObjects/CEffectEx;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 411
    iget-object p1, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    invoke-virtual {p1}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1

    .line 413
    :cond_2
    iget-object v0, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    invoke-virtual {v0}, LObjects/CEffectEx;->destroy()V

    .line 415
    new-instance v0, LObjects/CEffectEx;

    iget-object v2, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-direct {v0, v2}, LObjects/CEffectEx;-><init>(LApplication/CRunApp;)V

    iput-object v0, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    .line 416
    invoke-virtual {v0, p1, p2}, LObjects/CEffectEx;->initialize(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 417
    iget-object p1, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    invoke-virtual {p1}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1

    :cond_3
    return v1
.end method

.method public display()V
    .locals 0

    return-void
.end method

.method public abstract draw()V
.end method

.method public fillEffectData()V
    .locals 2

    .line 429
    iget-object v0, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v1, p0, LObjects/CObject;->hoOi:S

    invoke-virtual {v0, v1}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v0

    .line 430
    iget v1, v0, LOI/COI;->oiEffectOffset:I

    if-eqz v1, :cond_0

    iget-object v1, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    if-eqz v1, :cond_0

    iget-object v1, v0, LOI/COI;->oiEffectData:[I

    if-eqz v1, :cond_0

    .line 433
    iget-object v1, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    iget-object v0, v0, LOI/COI;->oiEffectData:[I

    invoke-virtual {v1, v0}, LObjects/CEffectEx;->setEffectData([I)V

    :cond_0
    return-void
.end method

.method public fixedValue()I
    .locals 3

    .line 257
    iget-short v0, p0, LObjects/CObject;->hoCreationId:S

    shl-int/lit8 v0, v0, 0x10

    iget-short v1, p0, LObjects/CObject;->hoNumber:S

    const v2, 0xffff

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    return v0
.end method

.method public abstract getCollisionMask(I)LSprites/CMask;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation
.end method

.method public abstract getZoneInfos()V
.end method

.method public abstract handle()V
.end method

.method public abstract init(LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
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
.end method

.method public abstract kill(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation
.end method

.method public modif()V
    .locals 0

    return-void
.end method

.method public reinitDisplay()V
    .locals 2

    .line 251
    iget-object v0, p0, LObjects/CObject;->hoEffect:LObjects/CEffectEx;

    if-eqz v0, :cond_0

    .line 252
    iget-object v1, p0, LObjects/CObject;->roc:LObjects/CRCom;

    invoke-virtual {v0}, LObjects/CEffectEx;->updateParamTexture()Z

    move-result v0

    iput-boolean v0, v1, LObjects/CRCom;->rcChanged:Z

    :cond_0
    return-void
.end method

.method public setBoundingBoxFromWidth(IIII)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "cx",
            "cy",
            "hsx",
            "hsy"
        }
    .end annotation

    .line 262
    iget-object v0, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcAngle:F

    .line 263
    iget-object v1, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcScaleX:F

    .line 264
    iget-object v2, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcScaleY:F

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    cmpl-float v5, v0, v4

    if-nez v5, :cond_1

    cmpl-float v0, v1, v3

    if-eqz v0, :cond_0

    int-to-float p3, p3

    mul-float p3, p3, v1

    float-to-int p3, p3

    int-to-float p1, p1

    mul-float p1, p1, v1

    float-to-int p1, p1

    :cond_0
    cmpl-float v0, v2, v3

    if-eqz v0, :cond_7

    int-to-float p4, p4

    mul-float p4, p4, v2

    float-to-int p4, p4

    int-to-float p2, p2

    mul-float p2, p2, v2

    float-to-int p2, p2

    goto/16 :goto_3

    :cond_1
    cmpl-float v5, v1, v3

    if-eqz v5, :cond_2

    int-to-float p3, p3

    mul-float p3, p3, v1

    float-to-int p3, p3

    int-to-float p1, p1

    mul-float p1, p1, v1

    float-to-int p1, p1

    :cond_2
    cmpl-float v1, v2, v3

    if-eqz v1, :cond_3

    int-to-float p4, p4

    mul-float p4, p4, v2

    float-to-int p4, p4

    int-to-float p2, p2

    mul-float p2, p2, v2

    float-to-int p2, p2

    :cond_3
    float-to-double v0, v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    .line 301
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    double-to-float v0, v0

    float-to-double v0, v0

    .line 302
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 303
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v3, v0, v4

    if-ltz v3, :cond_4

    int-to-float v3, p2

    mul-float v3, v3, v0

    add-float/2addr v3, v1

    float-to-int v3, v3

    int-to-float v5, p1

    mul-float v5, v5, v0

    add-float/2addr v5, v1

    goto :goto_0

    :cond_4
    int-to-float v3, p2

    mul-float v3, v3, v0

    sub-float/2addr v3, v1

    float-to-int v3, v3

    int-to-float v5, p1

    mul-float v5, v5, v0

    sub-float/2addr v5, v1

    :goto_0
    float-to-int v5, v5

    neg-int v5, v5

    const/4 v6, 0x0

    cmpl-float v7, v2, v4

    if-nez v7, :cond_5

    const/4 p1, 0x0

    const/4 p2, 0x0

    goto :goto_2

    :cond_5
    cmpl-float v4, v2, v4

    if-lez v4, :cond_6

    int-to-float p2, p2

    mul-float p2, p2, v2

    add-float/2addr p2, v1

    float-to-int p2, p2

    int-to-float p1, p1

    mul-float p1, p1, v2

    add-float/2addr p1, v1

    goto :goto_1

    :cond_6
    int-to-float p2, p2

    mul-float p2, p2, v2

    sub-float/2addr p2, v1

    float-to-int p2, p2

    int-to-float p1, p1

    mul-float p1, p1, v2

    sub-float/2addr p1, v1

    :goto_1
    float-to-int p1, p1

    :goto_2
    add-int v1, v3, p1

    add-int v4, p2, v5

    int-to-float p3, p3

    mul-float v7, p3, v2

    int-to-float p4, p4

    mul-float v8, p4, v0

    add-float/2addr v7, v8

    float-to-int v7, v7

    mul-float p4, p4, v2

    mul-float p3, p3, v0

    sub-float/2addr p4, p3

    float-to-int p3, p4

    .line 345
    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 346
    invoke-static {p4, v1}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 347
    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 349
    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 350
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 351
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 353
    invoke-static {v6, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 354
    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 355
    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 357
    invoke-static {v6, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 358
    invoke-static {p2, v4}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 359
    invoke-static {p2, v5}, Ljava/lang/Math;->max(II)I

    move-result p2

    sub-int/2addr p1, p4

    sub-int/2addr p2, v0

    sub-int/2addr p4, v7

    neg-int p4, p4

    sub-int/2addr v0, p3

    neg-int p3, v0

    move v9, p4

    move p4, p3

    move p3, v9

    .line 368
    :cond_7
    :goto_3
    iput p1, p0, LObjects/CObject;->hoImgWidth:I

    .line 369
    iput p2, p0, LObjects/CObject;->hoImgHeight:I

    .line 370
    iput p3, p0, LObjects/CObject;->hoImgXSpot:I

    .line 371
    iput p4, p0, LObjects/CObject;->hoImgYSpot:I

    return-void
.end method

.method public setScale(FFZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "fScaleX",
            "fScaleY",
            "bResample"
        }
    .end annotation

    .line 140
    iget-object v0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v0, v0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 143
    :goto_0
    iget-object v2, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcScaleX:F

    cmpl-float v2, v2, p1

    if-nez v2, :cond_1

    iget-object v2, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcScaleY:F

    cmpl-float v2, v2, p2

    if-nez v2, :cond_1

    if-eq v0, p3, :cond_3

    .line 145
    :cond_1
    iget-object v0, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcScaleX:F

    .line 146
    iget-object p1, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p2, p1, LObjects/CRCom;->rcScaleY:F

    .line 147
    iget-object p1, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short p2, p1, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 p2, p2, -0x9

    int-to-short p2, p2

    iput-short p2, p1, LSprites/CRSpr;->rsFlags:S

    if-eqz p3, :cond_2

    .line 149
    iget-object p1, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short p2, p1, LSprites/CRSpr;->rsFlags:S

    or-int/lit8 p2, p2, 0x8

    int-to-short p2, p2

    iput-short p2, p1, LSprites/CRSpr;->rsFlags:S

    .line 150
    :cond_2
    iget-object p1, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, p1, LObjects/CRCom;->rcChanged:Z

    .line 151
    invoke-virtual {p0}, LObjects/CObject;->updateImageInfo()Z

    :cond_3
    return-void
.end method

.method public shtCreate(LParams/PARAM_SHOOT;III)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "p",
            "x",
            "y",
            "dir"
        }
    .end annotation

    .line 176
    iget v9, p0, LObjects/CObject;->hoLayer:I

    .line 177
    iget-object v0, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, p1, LParams/PARAM_SHOOT;->cdpHFII:S

    iget-short v2, p1, LParams/PARAM_SHOOT;->cdpOi:S

    const/4 v6, 0x3

    const/4 v8, -0x1

    move v3, p2

    move v4, p3

    move v5, p4

    move v7, v9

    invoke-virtual/range {v0 .. v8}, LRunLoop/CRun;->f_CreateObject(SSIIISII)I

    move-result p2

    if-ltz p2, :cond_2

    .line 182
    iget-object p3, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p3, p3, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object p2, p3, p2

    .line 183
    iget-object p3, p2, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz p3, :cond_1

    const/16 v0, 0xd

    const/4 v1, 0x0

    .line 185
    invoke-virtual {p3, p2, v0, v1}, LMovements/CRMvt;->initSimple(LObjects/CObject;IZ)V

    .line 186
    iget-object p3, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iput p4, p3, LObjects/CRCom;->rcDir:I

    .line 187
    iget-object p3, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short p1, p1, LParams/PARAM_SHOOT;->shtSpeed:S

    iput p1, p3, LObjects/CRCom;->rcSpeed:I

    .line 188
    iget-object p1, p2, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object p1, p1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast p1, LMovements/CMoveBullet;

    .line 189
    invoke-virtual {p1, p0}, LMovements/CMoveBullet;->init2(LObjects/CObject;)V

    const/4 p1, -0x1

    if-eq v9, p1, :cond_0

    .line 195
    iget p1, p2, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 p1, p1, 0x200

    if-eqz p1, :cond_0

    .line 198
    iget-object p1, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object p1, p1, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object p1, p1, v9

    .line 199
    iget p1, p1, LFrame/CLayer;->dwOptions:I

    const p3, 0x20010

    and-int/2addr p1, p3

    const/16 p3, 0x10

    if-eq p1, p3, :cond_0

    .line 201
    iget-object p1, p2, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {p1}, LSprites/CRSpr;->obHide()V

    .line 208
    :cond_0
    iget-object p1, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1, p2}, LEvents/CEventProgram;->evt_AddCurrentObject(LObjects/CObject;)V

    .line 212
    iget p1, p0, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_2

    .line 214
    iget-object p1, p0, LObjects/CObject;->roa:LAnimations/CRAni;

    const/4 p2, 0x6

    invoke-virtual {p1, p2}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 216
    iget-object p1, p0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {p1, p2}, LAnimations/CRAni;->animation_Force(I)V

    .line 217
    iget-object p1, p0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {p1}, LAnimations/CRAni;->animation_OneLoop()V

    goto :goto_0

    .line 223
    :cond_1
    iget-object p1, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short p2, p2, LObjects/CObject;->hoNumber:S

    invoke-virtual {p1, p2}, LRunLoop/CRun;->destroy_Add(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public abstract spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V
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
.end method

.method public abstract spriteGetMask()LSprites/CMask;
.end method

.method public updateImageInfo()Z
    .locals 7

    .line 157
    iget-object v0, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    if-nez v0, :cond_0

    .line 158
    new-instance v0, LBanks/CImageInfo;

    invoke-direct {v0}, LBanks/CImageInfo;-><init>()V

    iput-object v0, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    .line 159
    :cond_0
    iget-object v0, p0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v2, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    iget-object v0, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v0, LObjects/CRCom;->rcImage:S

    iget-object v0, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v0, LObjects/CRCom;->rcAngle:F

    iget-object v0, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v0, LObjects/CRCom;->rcScaleX:F

    iget-object v0, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, v0, LObjects/CRCom;->rcScaleY:F

    invoke-virtual/range {v1 .. v6}, LBanks/CImageBank;->getImageInfoEx2(LBanks/CImageInfo;SFFF)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 161
    iget-object v0, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    iget v0, v0, LBanks/CImageInfo;->width:I

    iput v0, p0, LObjects/CObject;->hoImgWidth:I

    .line 162
    iget-object v0, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    iget v0, v0, LBanks/CImageInfo;->height:I

    iput v0, p0, LObjects/CObject;->hoImgHeight:I

    .line 163
    iget-object v0, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    iget v0, v0, LBanks/CImageInfo;->xSpot:I

    iput v0, p0, LObjects/CObject;->hoImgXSpot:I

    .line 164
    iget-object v0, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    iget v0, v0, LBanks/CImageInfo;->ySpot:I

    iput v0, p0, LObjects/CObject;->hoImgYSpot:I

    .line 165
    iget-object v0, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    iget v0, v0, LBanks/CImageInfo;->xAP:I

    iput v0, p0, LObjects/CObject;->hoImgXAP:I

    .line 166
    iget-object v0, p0, LObjects/CObject;->ifoTemp:LBanks/CImageInfo;

    iget v0, v0, LBanks/CImageInfo;->yAP:I

    iput v0, p0, LObjects/CObject;->hoImgYAP:I

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method
