.class public LAnimations/CRAni;
.super Ljava/lang/Object;
.source "CRAni.java"


# instance fields
.field anim_Defined:[S

.field public hoPtr:LObjects/CObject;

.field public raAnimCounter:I

.field public raAnimDelta:I

.field public raAnimDeltaSpeed:I

.field public raAnimDir:I

.field public raAnimDirForced:I

.field public raAnimDirOffset:LAnimations/CAnimDir;

.field public raAnimForced:I

.field public raAnimFrame:I

.field public raAnimFrameForced:I

.field public raAnimMaxSpeed:I

.field public raAnimMinSpeed:I

.field public raAnimNumberOfFrame:I

.field public raAnimOffset:LAnimations/CAnim;

.field public raAnimOn:I

.field public raAnimPreviousDir:I

.field public raAnimRepeat:I

.field public raAnimRepeatLoop:I

.field public raAnimSpeed:I

.field public raAnimSpeedForced:I

.field public raAnimStopped:Z

.field public raOldAngle:F

.field public raRoutineAnimation:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xf

    new-array v0, v0, [S

    .line 37
    fill-array-data v0, :array_0

    iput-object v0, p0, LAnimations/CRAni;->anim_Defined:[S

    const/high16 v0, -0x40800000    # -1.0f

    .line 81
    iput v0, p0, LAnimations/CRAni;->raOldAngle:F

    return-void

    nop

    :array_0
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x5s
        0x6s
        0x7s
        0x8s
        0x9s
        0xas
        0xbs
        0xcs
        0xds
        0xes
        0xfs
        -0x1s
    .end array-data
.end method


# virtual methods
.method public animDir_Force(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    and-int/lit8 p1, p1, 0x1f

    add-int/lit8 p1, p1, 0x1

    .line 603
    iput p1, p0, LAnimations/CRAni;->raAnimDirForced:I

    const/4 p1, 0x0

    .line 604
    invoke-virtual {p0, p1}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public animDir_Restore()V
    .locals 1

    const/4 v0, 0x0

    .line 613
    iput v0, p0, LAnimations/CRAni;->raAnimDirForced:I

    .line 614
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public animFrame_Force(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "frame"
        }
    .end annotation

    .line 659
    iget v0, p0, LAnimations/CRAni;->raAnimNumberOfFrame:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    :cond_0
    const/4 v0, 0x0

    if-gez p1, :cond_1

    const/4 p1, 0x0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    .line 667
    iput p1, p0, LAnimations/CRAni;->raAnimFrameForced:I

    .line 668
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public animFrame_Restore()V
    .locals 1

    const/4 v0, 0x0

    .line 677
    iput v0, p0, LAnimations/CRAni;->raAnimFrameForced:I

    .line 678
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public animIn(I)Z
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vbl"
        }
    .end annotation

    .line 223
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    .line 225
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcSpeed:I

    .line 226
    iget-object v2, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcAnim:I

    .line 230
    iget v3, p0, LAnimations/CRAni;->raAnimSpeedForced:I

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    add-int/lit8 v1, v3, -0x1

    :cond_0
    const/4 v3, 0x2

    const/4 v5, 0x0

    if-ne v2, v4, :cond_2

    if-nez v1, :cond_1

    const/4 v2, 0x0

    :cond_1
    const/16 v6, 0x4b

    if-lt v1, v6, :cond_2

    const/4 v2, 0x2

    .line 246
    :cond_2
    iget v6, p0, LAnimations/CRAni;->raAnimForced:I

    if-eqz v6, :cond_3

    add-int/lit8 v2, v6, -0x1

    .line 250
    :cond_3
    iget v6, p0, LAnimations/CRAni;->raAnimOn:I

    const/4 v7, -0x1

    if-eq v2, v6, :cond_5

    .line 252
    iput v2, p0, LAnimations/CRAni;->raAnimOn:I

    .line 253
    iget-object v6, v0, LOI/CObjectCommon;->ocAnimations:LAnimations/CAnimHeader;

    iget v6, v6, LAnimations/CAnimHeader;->ahAnimMax:I

    if-lt v2, v6, :cond_4

    .line 255
    iget-object v2, v0, LOI/CObjectCommon;->ocAnimations:LAnimations/CAnimHeader;

    iget v2, v2, LAnimations/CAnimHeader;->ahAnimMax:I

    sub-int/2addr v2, v4

    .line 257
    :cond_4
    iget-object v0, v0, LOI/CObjectCommon;->ocAnimations:LAnimations/CAnimHeader;

    iget-object v0, v0, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    aget-object v0, v0, v2

    .line 258
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    if-eq v0, v2, :cond_5

    .line 260
    iput-object v0, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    .line 261
    iput v7, p0, LAnimations/CRAni;->raAnimDir:I

    .line 263
    iput v5, p0, LAnimations/CRAni;->raAnimFrame:I

    .line 264
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoOEFlags:I

    const/high16 v2, 0x100000

    and-int/2addr v0, v2

    if-nez v0, :cond_5

    .line 265
    iput v5, p0, LAnimations/CRAni;->raAnimCounter:I

    .line 271
    :cond_5
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcDir:I

    rem-int/lit8 v0, v0, 0x20

    if-gez v0, :cond_6

    add-int/lit8 v0, v0, 0x20

    .line 277
    :cond_6
    iget v2, p0, LAnimations/CRAni;->raAnimDirForced:I

    if-eqz v2, :cond_7

    add-int/lit8 v0, v2, -0x1

    .line 283
    :cond_7
    iget v2, p0, LAnimations/CRAni;->raAnimDir:I

    if-eq v2, v0, :cond_15

    .line 285
    iput v0, p0, LAnimations/CRAni;->raAnimDir:I

    .line 288
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v2, v2, v0

    if-nez v2, :cond_c

    .line 292
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anAntiTrigo:[B

    aget-byte v2, v2, v0

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_8

    .line 294
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anAntiTrigo:[B

    aget-byte v0, v2, v0

    :goto_0
    and-int/lit8 v0, v0, 0x3f

    goto :goto_1

    .line 296
    :cond_8
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anTrigo:[B

    aget-byte v2, v2, v0

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_9

    .line 298
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anTrigo:[B

    aget-byte v0, v2, v0

    goto :goto_0

    .line 302
    :cond_9
    iget v2, p0, LAnimations/CRAni;->raAnimPreviousDir:I

    if-gez v2, :cond_a

    .line 304
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anTrigo:[B

    aget-byte v0, v2, v0

    goto :goto_0

    :cond_a
    sub-int v2, v0, v2

    and-int/lit8 v2, v2, 0x1f

    const/16 v6, 0xf

    if-le v2, v6, :cond_b

    .line 312
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anTrigo:[B

    aget-byte v0, v2, v0

    goto :goto_0

    .line 316
    :cond_b
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anAntiTrigo:[B

    aget-byte v0, v2, v0

    goto :goto_0

    .line 320
    :goto_1
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v0, v2, v0

    goto :goto_2

    .line 324
    :cond_c
    iput v0, p0, LAnimations/CRAni;->raAnimPreviousDir:I

    .line 325
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v0, v2, v0

    .line 329
    :goto_2
    iget-object v2, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v2, v2, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v2, v2, v5

    if-eqz v2, :cond_d

    iget-object v2, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget-short v2, v2, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_d

    .line 331
    iget-object v0, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    iget-object v0, v0, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v0, v0, v5

    .line 332
    iget-object v2, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, p0, LAnimations/CRAni;->raAnimDir:I

    mul-int/lit16 v6, v6, 0x168

    div-int/lit8 v6, v6, 0x20

    int-to-float v6, v6

    iput v6, v2, LObjects/CRCom;->rcAngle:F

    const/4 v2, 0x0

    .line 333
    iput-object v2, p0, LAnimations/CRAni;->raAnimDirOffset:LAnimations/CAnimDir;

    const/4 v2, 0x1

    goto :goto_3

    :cond_d
    const/4 v2, 0x0

    .line 337
    :goto_3
    iget-object v6, p0, LAnimations/CRAni;->raAnimDirOffset:LAnimations/CAnimDir;

    if-eq v6, v0, :cond_16

    .line 339
    iput-object v0, p0, LAnimations/CRAni;->raAnimDirOffset:LAnimations/CAnimDir;

    .line 340
    iget-short v6, v0, LAnimations/CAnimDir;->adRepeat:S

    iput v6, p0, LAnimations/CRAni;->raAnimRepeat:I

    .line 341
    iget-short v6, v0, LAnimations/CAnimDir;->adRepeatFrame:S

    iput v6, p0, LAnimations/CRAni;->raAnimRepeatLoop:I

    .line 343
    iget-byte v6, v0, LAnimations/CAnimDir;->adMinSpeed:B

    .line 344
    iget-byte v8, v0, LAnimations/CAnimDir;->adMaxSpeed:B

    .line 346
    iget v9, p0, LAnimations/CRAni;->raAnimMinSpeed:I

    if-ne v6, v9, :cond_e

    iget v9, p0, LAnimations/CRAni;->raAnimMaxSpeed:I

    if-eq v8, v9, :cond_f

    .line 348
    :cond_e
    iput v6, p0, LAnimations/CRAni;->raAnimMinSpeed:I

    .line 349
    iput v8, p0, LAnimations/CRAni;->raAnimMaxSpeed:I

    sub-int/2addr v8, v6

    .line 351
    iput v8, p0, LAnimations/CRAni;->raAnimDeltaSpeed:I

    .line 352
    iput v6, p0, LAnimations/CRAni;->raAnimDelta:I

    .line 353
    iput v7, p0, LAnimations/CRAni;->raAnimSpeed:I

    .line 356
    :cond_f
    iget-short v6, v0, LAnimations/CAnimDir;->adNumberOfFrame:S

    iput v6, p0, LAnimations/CRAni;->raAnimNumberOfFrame:I

    .line 357
    iget v8, p0, LAnimations/CRAni;->raAnimFrameForced:I

    if-eqz v8, :cond_10

    sub-int/2addr v8, v4

    if-lt v8, v6, :cond_10

    .line 359
    iput v5, p0, LAnimations/CRAni;->raAnimFrameForced:I

    .line 361
    :cond_10
    iget v8, p0, LAnimations/CRAni;->raAnimFrame:I

    if-lt v8, v6, :cond_11

    .line 363
    iput v5, p0, LAnimations/CRAni;->raAnimFrame:I

    .line 365
    :cond_11
    iget-object v0, v0, LAnimations/CAnimDir;->adFrames:[S

    iget v6, p0, LAnimations/CRAni;->raAnimFrame:I

    aget-short v0, v0, v6

    .line 366
    iget-boolean v6, p0, LAnimations/CRAni;->raAnimStopped:Z

    if-nez v6, :cond_12

    .line 368
    iget-object v6, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->roc:LObjects/CRCom;

    iput-short v0, v6, LObjects/CRCom;->rcImage:S

    .line 369
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    invoke-virtual {v0}, LObjects/CObject;->updateImageInfo()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 371
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, v0, LObjects/CRCom;->rcChanged:Z

    .line 372
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, v0, LObjects/CRCom;->rcCheckCollides:Z

    .line 375
    :cond_12
    iget v0, p0, LAnimations/CRAni;->raAnimNumberOfFrame:I

    if-ne v0, v4, :cond_16

    .line 377
    iget p1, p0, LAnimations/CRAni;->raAnimMinSpeed:I

    if-nez p1, :cond_13

    .line 379
    iput v5, p0, LAnimations/CRAni;->raAnimNumberOfFrame:I

    .line 381
    :cond_13
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short p1, p1, LObjects/CRCom;->rcImage:S

    if-nez p1, :cond_14

    return v5

    .line 386
    :cond_14
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    invoke-virtual {p1}, LObjects/CObject;->updateImageInfo()Z

    return v5

    :cond_15
    const/4 v2, 0x0

    :cond_16
    if-nez p1, :cond_17

    .line 394
    iget p1, p0, LAnimations/CRAni;->raAnimFrameForced:I

    if-nez p1, :cond_17

    return v5

    :cond_17
    if-nez v2, :cond_18

    .line 398
    iget p1, p0, LAnimations/CRAni;->raAnimNumberOfFrame:I

    if-nez p1, :cond_18

    return v5

    .line 404
    :cond_18
    iget p1, p0, LAnimations/CRAni;->raAnimDeltaSpeed:I

    .line 405
    iget v0, p0, LAnimations/CRAni;->raAnimSpeed:I

    const/16 v6, 0x64

    if-eq v1, v0, :cond_1e

    .line 407
    iput v1, p0, LAnimations/CRAni;->raAnimSpeed:I

    if-nez p1, :cond_19

    .line 411
    iget p1, p0, LAnimations/CRAni;->raAnimMinSpeed:I

    iput p1, p0, LAnimations/CRAni;->raAnimDelta:I

    .line 412
    iget p1, p0, LAnimations/CRAni;->raAnimSpeedForced:I

    if-eqz p1, :cond_1e

    sub-int/2addr p1, v4

    .line 414
    iput p1, p0, LAnimations/CRAni;->raAnimDelta:I

    goto :goto_4

    .line 419
    :cond_19
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMaxSpeed:I

    iget-object v8, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v8, v8, LObjects/CObject;->roc:LObjects/CRCom;

    iget v8, v8, LObjects/CRCom;->rcMinSpeed:I

    sub-int/2addr v0, v8

    if-nez v0, :cond_1c

    .line 422
    iget v0, p0, LAnimations/CRAni;->raAnimSpeedForced:I

    if-eqz v0, :cond_1b

    mul-int p1, p1, v1

    .line 425
    div-int/2addr p1, v6

    .line 426
    iget v0, p0, LAnimations/CRAni;->raAnimMinSpeed:I

    add-int/2addr p1, v0

    .line 427
    iget v0, p0, LAnimations/CRAni;->raAnimMaxSpeed:I

    if-le p1, v0, :cond_1a

    move p1, v0

    .line 431
    :cond_1a
    iput p1, p0, LAnimations/CRAni;->raAnimDelta:I

    goto :goto_4

    .line 435
    :cond_1b
    div-int/2addr p1, v3

    .line 436
    iget v0, p0, LAnimations/CRAni;->raAnimMinSpeed:I

    add-int/2addr p1, v0

    .line 437
    iput p1, p0, LAnimations/CRAni;->raAnimDelta:I

    goto :goto_4

    :cond_1c
    mul-int p1, p1, v1

    .line 443
    div-int/2addr p1, v0

    .line 444
    iget v0, p0, LAnimations/CRAni;->raAnimMinSpeed:I

    add-int/2addr p1, v0

    .line 445
    iget v0, p0, LAnimations/CRAni;->raAnimMaxSpeed:I

    if-le p1, v0, :cond_1d

    move p1, v0

    .line 449
    :cond_1d
    iput p1, p0, LAnimations/CRAni;->raAnimDelta:I

    .line 456
    :cond_1e
    :goto_4
    iget-object p1, p0, LAnimations/CRAni;->raAnimDirOffset:LAnimations/CAnimDir;

    .line 457
    iget v0, p0, LAnimations/CRAni;->raAnimFrameForced:I

    if-nez v0, :cond_28

    .line 461
    iget v0, p0, LAnimations/CRAni;->raAnimDelta:I

    if-nez v0, :cond_1f

    return v5

    .line 465
    :cond_1f
    iget-boolean v1, p0, LAnimations/CRAni;->raAnimStopped:Z

    if-eqz v1, :cond_20

    return v5

    .line 469
    :cond_20
    iget v1, p0, LAnimations/CRAni;->raAnimCounter:I

    .line 470
    iget v3, p0, LAnimations/CRAni;->raAnimFrame:I

    .line 473
    iget-object v7, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v7, v7, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v7, v7, LApplication/CRunFrame;->leFlags:I

    const v8, 0x8000

    and-int/2addr v7, v8

    if-eqz v7, :cond_21

    iget-object v7, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v7, v7, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v7, v7, LRunLoop/CRun;->rh4EventCount:I

    if-lez v7, :cond_21

    int-to-double v7, v0

    .line 475
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v9, v0, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    double-to-int v0, v7

    :cond_21
    add-int/2addr v1, v0

    :cond_22
    if-le v1, v6, :cond_27

    add-int/lit8 v1, v1, -0x64

    add-int/lit8 v3, v3, 0x1

    .line 484
    iget v0, p0, LAnimations/CRAni;->raAnimNumberOfFrame:I

    if-lt v3, v0, :cond_22

    .line 486
    iget v3, p0, LAnimations/CRAni;->raAnimRepeatLoop:I

    .line 487
    iget v7, p0, LAnimations/CRAni;->raAnimRepeat:I

    if-eqz v7, :cond_22

    add-int/lit8 v7, v7, -0x1

    .line 489
    iput v7, p0, LAnimations/CRAni;->raAnimRepeat:I

    if-nez v7, :cond_22

    sub-int/2addr v0, v4

    .line 492
    iput v0, p0, LAnimations/CRAni;->raAnimFrame:I

    .line 494
    iput v5, p0, LAnimations/CRAni;->raAnimNumberOfFrame:I

    .line 496
    iget v3, p0, LAnimations/CRAni;->raAnimForced:I

    if-eqz v3, :cond_23

    .line 498
    iput v5, p0, LAnimations/CRAni;->raAnimForced:I

    .line 499
    iput v5, p0, LAnimations/CRAni;->raAnimDirForced:I

    .line 500
    iput v5, p0, LAnimations/CRAni;->raAnimSpeedForced:I

    .line 503
    :cond_23
    iget-short v3, p1, LAnimations/CAnimDir;->adNumberOfFrame:S

    if-ge v0, v3, :cond_24

    .line 505
    iget-object p1, p1, LAnimations/CAnimDir;->adFrames:[S

    iget v0, p0, LAnimations/CRAni;->raAnimFrame:I

    aget-short p1, p1, v0

    .line 506
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v0, v0, LObjects/CRCom;->rcImage:S

    if-eq p1, v0, :cond_24

    .line 508
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-short p1, v0, LObjects/CRCom;->rcImage:S

    .line 509
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, p1, LObjects/CRCom;->rcChanged:Z

    .line 510
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, p1, LObjects/CRCom;->rcCheckCollides:Z

    .line 513
    :cond_24
    iput v1, p0, LAnimations/CRAni;->raAnimCounter:I

    .line 515
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short p1, p1, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit16 p1, p1, 0x200

    if-eqz p1, :cond_25

    return v5

    :cond_25
    if-eqz v2, :cond_26

    .line 522
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, p1, LObjects/CRCom;->rcChanged:Z

    .line 523
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, p1, LObjects/CRCom;->rcCheckCollides:Z

    .line 524
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    invoke-virtual {p1}, LObjects/CObject;->updateImageInfo()Z

    :cond_26
    const/high16 p1, -0x20000

    .line 527
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-short v0, v0, LObjects/CObject;->hoType:S

    const v1, 0xffff

    and-int/2addr v0, v1

    or-int/2addr p1, v0

    .line 529
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roa:LAnimations/CRAni;

    iget v1, v1, LAnimations/CRAni;->raAnimOn:I

    iput v1, v0, LEvents/CEventProgram;->rhCurParam0:I

    .line 530
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v1, p1}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    move-result p1

    return p1

    .line 535
    :cond_27
    iput v1, p0, LAnimations/CRAni;->raAnimCounter:I

    goto :goto_5

    :cond_28
    add-int/lit8 v3, v0, -0x1

    .line 541
    :goto_5
    iput v3, p0, LAnimations/CRAni;->raAnimFrame:I

    .line 542
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, v0, LObjects/CRCom;->rcChanged:Z

    .line 543
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, v0, LObjects/CRCom;->rcCheckCollides:Z

    .line 544
    iget-object p1, p1, LAnimations/CAnimDir;->adFrames:[S

    aget-short p1, p1, v3

    .line 545
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v0, v0, LObjects/CRCom;->rcImage:S

    if-ne p1, v0, :cond_29

    iget v0, p0, LAnimations/CRAni;->raOldAngle:F

    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcAngle:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2a

    .line 547
    :cond_29
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-short p1, v0, LObjects/CRCom;->rcImage:S

    .line 548
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcAngle:F

    iput p1, p0, LAnimations/CRAni;->raOldAngle:F

    .line 549
    iget-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    invoke-virtual {p1}, LObjects/CObject;->updateImageInfo()Z

    :cond_2a
    return v5
.end method

.method public animSpeed_Force(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    const/4 v0, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    const/16 v1, 0x64

    if-le p1, v1, :cond_1

    const/16 p1, 0x64

    :cond_1
    add-int/lit8 p1, p1, 0x1

    .line 630
    iput p1, p0, LAnimations/CRAni;->raAnimSpeedForced:I

    .line 631
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public animSpeed_Restore()V
    .locals 1

    const/4 v0, 0x0

    .line 639
    iput v0, p0, LAnimations/CRAni;->raAnimCounter:I

    .line 640
    iput v0, p0, LAnimations/CRAni;->raAnimSpeedForced:I

    .line 641
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public anim_Appear()V
    .locals 3

    const/4 v0, 0x1

    .line 686
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    .line 689
    iget v1, p0, LAnimations/CRAni;->raAnimForced:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v1, 0x0

    .line 692
    invoke-virtual {p0, v1}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0, v0}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 700
    :cond_0
    iput v0, p0, LAnimations/CRAni;->raRoutineAnimation:I

    .line 701
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v1}, LRunLoop/CRun;->init_Disappear(LObjects/CObject;)V

    goto :goto_1

    .line 695
    :cond_1
    :goto_0
    iput v1, p0, LAnimations/CRAni;->raRoutineAnimation:I

    .line 696
    invoke-virtual {p0}, LAnimations/CRAni;->animation_Restore()V

    :cond_2
    :goto_1
    return-void
.end method

.method anim_Disappear()V
    .locals 2

    const/4 v0, 0x1

    .line 713
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    .line 714
    iget v0, p0, LAnimations/CRAni;->raAnimForced:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    .line 716
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-short v1, v1, LObjects/CObject;->hoNumber:S

    invoke-virtual {v0, v1}, LRunLoop/CRun;->destroy_Add(I)V

    :cond_0
    return-void
.end method

.method public anim_Exist(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animId"
        }
    .end annotation

    .line 559
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocAnimations:LAnimations/CAnimHeader;

    .line 560
    iget-object v0, v0, LAnimations/CAnimHeader;->ahAnimExists:[B

    aget-byte p1, v0, p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public anim_Restart()V
    .locals 1

    const/4 v0, -0x1

    .line 649
    iput v0, p0, LAnimations/CRAni;->raAnimOn:I

    const/4 v0, 0x0

    .line 650
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public animate()Z
    .locals 3

    .line 182
    iget v0, p0, LAnimations/CRAni;->raRoutineAnimation:I

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return v2

    .line 190
    :cond_0
    invoke-virtual {p0}, LAnimations/CRAni;->anim_Disappear()V

    return v2

    .line 187
    :cond_1
    invoke-virtual {p0}, LAnimations/CRAni;->anim_Appear()V

    return v2

    .line 185
    :cond_2
    invoke-virtual {p0}, LAnimations/CRAni;->animations()Z

    move-result v0

    return v0
.end method

.method public animation_Force(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anim"
        }
    .end annotation

    add-int/lit8 p1, p1, 0x1

    .line 583
    iput p1, p0, LAnimations/CRAni;->raAnimForced:I

    const/4 p1, 0x0

    .line 584
    invoke-virtual {p0, p1}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public animation_OneLoop()V
    .locals 1

    .line 572
    iget v0, p0, LAnimations/CRAni;->raAnimRepeat:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 574
    iput v0, p0, LAnimations/CRAni;->raAnimRepeat:I

    :cond_0
    return-void
.end method

.method public animation_Restore()V
    .locals 1

    const/4 v0, 0x0

    .line 593
    iput v0, p0, LAnimations/CRAni;->raAnimForced:I

    .line 594
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public animations()Z
    .locals 2

    .line 201
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    .line 202
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcOldX:I

    .line 203
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v0, v1

    .line 204
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcOldX1:I

    .line 205
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v0, v1

    .line 206
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcOldX2:I

    .line 208
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    .line 209
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcOldY:I

    .line 210
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v0, v1

    .line 211
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcOldY1:I

    .line 212
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v0, v1

    .line 213
    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcOldY2:I

    .line 215
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v1, v1, LObjects/CRCom;->rcImage:S

    iput-short v1, v0, LObjects/CRCom;->rcOldImage:S

    .line 216
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcAngle:F

    iput v1, v0, LObjects/CRCom;->rcOldAngle:F

    const/4 v0, 0x1

    .line 218
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    move-result v0

    return v0
.end method

.method check_Animate()V
    .locals 1

    const/4 v0, 0x0

    .line 165
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animIn(I)Z

    return-void
.end method

.method public extAnimations(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anim"
        }
    .end annotation

    .line 173
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcAnim:I

    .line 174
    invoke-virtual {p0}, LAnimations/CRAni;->animate()Z

    return-void
.end method

.method public init(LObjects/CObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ho"
        }
    .end annotation

    .line 87
    iput-object p1, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    const/4 p1, 0x0

    .line 91
    iput p1, p0, LAnimations/CRAni;->raRoutineAnimation:I

    const/4 v0, 0x1

    .line 92
    invoke-virtual {p0, v0}, LAnimations/CRAni;->init_Animation(I)V

    const/4 v1, 0x3

    .line 96
    invoke-virtual {p0, v1}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 98
    iput v0, p0, LAnimations/CRAni;->raRoutineAnimation:I

    .line 99
    invoke-virtual {p0, v1}, LAnimations/CRAni;->animation_Force(I)V

    .line 100
    invoke-virtual {p0}, LAnimations/CRAni;->animation_OneLoop()V

    .line 101
    invoke-virtual {p0}, LAnimations/CRAni;->animations()Z

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 108
    :goto_0
    iget-object v1, p0, LAnimations/CRAni;->anim_Defined:[S

    aget-short v2, v1, v0

    if-ltz v2, :cond_2

    .line 110
    aget-short v1, v1, v0

    invoke-virtual {p0, v1}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 115
    :cond_2
    :goto_1
    iget-object v1, p0, LAnimations/CRAni;->anim_Defined:[S

    aget-short v0, v1, v0

    if-gez v0, :cond_3

    const/4 v0, 0x4

    .line 117
    invoke-virtual {p0, v0}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x2

    .line 119
    iput v1, p0, LAnimations/CRAni;->raRoutineAnimation:I

    .line 120
    invoke-virtual {p0, v0}, LAnimations/CRAni;->animation_Force(I)V

    .line 121
    invoke-virtual {p0}, LAnimations/CRAni;->animation_OneLoop()V

    .line 123
    iput p1, p0, LAnimations/CRAni;->raAnimCounter:I

    .line 124
    iput p1, p0, LAnimations/CRAni;->raAnimFrame:I

    const/4 p1, 0x0

    .line 125
    iput-object p1, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    .line 126
    iput-object p1, p0, LAnimations/CRAni;->raAnimDirOffset:LAnimations/CAnimDir;

    const/4 p1, -0x1

    .line 127
    iput p1, p0, LAnimations/CRAni;->raAnimOn:I

    .line 128
    iput p1, p0, LAnimations/CRAni;->raAnimPreviousDir:I

    .line 130
    invoke-virtual {p0}, LAnimations/CRAni;->animations()Z

    :cond_3
    :goto_2
    return-void
.end method

.method public init_Animation(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anim"
        }
    .end annotation

    .line 142
    iget-object v0, p0, LAnimations/CRAni;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcAnim:I

    const/4 p1, 0x0

    .line 143
    iput-boolean p1, p0, LAnimations/CRAni;->raAnimStopped:Z

    .line 144
    iput p1, p0, LAnimations/CRAni;->raAnimForced:I

    .line 145
    iput p1, p0, LAnimations/CRAni;->raAnimDirForced:I

    .line 146
    iput p1, p0, LAnimations/CRAni;->raAnimSpeedForced:I

    .line 147
    iput p1, p0, LAnimations/CRAni;->raAnimFrameForced:I

    .line 148
    iput p1, p0, LAnimations/CRAni;->raAnimCounter:I

    .line 149
    iput p1, p0, LAnimations/CRAni;->raAnimFrame:I

    const/4 p1, 0x0

    .line 150
    iput-object p1, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    .line 151
    iput-object p1, p0, LAnimations/CRAni;->raAnimDirOffset:LAnimations/CAnimDir;

    const/4 v0, -0x1

    .line 152
    iput v0, p0, LAnimations/CRAni;->raAnimOn:I

    .line 153
    iput v0, p0, LAnimations/CRAni;->raAnimMinSpeed:I

    .line 154
    iput v0, p0, LAnimations/CRAni;->raAnimPreviousDir:I

    .line 155
    iput-object p1, p0, LAnimations/CRAni;->raAnimOffset:LAnimations/CAnim;

    .line 156
    iput-object p1, p0, LAnimations/CRAni;->raAnimDirOffset:LAnimations/CAnimDir;

    .line 157
    invoke-virtual {p0}, LAnimations/CRAni;->animations()Z

    return-void
.end method
