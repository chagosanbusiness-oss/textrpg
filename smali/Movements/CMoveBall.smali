.class public LMovements/CMoveBall;
.super LMovements/CMove;
.source "CMoveBall.java"


# static fields
.field static final MaskBounce:[I

.field static final PlusAngles:[I

.field static final PlusAnglesTry:[I

.field static final rebond_List:[[I


# instance fields
.field public MB_Angles:I

.field public MB_Blocked:Z

.field public MB_Bounce:I

.field public MB_LastBounce:I

.field public MB_MaskBounce:I

.field public MB_SecuCpt:I

.field public MB_Securite:I

.field public MB_Speed:I

.field public MB_StartDir:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/16 v0, 0x10

    new-array v0, v0, [[I

    const/16 v1, 0x20

    new-array v2, v1, [I

    .line 41
    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_4

    const/4 v4, 0x4

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_5

    const/4 v4, 0x5

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_6

    const/4 v4, 0x6

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_7

    const/4 v5, 0x7

    aput-object v2, v0, v5

    new-array v2, v1, [I

    fill-array-data v2, :array_8

    const/16 v5, 0x8

    aput-object v2, v0, v5

    new-array v2, v1, [I

    fill-array-data v2, :array_9

    const/16 v5, 0x9

    aput-object v2, v0, v5

    new-array v2, v1, [I

    fill-array-data v2, :array_a

    const/16 v5, 0xa

    aput-object v2, v0, v5

    new-array v2, v1, [I

    fill-array-data v2, :array_b

    const/16 v5, 0xb

    aput-object v2, v0, v5

    new-array v2, v1, [I

    fill-array-data v2, :array_c

    const/16 v5, 0xc

    aput-object v2, v0, v5

    new-array v2, v1, [I

    fill-array-data v2, :array_d

    const/16 v5, 0xd

    aput-object v2, v0, v5

    new-array v2, v1, [I

    fill-array-data v2, :array_e

    const/16 v5, 0xe

    aput-object v2, v0, v5

    new-array v1, v1, [I

    fill-array-data v1, :array_f

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sput-object v0, LMovements/CMoveBall;->rebond_List:[[I

    new-array v0, v3, [I

    .line 60
    fill-array-data v0, :array_10

    sput-object v0, LMovements/CMoveBall;->MaskBounce:[I

    new-array v0, v4, [I

    .line 61
    fill-array-data v0, :array_11

    sput-object v0, LMovements/CMoveBall;->PlusAngles:[I

    new-array v0, v4, [I

    .line 62
    fill-array-data v0, :array_12

    sput-object v0, LMovements/CMoveBall;->PlusAnglesTry:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
    .end array-data

    :array_1
    .array-data 4
        0x1e
        0x1f
        0x0
        0x1
        0x4
        0x3
        0x2
        0x1
        0x0
        0x1f
        0x1e
        0x1d
        0x1c
        0x1b
        0x1a
        0x19
        0x18
        0x17
        0x16
        0x15
        0x14
        0x18
        0x19
        0x1a
        0x1b
        0x1b
        0x1c
        0x1c
        0x1c
        0x1c
        0x1d
        0x1d
    .end array-data

    :array_2
    .array-data 4
        0x18
        0x17
        0x16
        0x15
        0x14
        0x13
        0x12
        0x11
        0x10
        0xf
        0xe
        0xd
        0xc
        0x10
        0x11
        0x12
        0x13
        0x13
        0x14
        0x14
        0x14
        0x14
        0x15
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1c
        0x1b
        0x1a
        0x19
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x1f
        0x1e
        0x1d
        0x1c
        0x1b
        0x1a
        0x19
        0x18
        0x17
        0x16
        0x15
        0x14
        0x13
        0x12
        0x11
        0x10
        0x14
        0x15
        0x16
        0x16
        0x17
        0x18
        0x18
        0x18
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
    .end array-data

    :array_4
    .array-data 4
        0x8
        0x7
        0x6
        0x5
        0x4
        0x8
        0x9
        0xa
        0xb
        0xb
        0xc
        0xc
        0xc
        0xc
        0xd
        0xd
        0xe
        0xf
        0x10
        0x11
        0x14
        0x13
        0x12
        0x11
        0x10
        0xf
        0xe
        0xd
        0xc
        0xb
        0xa
        0x9
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
    .end array-data

    :array_6
    .array-data 4
        0x10
        0xf
        0xe
        0xd
        0xc
        0xb
        0xa
        0x9
        0x8
        0xc
        0xd
        0xe
        0xf
        0xf
        0x10
        0x10
        0x10
        0x10
        0x11
        0x11
        0x12
        0x13
        0x14
        0x15
        0x18
        0x17
        0x16
        0x15
        0x14
        0x13
        0x12
        0x11
    .end array-data

    :array_7
    .array-data 4
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x17
        0x16
        0x15
        0x14
        0x13
        0x12
        0x11
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x17
        0x16
        0x15
        0x14
        0x13
        0x12
        0x11
    .end array-data

    :array_8
    .array-data 4
        0x3
        0x3
        0x4
        0x4
        0x4
        0x4
        0x5
        0x5
        0x6
        0x7
        0x8
        0x9
        0xc
        0xb
        0xa
        0x9
        0x8
        0x7
        0x6
        0x5
        0x4
        0x3
        0x2
        0x1
        0x0
        0x1f
        0x1e
        0x1d
        0x1c
        0x0
        0x1
        0x2
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x0
        0x1
        0x1
        0x2
        0x3
        0x4
        0x5
        0x8
        0x7
        0x6
        0x5
        0x4
        0x3
        0x2
        0x1
        0x0
        0x1f
        0x1e
        0x1d
        0x1c
        0x1b
        0x1a
        0x19
        0x18
        0x1c
        0x1d
        0x1e
        0x1f
        0x1f
        0x0
        0x0
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x1f
        0x1e
        0x1d
        0x1c
        0x1b
        0x1a
        0x19
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x0
        0x1f
        0x1e
        0x1d
        0x1c
        0x1b
        0x19
        0x19
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x4
        0x5
        0x6
        0x7
        0x7
        0x8
        0x8
        0x8
        0x8
        0x9
        0x9
        0xa
        0xb
        0xc
        0xd
        0x10
        0xf
        0xe
        0xd
        0xc
        0xb
        0xa
        0x9
        0x8
        0x7
        0x6
        0x5
        0x4
        0x3
        0x2
        0x1
    .end array-data

    :array_d
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x7
        0x6
        0x5
        0x4
        0x3
        0x2
        0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x7
        0x6
        0x5
        0x4
        0x3
        0x2
        0x1
    .end array-data

    :array_e
    .array-data 4
        0x10
        0xf
        0xe
        0xd
        0xc
        0xb
        0xa
        0x9
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0xf
        0xe
        0xd
        0xc
        0xb
        0xa
        0x9
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
    .end array-data

    :array_f
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
    .end array-data

    :array_10
    .array-data 4
        -0x4
        -0x2
        -0x1
    .end array-data

    :array_11
    .array-data 4
        -0x4
        0x4
        -0x2
        0x2
        -0x1
        0x1
    .end array-data

    :array_12
    .array-data 4
        -0x4
        0x4
        -0x4
        0x4
        -0x4
        0x4
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 65
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, LMovements/CMoveBall;->MB_Blocked:Z

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 8

    .line 165
    iget v0, p0, LMovements/CMoveBall;->rmStopSpeed:I

    if-eqz v0, :cond_0

    return-void

    .line 170
    :cond_0
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhLoopCount:I

    iget v1, p0, LMovements/CMoveBall;->MB_LastBounce:I

    if-ne v0, v1, :cond_1

    return-void

    .line 172
    :cond_1
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhLoopCount:I

    iput v0, p0, LMovements/CMoveBall;->MB_LastBounce:I

    .line 176
    iget-short v0, p0, LMovements/CMoveBall;->rmCollisionCount:S

    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, v1, LRunLoop/CRun;->rh3CollisionCount:S

    if-ne v0, v1, :cond_2

    .line 178
    iget-boolean v0, p0, LMovements/CMoveBall;->MB_Blocked:Z

    invoke-virtual {p0, v0}, LMovements/CMoveBall;->mb_Approach(Z)V

    .line 183
    :cond_2
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    .line 184
    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoY:I

    add-int/lit8 v0, v0, -0x8

    add-int/lit8 v1, v1, -0x8

    .line 188
    iget-boolean v2, p0, LMovements/CMoveBall;->MB_Blocked:Z

    invoke-virtual {p0, v0, v1, v2}, LMovements/CMoveBall;->tst_Position(IIZ)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    const/16 v4, 0x10

    add-int/2addr v0, v4

    .line 191
    iget-boolean v5, p0, LMovements/CMoveBall;->MB_Blocked:Z

    invoke-virtual {p0, v0, v1, v5}, LMovements/CMoveBall;->tst_Position(IIZ)Z

    move-result v5

    if-nez v5, :cond_3

    or-int/lit8 v2, v2, 0x2

    :cond_3
    add-int/2addr v1, v4

    .line 194
    iget-boolean v5, p0, LMovements/CMoveBall;->MB_Blocked:Z

    invoke-virtual {p0, v0, v1, v5}, LMovements/CMoveBall;->tst_Position(IIZ)Z

    move-result v5

    if-nez v5, :cond_4

    or-int/lit8 v2, v2, 0x4

    :cond_4
    add-int/lit8 v0, v0, -0x10

    .line 197
    iget-boolean v5, p0, LMovements/CMoveBall;->MB_Blocked:Z

    invoke-virtual {p0, v0, v1, v5}, LMovements/CMoveBall;->tst_Position(IIZ)Z

    move-result v0

    if-nez v0, :cond_5

    or-int/lit8 v2, v2, 0x8

    .line 202
    :cond_5
    sget-object v0, LMovements/CMoveBall;->rebond_List:[[I

    aget-object v0, v0, v2

    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcDir:I

    aget v0, v0, v1

    .line 204
    iget v1, p0, LMovements/CMoveBall;->MB_MaskBounce:I

    and-int/2addr v0, v1

    .line 205
    invoke-virtual {p0, v0}, LMovements/CMoveBall;->mvb_Test(I)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v5, 0x2

    if-nez v1, :cond_9

    .line 209
    sget-object v1, LMovements/CMoveBall;->PlusAnglesTry:[I

    iget v6, p0, LMovements/CMoveBall;->MB_Angles:I

    mul-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v3

    aget v1, v1, v6

    move v6, v1

    :cond_6
    sub-int/2addr v0, v6

    and-int/lit8 v0, v0, 0x1f

    .line 216
    invoke-virtual {p0, v0}, LMovements/CMoveBall;->mvb_Test(I)Z

    move-result v7

    if-eqz v7, :cond_7

    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    :cond_7
    mul-int/lit8 v7, v6, 0x2

    add-int/2addr v0, v7

    and-int/lit8 v0, v0, 0x1f

    .line 223
    invoke-virtual {p0, v0}, LMovements/CMoveBall;->mvb_Test(I)Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_0

    :cond_8
    sub-int/2addr v0, v6

    and-int/lit8 v0, v0, 0x1f

    add-int/2addr v6, v1

    if-le v6, v4, :cond_6

    const/4 v1, 0x0

    :goto_1
    if-nez v1, :cond_9

    .line 237
    iput-boolean v3, p0, LMovements/CMoveBall;->MB_Blocked:Z

    .line 238
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, LRunLoop/CRun;->random(S)I

    move-result v1

    iget v2, p0, LMovements/CMoveBall;->MB_MaskBounce:I

    and-int/2addr v1, v2

    iput v1, v0, LObjects/CRCom;->rcDir:I

    .line 239
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v0, LMovements/CRMvt;->rmBouncing:Z

    .line 240
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v0, LMovements/CRMvt;->rmMoveFlag:Z

    return-void

    .line 249
    :cond_9
    iput-boolean v2, p0, LMovements/CMoveBall;->MB_Blocked:Z

    .line 250
    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcDir:I

    .line 251
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, LRunLoop/CRun;->random(S)I

    move-result v0

    .line 252
    iget v1, p0, LMovements/CMoveBall;->MB_Bounce:I

    if-ge v0, v1, :cond_a

    shr-int/2addr v0, v5

    const/16 v1, 0x19

    if-ge v0, v1, :cond_a

    add-int/lit8 v0, v0, -0xc

    and-int/lit8 v0, v0, 0x1f

    .line 259
    iget v1, p0, LMovements/CMoveBall;->MB_MaskBounce:I

    and-int/2addr v0, v1

    .line 260
    invoke-virtual {p0, v0}, LMovements/CMoveBall;->mvb_Test(I)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 262
    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcDir:I

    .line 263
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v0, LMovements/CRMvt;->rmBouncing:Z

    .line 264
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v0, LMovements/CRMvt;->rmMoveFlag:Z

    return-void

    .line 273
    :cond_a
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcDir:I

    and-int/lit8 v0, v0, 0x7

    .line 274
    iget v1, p0, LMovements/CMoveBall;->MB_SecuCpt:I

    const/16 v2, 0xc

    if-eq v1, v2, :cond_c

    if-nez v0, :cond_b

    sub-int/2addr v1, v3

    .line 278
    iput v1, p0, LMovements/CMoveBall;->MB_SecuCpt:I

    if-gez v1, :cond_c

    .line 282
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcDir:I

    sget-object v1, LMovements/CMoveBall;->PlusAngles:[I

    iget-object v2, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v2, v5}, LRunLoop/CRun;->random(S)I

    move-result v2

    iget v4, p0, LMovements/CMoveBall;->MB_Angles:I

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v2, v4

    aget v1, v1, v2

    add-int/2addr v0, v1

    and-int/lit8 v0, v0, 0x1f

    .line 285
    invoke-virtual {p0, v0}, LMovements/CMoveBall;->mvb_Test(I)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 287
    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcDir:I

    .line 288
    iget v0, p0, LMovements/CMoveBall;->MB_Securite:I

    iput v0, p0, LMovements/CMoveBall;->MB_SecuCpt:I

    goto :goto_2

    .line 294
    :cond_b
    iget v0, p0, LMovements/CMoveBall;->MB_Securite:I

    iput v0, p0, LMovements/CMoveBall;->MB_SecuCpt:I

    .line 299
    :cond_c
    :goto_2
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v0, LMovements/CRMvt;->rmBouncing:Z

    .line 300
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v0, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public init(LObjects/CObject;LMovements/CMoveDef;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ho",
            "mvPtr"
        }
    .end annotation

    .line 70
    iput-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    .line 71
    move-object p1, p2

    check-cast p1, LMovements/CMoveDefBall;

    .line 73
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CObject;->hoCalculX:I

    .line 74
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iput v1, v0, LObjects/CObject;->hoCalculY:I

    .line 75
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, p1, LMovements/CMoveDefBall;->mbSpeed:S

    iput v2, v0, LObjects/CRCom;->rcSpeed:I

    .line 76
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, p1, LMovements/CMoveDefBall;->mbSpeed:S

    iput v2, v0, LObjects/CRCom;->rcMaxSpeed:I

    .line 77
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, p1, LMovements/CMoveDefBall;->mbSpeed:S

    iput v2, v0, LObjects/CRCom;->rcMinSpeed:I

    .line 78
    iget-short v0, p1, LMovements/CMoveDefBall;->mbSpeed:S

    shl-int/lit8 v0, v0, 0x8

    iput v0, p0, LMovements/CMoveBall;->MB_Speed:I

    .line 79
    iget-short v0, p1, LMovements/CMoveDefBall;->mbDecelerate:S

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {p0, v0}, LMovements/CMoveBall;->getAccelerator(I)I

    move-result v0

    .line 83
    iget-object v2, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v2, LObjects/CRCom;->rcMinSpeed:I

    .line 85
    :cond_0
    iput v0, p0, LMovements/CMoveBall;->rmDecValue:I

    .line 86
    iget-short v0, p1, LMovements/CMoveDefBall;->mbBounce:S

    iput v0, p0, LMovements/CMoveBall;->MB_Bounce:I

    .line 87
    iget-short v0, p1, LMovements/CMoveDefBall;->mbAngles:S

    iput v0, p0, LMovements/CMoveBall;->MB_Angles:I

    .line 88
    sget-object v2, LMovements/CMoveBall;->MaskBounce:[I

    aget v0, v2, v0

    iput v0, p0, LMovements/CMoveBall;->MB_MaskBounce:I

    .line 89
    iput-boolean v1, p0, LMovements/CMoveBall;->MB_Blocked:Z

    const/4 v0, -0x1

    .line 90
    iput v0, p0, LMovements/CMoveBall;->MB_LastBounce:I

    .line 92
    iget-short p1, p1, LMovements/CMoveDefBall;->mbSecurity:S

    rsub-int/lit8 p1, p1, 0x64

    div-int/lit8 p1, p1, 0x8

    iput p1, p0, LMovements/CMoveBall;->MB_Securite:I

    .line 93
    iput p1, p0, LMovements/CMoveBall;->MB_SecuCpt:I

    .line 94
    invoke-virtual {p0, p2}, LMovements/CMoveBall;->moveAtStart(LMovements/CMoveDef;)V

    .line 95
    iget-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 p2, 0x1

    iput-boolean p2, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method

.method public kill()V
    .locals 0

    return-void
.end method

.method public move()V
    .locals 6

    .line 106
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x0

    iput-boolean v1, v0, LMovements/CRMvt;->rmBouncing:Z

    .line 107
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    const/4 v2, 0x1

    iput v2, v0, LRunLoop/CRun;->rhVBLObjet:I

    .line 111
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v2, v0, LObjects/CRCom;->rcAnim:I

    .line 112
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_0

    .line 113
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0}, LAnimations/CRAni;->animate()Z

    .line 117
    :cond_0
    iget v0, p0, LMovements/CMoveBall;->rmDecValue:I

    if-eqz v0, :cond_3

    .line 119
    iget v0, p0, LMovements/CMoveBall;->MB_Speed:I

    if-lez v0, :cond_3

    .line 122
    iget v2, p0, LMovements/CMoveBall;->rmDecValue:I

    .line 123
    iget-object v3, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v3, v3, LApplication/CRunFrame;->leFlags:I

    const v4, 0x8000

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    int-to-double v2, v2

    .line 124
    iget-object v4, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v4, v4, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    double-to-int v2, v2

    :cond_1
    sub-int/2addr v0, v2

    if-gez v0, :cond_2

    goto :goto_0

    :cond_2
    move v1, v0

    .line 128
    :goto_0
    iput v1, p0, LMovements/CMoveBall;->MB_Speed:I

    shr-int/lit8 v0, v1, 0x8

    .line 130
    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcSpeed:I

    .line 136
    :cond_3
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcDir:I

    invoke-virtual {p0, v0, v1}, LMovements/CMoveBall;->newMake_Move(II)Z

    return-void
.end method

.method mvb_Test(I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    .line 308
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    int-to-long v0, v0

    const/16 v2, 0x10

    shl-long/2addr v0, v2

    iget-object v3, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoCalculX:I

    const v4, 0xffff

    and-int/2addr v3, v4

    int-to-long v5, v3

    or-long/2addr v0, v5

    .line 309
    iget-object v3, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoY:I

    int-to-long v5, v3

    shl-long/2addr v5, v2

    iget-object v3, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoCalculY:I

    and-int/2addr v3, v4

    int-to-long v3, v3

    or-long/2addr v3, v5

    .line 310
    sget-object v5, LMovements/CMoveBall;->Cosinus32:[I

    aget v5, v5, p1

    mul-int/lit16 v5, v5, 0x800

    int-to-long v5, v5

    add-long/2addr v5, v0

    .line 311
    sget-object v0, LMovements/CMoveBall;->Sinus32:[I

    aget p1, v0, p1

    mul-int/lit16 p1, p1, 0x800

    int-to-long v0, p1

    add-long/2addr v0, v3

    ushr-long v3, v5, v2

    ushr-long/2addr v0, v2

    long-to-int p1, v3

    long-to-int v1, v0

    const/4 v0, 0x0

    .line 314
    invoke-virtual {p0, p1, v1, v0}, LMovements/CMoveBall;->tst_Position(IIZ)Z

    move-result p1

    return p1
.end method

.method public reverse()V
    .locals 2

    .line 336
    iget v0, p0, LMovements/CMoveBall;->rmStopSpeed:I

    if-nez v0, :cond_0

    .line 338
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    .line 339
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v0, LObjects/CRCom;->rcDir:I

    add-int/lit8 v1, v1, 0x10

    iput v1, v0, LObjects/CRCom;->rcDir:I

    .line 340
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v0, LObjects/CRCom;->rcDir:I

    and-int/lit8 v1, v1, 0x1f

    iput v1, v0, LObjects/CRCom;->rcDir:I

    :cond_0
    return-void
.end method

.method public setDir(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    return-void
.end method

.method public setMaxSpeed(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    .line 331
    invoke-virtual {p0, p1}, LMovements/CMoveBall;->setSpeed(I)V

    return-void
.end method

.method public setSpeed(I)V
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
    const/16 v1, 0xfa

    if-le p1, v1, :cond_1

    const/16 p1, 0xfa

    .line 323
    :cond_1
    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v1, LObjects/CRCom;->rcSpeed:I

    shl-int/lit8 p1, p1, 0x8

    .line 324
    iput p1, p0, LMovements/CMoveBall;->MB_Speed:I

    .line 325
    iput v0, p0, LMovements/CMoveBall;->rmStopSpeed:I

    .line 326
    iget-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public setXPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 346
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    if-eq v0, p1, :cond_0

    .line 348
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoX:I

    .line 349
    iget-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 350
    iget-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 351
    iget-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_0
    return-void
.end method

.method public setYPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    .line 357
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    if-eq v0, p1, :cond_0

    .line 359
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoY:I

    .line 360
    iget-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 361
    iget-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 362
    iget-object p1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    .line 152
    iget v0, p0, LMovements/CMoveBall;->rmStopSpeed:I

    if-eqz v0, :cond_0

    and-int/lit16 v0, v0, 0x7fff

    .line 156
    iget-object v1, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcSpeed:I

    shl-int/lit8 v0, v0, 0x8

    .line 157
    iput v0, p0, LMovements/CMoveBall;->MB_Speed:I

    const/4 v0, 0x0

    .line 158
    iput v0, p0, LMovements/CMoveBall;->rmStopSpeed:I

    .line 159
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 2

    .line 141
    iget v0, p0, LMovements/CMoveBall;->rmStopSpeed:I

    if-nez v0, :cond_0

    .line 143
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    const v1, 0x8000

    or-int/2addr v0, v1

    iput v0, p0, LMovements/CMoveBall;->rmStopSpeed:I

    .line 144
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 145
    iput v1, p0, LMovements/CMoveBall;->MB_Speed:I

    .line 146
    iget-object v0, p0, LMovements/CMoveBall;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    :cond_0
    return-void
.end method
