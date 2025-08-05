.class public abstract LMovements/CMove;
.super Ljava/lang/Object;
.source "CMove.java"


# static fields
.field public static final CosSurSin32:[I

.field public static final Cosinus32:[I

.field public static Joy2Dir:[B = null

.field public static final MVTOPT_8DIR_STICK:B = 0x1t

.field public static final Sinus32:[I

.field static accelerators:[I

.field public static final mvap_TableDirs:[I


# instance fields
.field public hoPtr:LObjects/CObject;

.field public rmAcc:I

.field public rmAccValue:I

.field public rmCollisionCount:S

.field public rmDec:I

.field public rmDecValue:I

.field public rmOpt:B

.field public rmStopSpeed:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x20

    new-array v1, v0, [I

    .line 53
    fill-array-data v1, :array_0

    sput-object v1, LMovements/CMove;->Cosinus32:[I

    new-array v0, v0, [I

    .line 60
    fill-array-data v0, :array_1

    sput-object v0, LMovements/CMove;->Sinus32:[I

    const/16 v0, 0x65

    new-array v0, v0, [I

    .line 70
    fill-array-data v0, :array_2

    sput-object v0, LMovements/CMove;->accelerators:[I

    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 87
    fill-array-data v0, :array_3

    sput-object v0, LMovements/CMove;->Joy2Dir:[B

    const/16 v0, 0x12

    new-array v0, v0, [I

    .line 108
    fill-array-data v0, :array_4

    sput-object v0, LMovements/CMove;->CosSurSin32:[I

    const/16 v0, 0x90

    new-array v0, v0, [I

    .line 112
    fill-array-data v0, :array_5

    sput-object v0, LMovements/CMove;->mvap_TableDirs:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x100
        0xfb
        0xec
        0xd4
        0xb5
        0x8e
        0x61
        0x31
        0x0
        -0x31
        -0x61
        -0x8e
        -0xb5
        -0xd4
        -0xec
        -0xfb
        -0x100
        -0xfb
        -0xec
        -0xd4
        -0xb5
        -0x8e
        -0x61
        -0x31
        0x0
        0x31
        0x61
        0x8e
        0xb5
        0xd4
        0xec
        0xfb
    .end array-data

    :array_1
    .array-data 4
        0x0
        -0x31
        -0x61
        -0x8e
        -0xb5
        -0xd4
        -0xec
        -0xfb
        -0x100
        -0xfb
        -0xec
        -0xd4
        -0xb5
        -0x8e
        -0x61
        -0x31
        0x0
        0x31
        0x61
        0x8e
        0xb5
        0xd4
        0xec
        0xfb
        0x100
        0xfb
        0xec
        0xd4
        0xb5
        0x8e
        0x61
        0x31
    .end array-data

    :array_2
    .array-data 4
        0x2
        0x3
        0x4
        0x6
        0x8
        0xa
        0xc
        0x10
        0x14
        0x18
        0x30
        0x38
        0x40
        0x48
        0x50
        0x58
        0x60
        0x68
        0x70
        0x78
        0x90
        0xa0
        0xb0
        0xc0
        0xd0
        0xe0
        0xf0
        0x100
        0x110
        0x120
        0x140
        0x150
        0x160
        0x170
        0x180
        0x190
        0x1a0
        0x1b0
        0x1c0
        0x1e0
        0x200
        0x220
        0x230
        0x250
        0x270
        0x280
        0x2a0
        0x2b0
        0x2d0
        0x2e0
        0x300
        0x310
        0x330
        0x350
        0x360
        0x380
        0x3a0
        0x3b0
        0x3d0
        0x3e0
        0x400
        0x460
        0x4c0
        0x520
        0x5a0
        0x600
        0x660
        0x6c0
        0x720
        0x7a0
        0x800
        0x8c0
        0x980
        0xa80
        0xb40
        0xc00
        0xcc0
        0xd80
        0xe80
        0xf40
        0x1000
        0x1990
        0x1332
        0x1460
        0x1664
        0x1800
        0x1999
        0x1b32
        0x1cc6
        0x1e64
        0x2000
        0x266c
        0x2d98
        0x3404
        0x3a70
        0x40dc
        0x4748
        0x4db4
        0x5400
        0x6400
        0x6400
    .end array-data

    :array_3
    .array-data 1
        -0x1t
        0x8t
        0x18t
        -0x1t
        0x10t
        0xct
        0x14t
        0x10t
        0x0t
        0x4t
        0x1ct
        0x0t
        -0x1t
        0x8t
        0x18t
        -0x1t
    .end array-data

    :array_4
    .array-data 4
        0xa27
        0x0
        0x34c
        0x1f
        0x1df
        0x1e
        0x138
        0x1d
        0xd2
        0x1c
        0x89
        0x1b
        0x4e
        0x1a
        0x19
        0x19
        0x0
        0x18
    .end array-data

    :array_5
    .array-data 4
        0x0
        -0x2
        0x0
        0x2
        0x0
        -0x4
        0x0
        0x4
        0x0
        -0x8
        0x0
        0x8
        -0x4
        0x0
        -0x8
        0x0
        0x0
        0x0
        -0x2
        -0x2
        0x2
        0x2
        -0x4
        -0x4
        0x4
        0x4
        -0x8
        -0x8
        0x8
        0x8
        -0x4
        0x4
        -0x8
        0x8
        0x0
        0x0
        -0x2
        0x0
        0x2
        0x0
        -0x4
        0x0
        0x4
        0x0
        -0x8
        0x0
        0x8
        0x0
        0x0
        0x4
        0x0
        0x8
        0x0
        0x0
        -0x2
        0x2
        0x2
        -0x2
        -0x4
        0x4
        0x4
        -0x4
        -0x8
        0x8
        0x8
        -0x8
        0x4
        0x4
        0x8
        0x8
        0x0
        0x0
        0x0
        0x2
        0x0
        -0x2
        0x0
        0x4
        0x0
        -0x4
        0x0
        0x8
        0x0
        -0x8
        0x4
        0x0
        0x8
        0x0
        0x0
        0x0
        0x2
        0x2
        -0x2
        -0x2
        0x4
        0x4
        -0x4
        -0x4
        0x8
        0x8
        -0x8
        -0x8
        0x4
        -0x4
        0x8
        -0x8
        0x0
        0x0
        0x2
        0x0
        -0x2
        0x0
        0x4
        0x0
        -0x4
        0x0
        0x8
        0x0
        -0x8
        0x0
        0x0
        -0x4
        0x0
        -0x8
        0x0
        0x0
        0x2
        -0x2
        -0x2
        0x2
        0x4
        -0x4
        -0x4
        0x4
        0x8
        -0x8
        -0x8
        0x8
        -0x4
        -0x4
        -0x8
        -0x8
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDeltaX(II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pente",
            "angle"
        }
    .end annotation

    .line 689
    sget-object v0, LMovements/CMove;->Cosinus32:[I

    aget p1, v0, p1

    mul-int p0, p0, p1

    div-int/lit16 p0, p0, 0x100

    return p0
.end method

.method public static getDeltaY(II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pente",
            "angle"
        }
    .end annotation

    .line 694
    sget-object v0, LMovements/CMove;->Sinus32:[I

    aget p1, v0, p1

    mul-int p0, p0, p1

    div-int/lit16 p0, p0, 0x100

    return p0
.end method


# virtual methods
.method public abstract bounce()V
.end method

.method public getAcc()I
    .locals 2

    .line 796
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    .line 798
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 799
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->getAcceleration()I

    move-result v0

    return v0

    .line 801
    :cond_0
    iget v0, p0, LMovements/CMove;->rmAcc:I

    return v0
.end method

.method public getAccelerator(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "acceleration"
        }
    .end annotation

    const/16 v0, 0x64

    if-gt p1, v0, :cond_0

    .line 218
    sget-object v0, LMovements/CMove;->accelerators:[I

    aget p1, v0, p1

    return p1

    :cond_0
    shl-int/lit8 p1, p1, 0x8

    return p1
.end method

.method public getDec()I
    .locals 2

    .line 806
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    .line 808
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 809
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->getDeceleration()I

    move-result v0

    return v0

    .line 811
    :cond_0
    iget v0, p0, LMovements/CMove;->rmDec:I

    return v0
.end method

.method public getDir()I
    .locals 2

    .line 776
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    .line 778
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 779
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->getDir()I

    move-result v0

    return v0

    .line 781
    :cond_0
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcDir:I

    return v0
.end method

.method public getGravity()I
    .locals 2

    .line 816
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    .line 818
    move-object v0, p0

    check-cast v0, LMovements/CMovePlatform;

    .line 819
    iget v0, v0, LMovements/CMovePlatform;->MP_Gravity:I

    return v0

    .line 821
    :cond_0
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_1

    .line 823
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 824
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->getGravity()I

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getSpeed()I
    .locals 2

    .line 786
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    .line 788
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 789
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->getSpeed()I

    move-result v0

    return v0

    .line 791
    :cond_0
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    return v0
.end method

.method public abstract init(LObjects/CObject;LMovements/CMoveDef;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "mvPtr"
        }
    .end annotation
.end method

.method public abstract kill()V
.end method

.method mbApproachSprite(IIIIZLServices/CPoint;)Z
    .locals 6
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
            "destX",
            "destY",
            "maxX",
            "maxY",
            "flag",
            "ptFinal"
        }
    .end annotation

    add-int v0, p1, p3

    .line 629
    div-int/lit8 v0, v0, 0x2

    add-int v1, p2, p4

    .line 630
    div-int/lit8 v1, v1, 0x2

    move v4, p2

    move p2, p1

    move p1, v0

    move v0, p4

    move p4, p3

    move p3, v4

    .line 635
    :goto_0
    invoke-virtual {p0, p1, v1, p5}, LMovements/CMove;->tst_Position(IIZ)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    add-int p4, p1, p2

    .line 642
    div-int/lit8 p4, p4, 0x2

    add-int v0, v1, p3

    .line 643
    div-int/lit8 v0, v0, 0x2

    if-ne p4, p1, :cond_2

    if-ne v0, v1, :cond_2

    if-ne p1, p2, :cond_0

    if-eq v1, p3, :cond_1

    .line 648
    :cond_0
    invoke-virtual {p0, p2, p3, p5}, LMovements/CMove;->tst_Position(IIZ)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move p2, p4

    move p3, v0

    .line 654
    :goto_1
    iput p2, p6, LServices/CPoint;->x:I

    .line 655
    iput p3, p6, LServices/CPoint;->y:I

    return v3

    :cond_2
    move v4, p4

    move p4, p1

    move p1, v4

    move v5, v1

    move v1, v0

    move v0, v5

    goto :goto_0

    :cond_3
    add-int p2, p4, p1

    .line 666
    div-int/lit8 p2, p2, 0x2

    add-int p3, v0, v1

    .line 667
    div-int/lit8 p3, p3, 0x2

    if-ne p2, p1, :cond_6

    if-ne p3, v1, :cond_6

    if-ne p4, p1, :cond_4

    if-eq v0, v1, :cond_5

    .line 672
    :cond_4
    invoke-virtual {p0, p4, v0, p5}, LMovements/CMove;->tst_Position(IIZ)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 674
    iput p4, p6, LServices/CPoint;->x:I

    .line 675
    iput v0, p6, LServices/CPoint;->y:I

    return v3

    .line 679
    :cond_5
    iput p2, p6, LServices/CPoint;->x:I

    .line 680
    iput p3, p6, LServices/CPoint;->y:I

    const/4 p1, 0x0

    return p1

    :cond_6
    move v4, p2

    move p2, p1

    move p1, v4

    move v5, v1

    move v1, p3

    move p3, v5

    goto :goto_0
.end method

.method mb_Approach(Z)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flag"
        }
    .end annotation

    .line 308
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v0, v0, LEvents/CEventProgram;->rhCurCode:I

    const/high16 v1, -0x10000

    and-int/2addr v0, v1

    const/high16 v1, -0xe0000

    if-eq v0, v1, :cond_5

    const/high16 v1, -0xd0000

    if-eq v0, v1, :cond_5

    const/high16 p1, -0xc0000

    if-eq v0, p1, :cond_0

    goto/16 :goto_0

    .line 316
    :cond_0
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget p1, p1, LObjects/CObject;->hoX:I

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr p1, v0

    .line 317
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v0, v1

    .line 318
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v2, p1

    iget-object v3, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v3, v0

    invoke-virtual {v1, p1, v0, v2, v3}, LRunLoop/CRun;->quadran_Out(IIII)I

    move-result p1

    .line 319
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    .line 320
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoY:I

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_1

    .line 323
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoImgXSpot:I

    :cond_1
    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_2

    .line 327
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhLevelSx:I

    iget-object v2, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgWidth:I

    sub-int/2addr v0, v2

    iget-object v2, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgXSpot:I

    add-int/2addr v0, v2

    :cond_2
    and-int/lit8 v2, p1, 0x4

    if-eqz v2, :cond_3

    .line 331
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgYSpot:I

    :cond_3
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_4

    .line 335
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget p1, p1, LRunLoop/CRun;->rhLevelSy:I

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgHeight:I

    sub-int/2addr p1, v1

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgYSpot:I

    add-int/2addr v1, p1

    .line 337
    :cond_4
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iput v0, p1, LObjects/CObject;->hoX:I

    .line 338
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iput v1, p1, LObjects/CObject;->hoY:I

    return-void

    .line 347
    :cond_5
    new-instance v0, LServices/CPoint;

    invoke-direct {v0}, LServices/CPoint;-><init>()V

    .line 348
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v3, v1, LObjects/CObject;->hoX:I

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v4, v1, LObjects/CObject;->hoY:I

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v1, LObjects/CRCom;->rcOldX:I

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, v1, LObjects/CRCom;->rcOldY:I

    move-object v2, p0

    move v7, p1

    move-object v8, v0

    invoke-virtual/range {v2 .. v8}, LMovements/CMove;->mbApproachSprite(IIIIZLServices/CPoint;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 350
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v0, LServices/CPoint;->x:I

    iput v1, p1, LObjects/CObject;->hoX:I

    .line 351
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LServices/CPoint;->y:I

    iput v0, p1, LObjects/CObject;->hoY:I

    return-void

    .line 354
    :cond_6
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcDir:I

    shr-int/lit8 v0, v0, 0x2

    mul-int/lit8 v0, v0, 0x12

    .line 357
    :cond_7
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    sget-object v2, LMovements/CMove;->mvap_TableDirs:[I

    aget v3, v2, v0

    add-int/2addr v1, v3

    iget-object v3, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoY:I

    add-int/lit8 v4, v0, 0x1

    aget v5, v2, v4

    add-int/2addr v3, v5

    invoke-virtual {p0, v1, v3, p1}, LMovements/CMove;->tst_Position(IIZ)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 362
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, p1, LObjects/CObject;->hoX:I

    aget v0, v2, v0

    add-int/2addr v1, v0

    iput v1, p1, LObjects/CObject;->hoX:I

    .line 363
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, p1, LObjects/CObject;->hoY:I

    aget v1, v2, v4

    add-int/2addr v0, v1

    iput v0, p1, LObjects/CObject;->hoY:I

    return-void

    :cond_8
    add-int/lit8 v0, v0, 0x2

    .line 367
    aget v1, v2, v0

    if-nez v1, :cond_7

    add-int/lit8 v1, v0, 0x1

    aget v1, v2, v1

    if-nez v1, :cond_7

    if-nez p1, :cond_a

    .line 373
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldX:I

    iput v0, p1, LObjects/CObject;->hoX:I

    .line 374
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldY:I

    iput v0, p1, LObjects/CObject;->hoY:I

    .line 375
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short p1, p1, LObjects/CRCom;->rcOldImage:S

    if-ltz p1, :cond_9

    .line 377
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v0, v0, LObjects/CRCom;->rcOldImage:S

    iput-short v0, p1, LObjects/CRCom;->rcImage:S

    .line 379
    :cond_9
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldAngle:F

    iput v0, p1, LObjects/CRCom;->rcAngle:F

    :cond_a
    :goto_0
    return-void
.end method

.method public abstract move()V
.end method

.method public moveAtStart(LMovements/CMoveDef;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mvPtr"
        }
    .end annotation

    .line 208
    iget-byte p1, p1, LMovements/CMoveDef;->mvMoveAtStart:B

    if-nez p1, :cond_0

    .line 210
    invoke-virtual {p0}, LMovements/CMove;->stop()V

    :cond_0
    return-void
.end method

.method mpApproachSprite(IIIISSLServices/CPoint;)Z
    .locals 17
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
            "destX",
            "destY",
            "maxX",
            "maxY",
            "htFoot",
            "planCol",
            "ptFinal"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p7

    add-int v0, p1, p3

    .line 559
    div-int/lit8 v0, v0, 0x2

    add-int v1, p2, p4

    .line 560
    div-int/lit8 v1, v1, 0x2

    move/from16 v9, p1

    move/from16 v11, p2

    move/from16 v12, p3

    move/from16 v13, p4

    move v8, v0

    move v10, v1

    .line 565
    :goto_0
    iget-object v0, v6, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowX:I

    add-int v1, v8, v0

    iget-object v0, v6, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowY:I

    add-int v2, v10, v0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move/from16 v3, p5

    move/from16 v4, p6

    invoke-virtual/range {v0 .. v5}, LMovements/CMove;->tst_SpritePosition(IISSZ)Z

    move-result v0

    const/4 v14, 0x1

    if-eqz v0, :cond_3

    add-int v0, v8, v9

    .line 572
    div-int/lit8 v12, v0, 0x2

    add-int v0, v10, v11

    .line 573
    div-int/lit8 v13, v0, 0x2

    if-ne v12, v8, :cond_2

    if-ne v13, v10, :cond_2

    if-ne v8, v9, :cond_0

    if-eq v10, v11, :cond_1

    .line 578
    :cond_0
    iget-object v0, v6, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowX:I

    add-int v1, v9, v0

    iget-object v0, v6, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowY:I

    add-int v2, v11, v0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move/from16 v3, p5

    move/from16 v4, p6

    invoke-virtual/range {v0 .. v5}, LMovements/CMove;->tst_SpritePosition(IISSZ)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v9, v12

    move v11, v13

    .line 584
    :goto_1
    iput v9, v7, LServices/CPoint;->x:I

    .line 585
    iput v11, v7, LServices/CPoint;->y:I

    return v14

    :cond_2
    move v15, v12

    move v12, v8

    move v8, v15

    move/from16 v16, v13

    move v13, v10

    goto :goto_2

    :cond_3
    add-int v0, v12, v8

    .line 596
    div-int/lit8 v9, v0, 0x2

    add-int v0, v13, v10

    .line 597
    div-int/lit8 v11, v0, 0x2

    if-ne v9, v8, :cond_6

    if-ne v11, v10, :cond_6

    if-ne v12, v8, :cond_4

    if-eq v13, v10, :cond_5

    .line 602
    :cond_4
    iget-object v0, v6, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowX:I

    add-int v1, v12, v0

    iget-object v0, v6, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowY:I

    add-int v2, v13, v0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move/from16 v3, p5

    move/from16 v4, p6

    invoke-virtual/range {v0 .. v5}, LMovements/CMove;->tst_SpritePosition(IISSZ)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 604
    iput v12, v7, LServices/CPoint;->x:I

    .line 605
    iput v13, v7, LServices/CPoint;->y:I

    return v14

    .line 609
    :cond_5
    iput v9, v7, LServices/CPoint;->x:I

    .line 610
    iput v11, v7, LServices/CPoint;->y:I

    const/4 v0, 0x0

    return v0

    :cond_6
    move v15, v9

    move v9, v8

    move v8, v15

    move/from16 v16, v11

    move v11, v10

    :goto_2
    move/from16 v10, v16

    goto/16 :goto_0
.end method

.method public mv_Approach(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bStickToObjects"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 232
    invoke-virtual {p0, v0}, LMovements/CMove;->mb_Approach(Z)V

    return-void

    .line 238
    :cond_0
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget p1, p1, LEvents/CEventProgram;->rhCurCode:I

    const/high16 v1, -0x10000

    and-int/2addr p1, v1

    const/high16 v1, -0xe0000

    if-eq p1, v1, :cond_6

    const/high16 v1, -0xd0000

    if-eq p1, v1, :cond_6

    const/high16 v0, -0xc0000

    if-eq p1, v0, :cond_1

    return-void

    .line 246
    :cond_1
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget p1, p1, LObjects/CObject;->hoX:I

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr p1, v0

    .line 247
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v0, v1

    .line 248
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v2, p1

    iget-object v3, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v3, v0

    invoke-virtual {v1, p1, v0, v2, v3}, LRunLoop/CRun;->quadran_Out(IIII)I

    move-result p1

    .line 249
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    .line 250
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoY:I

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_2

    .line 253
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoImgXSpot:I

    :cond_2
    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_3

    .line 257
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhLevelSx:I

    iget-object v2, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgWidth:I

    sub-int/2addr v0, v2

    iget-object v2, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgXSpot:I

    add-int/2addr v0, v2

    :cond_3
    and-int/lit8 v2, p1, 0x4

    if-eqz v2, :cond_4

    .line 261
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgYSpot:I

    :cond_4
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_5

    .line 265
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget p1, p1, LRunLoop/CRun;->rhLevelSy:I

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgHeight:I

    sub-int/2addr p1, v1

    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoImgYSpot:I

    add-int/2addr v1, p1

    .line 267
    :cond_5
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iput v0, p1, LObjects/CObject;->hoX:I

    .line 268
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iput v1, p1, LObjects/CObject;->hoY:I

    return-void

    .line 272
    :cond_6
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcDir:I

    shr-int/lit8 p1, p1, 0x2

    mul-int/lit8 p1, p1, 0x12

    .line 275
    :cond_7
    iget-object v1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    sget-object v2, LMovements/CMove;->mvap_TableDirs:[I

    aget v3, v2, p1

    add-int/2addr v1, v3

    iget-object v3, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoY:I

    add-int/lit8 v4, p1, 0x1

    aget v5, v2, v4

    add-int/2addr v3, v5

    invoke-virtual {p0, v1, v3, v0}, LMovements/CMove;->tst_Position(IIZ)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 280
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v1, v0, LObjects/CObject;->hoX:I

    aget p1, v2, p1

    add-int/2addr v1, p1

    iput v1, v0, LObjects/CObject;->hoX:I

    .line 281
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, p1, LObjects/CObject;->hoY:I

    aget v1, v2, v4

    add-int/2addr v0, v1

    iput v0, p1, LObjects/CObject;->hoY:I

    return-void

    :cond_8
    add-int/lit8 p1, p1, 0x2

    .line 285
    aget v1, v2, p1

    if-nez v1, :cond_7

    add-int/lit8 v1, p1, 0x1

    aget v1, v2, v1

    if-nez v1, :cond_7

    .line 291
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldX:I

    iput v0, p1, LObjects/CObject;->hoX:I

    .line 292
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldY:I

    iput v0, p1, LObjects/CObject;->hoY:I

    .line 293
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short p1, p1, LObjects/CRCom;->rcOldImage:S

    if-ltz p1, :cond_9

    .line 295
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v0, v0, LObjects/CRCom;->rcOldImage:S

    iput-short v0, p1, LObjects/CRCom;->rcImage:S

    .line 297
    :cond_9
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldAngle:F

    iput v0, p1, LObjects/CRCom;->rcAngle:F

    return-void
.end method

.method public newMake_Move(II)Z
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "speed",
            "angle"
        }
    .end annotation

    .line 140
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, v0, LRunLoop/CRun;->rh3CollisionCount:S

    const/4 v2, 0x1

    add-int/2addr v1, v2

    int-to-short v1, v1

    iput-short v1, v0, LRunLoop/CRun;->rh3CollisionCount:S

    .line 141
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v0, v0, LRunLoop/CRun;->rh3CollisionCount:S

    iput-short v0, p0, LMovements/CMove;->rmCollisionCount:S

    .line 142
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x0

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    if-nez p1, :cond_0

    .line 150
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    return v1

    .line 158
    :cond_0
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leFlags:I

    const v3, 0x8000

    and-int/2addr v0, v3

    if-eqz v0, :cond_1

    int-to-double v3, p1

    .line 160
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v5, p1, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    const-wide/high16 v5, 0x4040000000000000L    # 32.0

    mul-double v3, v3, v5

    double-to-int p1, v3

    goto :goto_0

    :cond_1
    shl-int/lit8 p1, p1, 0x5

    :goto_0
    const/16 v0, 0x800

    const v3, 0xffff

    const/16 v4, 0x10

    if-le p1, v0, :cond_3

    .line 168
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    int-to-long v5, v0

    shl-long/2addr v5, v4

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoCalculX:I

    and-int/2addr v0, v3

    int-to-long v7, v0

    or-long/2addr v5, v7

    .line 169
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    int-to-long v7, v0

    shl-long/2addr v7, v4

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoCalculY:I

    and-int/2addr v0, v3

    int-to-long v9, v0

    or-long/2addr v7, v9

    .line 170
    sget-object v0, LMovements/CMove;->Cosinus32:[I

    aget v0, v0, p2

    int-to-long v9, v0

    const-wide/16 v11, 0x800

    mul-long v9, v9, v11

    add-long/2addr v5, v9

    .line 171
    sget-object v0, LMovements/CMove;->Sinus32:[I

    aget v0, v0, p2

    int-to-long v9, v0

    mul-long v9, v9, v11

    add-long/2addr v7, v9

    .line 172
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    long-to-int v9, v5

    and-int/2addr v9, v3

    iput v9, v0, LObjects/CObject;->hoCalculX:I

    .line 173
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    shr-long/2addr v5, v4

    long-to-int v6, v5

    iput v6, v0, LObjects/CObject;->hoX:I

    .line 174
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    long-to-int v5, v7

    and-int/2addr v5, v3

    iput v5, v0, LObjects/CObject;->hoCalculY:I

    .line 175
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    shr-long v5, v7, v4

    long-to-int v6, v5

    iput v6, v0, LObjects/CObject;->hoY:I

    .line 177
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v5}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    .line 178
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean v0, v0, LMovements/CRMvt;->rmMoveFlag:Z

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit16 p1, p1, -0x800

    goto :goto_0

    .line 184
    :cond_3
    :goto_1
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean v0, v0, LMovements/CRMvt;->rmMoveFlag:Z

    if-nez v0, :cond_4

    .line 186
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    int-to-long v5, v0

    shl-long/2addr v5, v4

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoCalculX:I

    and-int/2addr v0, v3

    int-to-long v7, v0

    or-long/2addr v5, v7

    .line 187
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    int-to-long v7, v0

    shl-long/2addr v7, v4

    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoCalculY:I

    and-int/2addr v0, v3

    int-to-long v9, v0

    or-long/2addr v7, v9

    .line 188
    sget-object v0, LMovements/CMove;->Cosinus32:[I

    aget v0, v0, p2

    int-to-long v9, v0

    int-to-long v11, p1

    mul-long v9, v9, v11

    add-long/2addr v5, v9

    .line 189
    sget-object p1, LMovements/CMove;->Sinus32:[I

    aget p1, p1, p2

    int-to-long p1, p1

    mul-long p1, p1, v11

    add-long/2addr v7, p1

    .line 190
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    long-to-int p2, v5

    and-int/2addr p2, v3

    iput p2, p1, LObjects/CObject;->hoCalculX:I

    .line 191
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    shr-long/2addr v5, v4

    long-to-int p2, v5

    iput p2, p1, LObjects/CObject;->hoX:I

    .line 192
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    long-to-int p2, v7

    and-int/2addr p2, v3

    iput p2, p1, LObjects/CObject;->hoCalculY:I

    .line 193
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    shr-long v3, v7, v4

    long-to-int p2, v3

    iput p2, p1, LObjects/CObject;->hoY:I

    .line 195
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    .line 197
    :cond_4
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v2, p1, LObjects/CRCom;->rcChanged:Z

    .line 198
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    if-nez p1, :cond_5

    .line 200
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iput v1, p1, LRunLoop/CRun;->rhVBLObjet:I

    .line 202
    :cond_5
    iget-object p1, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1
.end method

.method public abstract reverse()V
.end method

.method public set8Dirs(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dirs"
        }
    .end annotation

    .line 744
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 746
    move-object v0, p0

    check-cast v0, LMovements/CMoveGeneric;

    .line 747
    invoke-virtual {v0, p1}, LMovements/CMoveGeneric;->set8Dirs(I)V

    .line 749
    :cond_0
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_1

    .line 751
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 752
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->set8Dirs(I)V

    :cond_1
    return-void
.end method

.method public setAcc(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "acc"
        }
    .end annotation

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 702
    :cond_0
    iput p1, p0, LMovements/CMove;->rmAcc:I

    .line 703
    invoke-virtual {p0, p1}, LMovements/CMove;->getAccelerator(I)I

    move-result v0

    iput v0, p0, LMovements/CMove;->rmAccValue:I

    .line 704
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_1

    .line 706
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 707
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setAcc(I)V

    :cond_1
    return-void
.end method

.method public setDec(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dec"
        }
    .end annotation

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 715
    :cond_0
    iput p1, p0, LMovements/CMove;->rmDec:I

    .line 716
    invoke-virtual {p0, p1}, LMovements/CMove;->getAccelerator(I)I

    move-result v0

    iput v0, p0, LMovements/CMove;->rmDecValue:I

    .line 717
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_1

    .line 719
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 720
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setDec(I)V

    :cond_1
    return-void
.end method

.method public abstract setDir(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation
.end method

.method public setGravity(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 758
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_2

    const/16 v0, 0xfa

    if-le p1, v0, :cond_0

    const/16 p1, 0xfa

    :cond_0
    if-gez p1, :cond_1

    const/4 p1, 0x0

    .line 764
    :cond_1
    move-object v0, p0

    check-cast v0, LMovements/CMovePlatform;

    .line 765
    invoke-virtual {v0, p1}, LMovements/CMovePlatform;->setGravity(I)V

    .line 767
    :cond_2
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_3

    .line 769
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 770
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setGravity(I)V

    :cond_3
    return-void
.end method

.method public abstract setMaxSpeed(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation
.end method

.method public setRotSpeed(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    .line 726
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    const/16 v0, 0xfa

    if-le p1, v0, :cond_0

    const/16 p1, 0xfa

    :cond_0
    if-gez p1, :cond_1

    const/4 p1, 0x0

    .line 732
    :cond_1
    move-object v0, p0

    check-cast v0, LMovements/CMoveRace;

    .line 733
    invoke-virtual {v0, p1}, LMovements/CMoveRace;->setRotSpeed(I)V

    .line 735
    :cond_2
    iget-object v0, p0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_3

    .line 737
    move-object v0, p0

    check-cast v0, LMovements/CMoveExtension;

    .line 738
    iget-object v0, v0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setRotSpeed(I)V

    :cond_3
    return-void
.end method

.method public abstract setSpeed(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation
.end method

.method public abstract setXPosition(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation
.end method

.method public abstract setYPosition(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "u"
        }
    .end annotation
.end method

.method public abstract start()V
.end method

.method public abstract stop()V
.end method

.method public tst_Position(IIZ)Z
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "flag"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, -0x1

    if-eqz p3, :cond_0

    .line 477
    iget-object v2, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-short v2, v2, LObjects/CObject;->hoOi:S

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    .line 479
    :goto_0
    iget-object v3, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    .line 483
    iget-short v4, v3, LRunLoop/CObjInfo;->oilLimitFlags:S

    and-int/lit8 v4, v4, 0xf

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    .line 485
    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoImgXSpot:I

    sub-int v4, p1, v4

    .line 486
    iget-object v6, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoImgYSpot:I

    sub-int v6, p2, v6

    .line 487
    iget-object v7, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v7, v7, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v8, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v8, v8, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v8, v4

    iget-object v9, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v9, v9, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v9, v6

    invoke-virtual {v7, v4, v6, v8, v9}, LRunLoop/CRun;->quadran_Out(IIII)I

    move-result v4

    .line 488
    iget-short v6, v3, LRunLoop/CObjInfo;->oilLimitFlags:S

    and-int/2addr v4, v6

    if-eqz v4, :cond_1

    return v5

    .line 496
    :cond_1
    iget-short v4, v3, LRunLoop/CObjInfo;->oilLimitFlags:S

    and-int/lit8 v4, v4, 0x10

    if-eqz v4, :cond_2

    .line 498
    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v6, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v7, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v7, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v8, v4, LObjects/CRCom;->rcImage:S

    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v9, v4, LObjects/CRCom;->rcAngle:F

    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v10, v4, LObjects/CRCom;->rcScaleX:F

    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v11, v4, LObjects/CRCom;->rcScaleY:F

    const/4 v14, 0x0

    const/4 v15, 0x1

    move/from16 v12, p1

    move/from16 v13, p2

    invoke-virtual/range {v6 .. v15}, LRunLoop/CRun;->colMask_TestObject_IXY(LObjects/CObject;SFFFIIII)I

    move-result v4

    if-eqz v4, :cond_2

    return v5

    .line 506
    :cond_2
    iget v4, v3, LRunLoop/CObjInfo;->oilLimitList:I

    const/4 v15, 0x1

    if-ne v4, v1, :cond_3

    return v15

    :cond_3
    const/4 v1, 0x0

    .line 513
    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    if-eqz v4, :cond_4

    .line 514
    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-object v1, v1, LRunLoop/CObjInfo;->oilColList:[S

    :cond_4
    move-object v14, v1

    .line 515
    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v6, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v7, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v7, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v8, v1, LObjects/CRCom;->rcImage:S

    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v9, v1, LObjects/CRCom;->rcAngle:F

    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v10, v1, LObjects/CRCom;->rcScaleX:F

    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v11, v1, LObjects/CRCom;->rcScaleY:F

    move/from16 v12, p1

    move/from16 v13, p2

    invoke-virtual/range {v6 .. v14}, LRunLoop/CRun;->objectAllCol_IXY(LObjects/CObject;SFFFII[S)Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_5

    return v15

    .line 522
    :cond_5
    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v4, v4, LEvents/CEventProgram;->limitBuffer:[S

    .line 523
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_8

    .line 526
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LObjects/CObject;

    .line 527
    iget-short v8, v8, LObjects/CObject;->hoOi:S

    if-eq v8, v2, :cond_7

    .line 531
    iget v9, v3, LRunLoop/CObjInfo;->oilLimitList:I

    :goto_2
    aget-short v10, v4, v9

    if-ltz v10, :cond_7

    .line 533
    aget-short v10, v4, v9

    if-ne v10, v8, :cond_6

    return v5

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_8
    return v15
.end method

.method public tst_SpritePosition(IISSZ)Z
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "htFoot",
            "planCol",
            "flag"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, -0x1

    if-eqz p5, :cond_0

    .line 398
    iget-object v2, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-short v2, v2, LObjects/CObject;->hoOi:S

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    .line 400
    :goto_0
    iget-object v3, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    .line 404
    iget-short v4, v3, LRunLoop/CObjInfo;->oilLimitFlags:S

    and-int/lit8 v4, v4, 0xf

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    .line 406
    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoImgXSpot:I

    sub-int v4, p1, v4

    .line 407
    iget-object v6, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoImgYSpot:I

    sub-int v6, p2, v6

    .line 408
    iget-object v7, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v7, v7, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v8, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v8, v8, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v8, v4

    iget-object v9, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget v9, v9, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v9, v6

    invoke-virtual {v7, v4, v6, v8, v9}, LRunLoop/CRun;->quadran_Out(IIII)I

    move-result v4

    iget-short v6, v3, LRunLoop/CObjInfo;->oilLimitFlags:S

    and-int/2addr v4, v6

    if-eqz v4, :cond_1

    return v5

    .line 416
    :cond_1
    iget-short v4, v3, LRunLoop/CObjInfo;->oilLimitFlags:S

    and-int/lit8 v4, v4, 0x10

    if-eqz v4, :cond_2

    .line 418
    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v6, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v7, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v7, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v8, v4, LObjects/CRCom;->rcImage:S

    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v9, v4, LObjects/CRCom;->rcAngle:F

    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v10, v4, LObjects/CRCom;->rcScaleX:F

    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v11, v4, LObjects/CRCom;->rcScaleY:F

    move/from16 v12, p1

    move/from16 v13, p2

    move/from16 v14, p3

    move/from16 v15, p4

    invoke-virtual/range {v6 .. v15}, LRunLoop/CRun;->colMask_TestObject_IXY(LObjects/CObject;SFFFIIII)I

    move-result v4

    if-eqz v4, :cond_2

    return v5

    .line 426
    :cond_2
    iget v4, v3, LRunLoop/CObjInfo;->oilLimitList:I

    const/4 v15, 0x1

    if-ne v4, v1, :cond_3

    return v15

    :cond_3
    const/4 v1, 0x0

    .line 433
    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    if-eqz v4, :cond_4

    .line 434
    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-object v1, v1, LRunLoop/CObjInfo;->oilColList:[S

    :cond_4
    move-object v14, v1

    .line 435
    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v6, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v7, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v7, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v8, v1, LObjects/CRCom;->rcImage:S

    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v9, v1, LObjects/CRCom;->rcAngle:F

    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v10, v1, LObjects/CRCom;->rcScaleX:F

    iget-object v1, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v11, v1, LObjects/CRCom;->rcScaleY:F

    move/from16 v12, p1

    move/from16 v13, p2

    invoke-virtual/range {v6 .. v14}, LRunLoop/CRun;->objectAllCol_IXY(LObjects/CObject;SFFFII[S)Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_5

    return v15

    .line 442
    :cond_5
    iget-object v4, v0, LMovements/CMove;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v4, v4, LEvents/CEventProgram;->limitBuffer:[S

    .line 443
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_8

    .line 446
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LObjects/CObject;

    .line 447
    iget-short v8, v8, LObjects/CObject;->hoOi:S

    if-eq v8, v2, :cond_7

    .line 451
    iget v9, v3, LRunLoop/CObjInfo;->oilLimitList:I

    :goto_2
    aget-short v10, v4, v9

    if-ltz v10, :cond_7

    .line 453
    aget-short v10, v4, v9

    if-ne v10, v8, :cond_6

    return v5

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_8
    return v15
.end method
