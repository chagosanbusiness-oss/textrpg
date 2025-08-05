.class public abstract LMovements/CRunMvtExtension;
.super Ljava/lang/Object;
.source "CRunMvtExtension.java"


# instance fields
.field public ho:LObjects/CObject;

.field public rh:LRunLoop/CRun;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public AngleToDir(D)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    const-wide v0, 0x4076800000000000L    # 360.0

    rem-double/2addr p1, v0

    const-wide v0, 0x4026800000000000L    # 11.25

    div-double/2addr p1, v0

    .line 157
    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    long-to-int p2, p1

    if-gez p2, :cond_0

    const/16 p1, 0x20

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-int/2addr p2, p1

    return p2
.end method

.method public abstract actionEntry(I)D
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "action"
        }
    .end annotation
.end method

.method public animations(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anm"
        }
    .end annotation

    .line 86
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CObject;->hoMark1:I

    .line 87
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcAnim:I

    .line 88
    iget-object p1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz p1, :cond_0

    .line 89
    iget-object p1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {p1}, LAnimations/CRAni;->animate()Z

    :cond_0
    return-void
.end method

.method public approachObject(IIIIIILServices/CPoint;)Z
    .locals 10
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
            "originX",
            "originY",
            "htFoot",
            "planCol",
            "ptDest"
        }
    .end annotation

    move-object v0, p0

    move-object/from16 v9, p7

    .line 99
    iget-object v1, v0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    sub-int v2, p1, v1

    .line 100
    iget-object v1, v0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowY:I

    sub-int v3, p2, v1

    .line 101
    iget-object v1, v0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    sub-int v4, p3, v1

    .line 102
    iget-object v1, v0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowY:I

    sub-int v5, p4, v1

    .line 103
    iget-object v1, v0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v1, v1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    move v6, p5

    int-to-short v6, v6

    move/from16 v7, p6

    int-to-short v7, v7

    move-object/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, LMovements/CMove;->mpApproachSprite(IIIISSLServices/CPoint;)Z

    move-result v1

    .line 104
    iget v2, v9, LServices/CPoint;->x:I

    iget-object v3, v0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v2, v3

    iput v2, v9, LServices/CPoint;->x:I

    .line 105
    iget v2, v9, LServices/CPoint;->y:I

    iget-object v3, v0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v2, v3

    iput v2, v9, LServices/CPoint;->y:I

    return v1
.end method

.method public abstract bounce(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bCurrent"
        }
    .end annotation
.end method

.method public colMaskTestPoint(IIII)Z
    .locals 2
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
            "layer",
            "plan"
        }
    .end annotation

    .line 134
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr p1, v1

    iget-object v1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr p2, v1

    invoke-virtual {v0, p1, p2, p3, p4}, LApplication/CRunFrame;->bkdCol_TestPoint(IIII)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public colMaskTestRect(IIIIII)Z
    .locals 8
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
            "x",
            "y",
            "sx",
            "sy",
            "layer",
            "plan"
        }
    .end annotation

    .line 126
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowX:I

    sub-int v2, p1, v0

    iget-object p1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget p1, p1, LRunLoop/CRun;->rhWindowY:I

    sub-int v3, p2, p1

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v1 .. v7}, LApplication/CRunFrame;->bkdCol_TestRect(IIIIII)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public collisions()V
    .locals 2

    .line 93
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, v0, LRunLoop/CRun;->rh3CollisionCount:S

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    iput-short v1, v0, LRunLoop/CRun;->rh3CollisionCount:S

    .line 94
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    iget-object v1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, v1, LRunLoop/CRun;->rh3CollisionCount:S

    iput-short v1, v0, LMovements/CMove;->rmCollisionCount:S

    .line 95
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    invoke-virtual {v0, v1}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    return-void
.end method

.method public dirAtStart(I)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    .line 82
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    const/16 v2, 0x20

    invoke-virtual {v0, v1, p1, v2}, LMovements/CRMvt;->dirAtStart(LObjects/CObject;II)I

    move-result p1

    return p1
.end method

.method public abstract extension(II)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "function",
            "param"
        }
    .end annotation
.end method

.method public abstract getAcceleration()I
.end method

.method public abstract getDeceleration()I
.end method

.method public getDir()I
    .locals 1

    .line 70
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcDir:I

    return v0
.end method

.method public abstract getGravity()I
.end method

.method public getJoystick(I)B
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "player"
        }
    .end annotation

    .line 122
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhPlayer:[B

    aget-byte p1, v0, p1

    return p1
.end method

.method public getParam1()D
    .locals 2

    .line 147
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast v0, LMovements/CMoveExtension;

    .line 148
    iget-wide v0, v0, LMovements/CMoveExtension;->callParam1:D

    return-wide v0
.end method

.method public getParam2()D
    .locals 2

    .line 152
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast v0, LMovements/CMoveExtension;

    .line 153
    iget-wide v0, v0, LMovements/CMoveExtension;->callParam2:D

    return-wide v0
.end method

.method public getParamDouble()D
    .locals 2

    .line 142
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast v0, LMovements/CMoveExtension;

    .line 143
    iget-wide v0, v0, LMovements/CMoveExtension;->callParam1:D

    return-wide v0
.end method

.method public abstract getSpeed()I
.end method

.method public init(LObjects/CObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 41
    iput-object p1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    .line 42
    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iput-object p1, p0, LMovements/CRunMvtExtension;->rh:LRunLoop/CRun;

    return-void
.end method

.method public abstract initialize(LServices/CBinaryFile;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation
.end method

.method public abstract kill()V
.end method

.method public abstract move()Z
.end method

.method public moveIt()Z
    .locals 3

    .line 110
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    iget-object v1, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcSpeed:I

    iget-object v2, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcDir:I

    invoke-virtual {v0, v1, v2}, LMovements/CMove;->newMake_Move(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public abstract reverse()V
.end method

.method public abstract set8Dirs(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dirs"
        }
    .end annotation
.end method

.method public abstract setAcc(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "acc"
        }
    .end annotation
.end method

.method public abstract setDec(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dec"
        }
    .end annotation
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

.method public abstract setGravity(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation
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

.method public abstract setPosition(II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation
.end method

.method public abstract setRotSpeed(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation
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
            "y"
        }
    .end annotation
.end method

.method public abstract start()V
.end method

.method public abstract stop(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bCurrent"
        }
    .end annotation
.end method

.method public stopped()Z
    .locals 1

    .line 75
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public testPosition(IIIIZ)Z
    .locals 7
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

    .line 118
    iget-object v0, p0, LMovements/CRunMvtExtension;->ho:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v1, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    int-to-short v4, p3

    int-to-short v5, p4

    move v2, p1

    move v3, p2

    move v6, p5

    invoke-virtual/range {v1 .. v6}, LMovements/CMove;->tst_SpritePosition(IISSZ)Z

    move-result p1

    return p1
.end method
