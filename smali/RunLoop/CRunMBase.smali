.class public LRunLoop/CRunMBase;
.super LMovements/CRunMvtExtension;
.source "CRunMBase.java"


# static fields
.field public static final ANGLE_MAGIC:F = 1.2345679f

.field public static final MSUBTYPE_BOTTOM:I = 0x1

.field public static final MSUBTYPE_LEFT:I = 0x3

.field public static final MSUBTYPE_OBJECT:I = 0x0

.field public static final MSUBTYPE_RIGHT:I = 0x4

.field public static final MSUBTYPE_TOP:I = 0x2

.field public static final MTYPE_BORDERBOTTOM:I = 0x6

.field public static final MTYPE_BORDERLEFT:I = 0x7

.field public static final MTYPE_BORDERRIGHT:I = 0x8

.field public static final MTYPE_BORDERTOP:I = 0x9

.field public static final MTYPE_ELEMENT:I = 0x5

.field public static final MTYPE_FAKEOBJECT:I = 0xa

.field public static final MTYPE_OBJECT:I = 0x3

.field public static final MTYPE_OBSTACLE:I = 0x2

.field public static final MTYPE_PARTICULE:I = 0x4

.field public static final MTYPE_PLATFORM:I = 0x1


# instance fields
.field public CRunFactor:F

.field public m_addVFlag:Ljava/lang/Boolean;

.field public m_addVX:F

.field public m_addVY:F

.field public m_angle:F

.field public m_background:Z

.field public m_body:Lcom/badlogic/gdx/physics/box2d/Body;

.field public m_collidingObject:LRunLoop/CRunMBase;

.field public m_currentAngle:D

.field public m_eventCount:I

.field public m_identifier:I

.field public m_image:S

.field public m_pHo:LObjects/CObject;

.field public m_platform:Ljava/lang/Boolean;

.field public m_setVFlag:Ljava/lang/Boolean;

.field public m_setVX:F

.field public m_setVY:F

.field public m_stopFlag:Ljava/lang/Boolean;

.field public m_subType:I

.field public m_type:I

.field public rc:LServices/CRect;

.field public stopped:Ljava/lang/Boolean;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 28
    invoke-direct {p0}, LMovements/CRunMvtExtension;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, LRunLoop/CRunMBase;->m_pHo:LObjects/CObject;

    .line 48
    iput-object v0, p0, LRunLoop/CRunMBase;->m_body:Lcom/badlogic/gdx/physics/box2d/Body;

    const/4 v0, 0x0

    .line 49
    iput v0, p0, LRunLoop/CRunMBase;->m_angle:F

    .line 50
    iput v0, p0, LRunLoop/CRunMBase;->m_addVX:F

    .line 51
    iput v0, p0, LRunLoop/CRunMBase;->m_addVY:F

    const/4 v1, 0x0

    .line 52
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, LRunLoop/CRunMBase;->m_addVFlag:Ljava/lang/Boolean;

    .line 53
    iput v1, p0, LRunLoop/CRunMBase;->m_identifier:I

    .line 54
    iput-object v2, p0, LRunLoop/CRunMBase;->m_stopFlag:Ljava/lang/Boolean;

    const-wide/16 v3, 0x0

    .line 55
    iput-wide v3, p0, LRunLoop/CRunMBase;->m_currentAngle:D

    .line 56
    iput v1, p0, LRunLoop/CRunMBase;->m_eventCount:I

    .line 57
    iput-short v1, p0, LRunLoop/CRunMBase;->m_image:S

    .line 58
    iput-object v2, p0, LRunLoop/CRunMBase;->stopped:Ljava/lang/Boolean;

    .line 59
    iput v0, p0, LRunLoop/CRunMBase;->m_setVX:F

    .line 60
    iput v0, p0, LRunLoop/CRunMBase;->m_setVY:F

    .line 61
    iput-object v2, p0, LRunLoop/CRunMBase;->m_setVFlag:Ljava/lang/Boolean;

    .line 62
    iput-object v2, p0, LRunLoop/CRunMBase;->m_platform:Ljava/lang/Boolean;

    .line 63
    iput v1, p0, LRunLoop/CRunMBase;->x:I

    .line 64
    iput v1, p0, LRunLoop/CRunMBase;->y:I

    .line 65
    new-instance v0, LServices/CRect;

    invoke-direct {v0}, LServices/CRect;-><init>()V

    iput-object v0, p0, LRunLoop/CRunMBase;->rc:LServices/CRect;

    .line 66
    iput v1, p0, LRunLoop/CRunMBase;->m_type:I

    .line 67
    iput v1, p0, LRunLoop/CRunMBase;->m_subType:I

    .line 69
    iput-boolean v1, p0, LRunLoop/CRunMBase;->m_background:Z

    const v0, 0x3eaa7efa    # 0.333f

    .line 71
    iput v0, p0, LRunLoop/CRunMBase;->CRunFactor:F

    return-void
.end method


# virtual methods
.method public AddVelocity(FF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "vx",
            "vy"
        }
    .end annotation

    .line 126
    iput p1, p0, LRunLoop/CRunMBase;->m_addVX:F

    .line 127
    iput p2, p0, LRunLoop/CRunMBase;->m_addVY:F

    const/4 p1, 0x1

    .line 128
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, LRunLoop/CRunMBase;->m_addVFlag:Ljava/lang/Boolean;

    return-void
.end method

.method public CreateBody()Ljava/lang/Boolean;
    .locals 1

    const/4 v0, 0x0

    .line 81
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public CreateJoint()V
    .locals 0

    return-void
.end method

.method public InitBase(LObjects/CObject;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pHo",
            "type"
        }
    .end annotation

    .line 75
    iput-object p1, p0, LRunLoop/CRunMBase;->m_pHo:LObjects/CObject;

    const/4 p1, 0x0

    .line 76
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, LRunLoop/CRunMBase;->m_stopFlag:Ljava/lang/Boolean;

    const-wide/16 v0, 0x0

    .line 77
    iput-wide v0, p0, LRunLoop/CRunMBase;->m_currentAngle:D

    .line 78
    iput p2, p0, LRunLoop/CRunMBase;->m_type:I

    return-void
.end method

.method public IsStop()Ljava/lang/Boolean;
    .locals 1

    .line 98
    iget-object v0, p0, LRunLoop/CRunMBase;->m_stopFlag:Ljava/lang/Boolean;

    return-object v0
.end method

.method public PrepareCondition()V
    .locals 1

    const/4 v0, 0x0

    .line 92
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, LRunLoop/CRunMBase;->m_stopFlag:Ljava/lang/Boolean;

    .line 93
    iget-object v0, p0, LRunLoop/CRunMBase;->m_pHo:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh4EventCount:I

    iput v0, p0, LRunLoop/CRunMBase;->m_eventCount:I

    return-void
.end method

.method public ResetAddVelocity()V
    .locals 3

    .line 133
    iget-object v0, p0, LRunLoop/CRunMBase;->m_addVFlag:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    .line 135
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iput-object v1, p0, LRunLoop/CRunMBase;->m_addVFlag:Ljava/lang/Boolean;

    .line 136
    iput v2, p0, LRunLoop/CRunMBase;->m_addVX:F

    .line 137
    iput v2, p0, LRunLoop/CRunMBase;->m_addVY:F

    .line 139
    :cond_0
    iget-object v0, p0, LRunLoop/CRunMBase;->m_setVFlag:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 141
    iput-object v1, p0, LRunLoop/CRunMBase;->m_setVFlag:Ljava/lang/Boolean;

    .line 142
    iput v2, p0, LRunLoop/CRunMBase;->m_setVX:F

    .line 143
    iput v2, p0, LRunLoop/CRunMBase;->m_setVY:F

    :cond_1
    return-void
.end method

.method public SetCollidingObject(LRunLoop/CRunMBase;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "object"
        }
    .end annotation

    .line 88
    iput-object p1, p0, LRunLoop/CRunMBase;->m_collidingObject:LRunLoop/CRunMBase;

    return-void
.end method

.method public SetDensity(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "density"
        }
    .end annotation

    return-void
.end method

.method public SetFriction(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "friction"
        }
    .end annotation

    return-void
.end method

.method public SetGravity(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    return-void
.end method

.method public SetRestitution(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "restitution"
        }
    .end annotation

    return-void
.end method

.method public SetStopFlag(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flag"
        }
    .end annotation

    .line 103
    iput-object p1, p0, LRunLoop/CRunMBase;->m_stopFlag:Ljava/lang/Boolean;

    return-void
.end method

.method public SetVelocity(FF)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "vx",
            "vy"
        }
    .end annotation

    .line 108
    iget-object v0, p0, LRunLoop/CRunMBase;->m_platform:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 110
    iget-object v0, p0, LRunLoop/CRunMBase;->m_body:Lcom/badlogic/gdx/physics/box2d/Body;

    invoke-virtual {v0}, Lcom/badlogic/gdx/physics/box2d/Body;->getAngle()F

    move-result v0

    .line 111
    iget-object v1, p0, LRunLoop/CRunMBase;->m_body:Lcom/badlogic/gdx/physics/box2d/Body;

    invoke-virtual {v1}, Lcom/badlogic/gdx/physics/box2d/Body;->getPosition()Lcom/badlogic/gdx/math/Vector2;

    move-result-object v1

    .line 112
    iget v2, v1, Lcom/badlogic/gdx/math/Vector2;->x:F

    const v3, 0x4023d70a    # 2.56f

    div-float/2addr p1, v3

    add-float/2addr v2, p1

    iput v2, v1, Lcom/badlogic/gdx/math/Vector2;->x:F

    .line 113
    iget p1, v1, Lcom/badlogic/gdx/math/Vector2;->y:F

    div-float/2addr p2, v3

    add-float/2addr p1, p2

    iput p1, v1, Lcom/badlogic/gdx/math/Vector2;->y:F

    .line 114
    iget-object p1, p0, LRunLoop/CRunMBase;->m_body:Lcom/badlogic/gdx/physics/box2d/Body;

    invoke-virtual {p1, v1, v0}, Lcom/badlogic/gdx/physics/box2d/Body;->setTransform(Lcom/badlogic/gdx/math/Vector2;F)V

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41b40000    # 22.5f

    mul-float p1, p1, v0

    .line 118
    iput p1, p0, LRunLoop/CRunMBase;->m_setVX:F

    mul-float p2, p2, v0

    .line 119
    iput p2, p0, LRunLoop/CRunMBase;->m_setVY:F

    const/4 p1, 0x1

    .line 120
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, LRunLoop/CRunMBase;->m_setVFlag:Ljava/lang/Boolean;

    :goto_0
    return-void
.end method

.method public actionEntry(I)D
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "action"
        }
    .end annotation

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public bounce(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bCurrent"
        }
    .end annotation

    return-void
.end method

.method public extension(II)I
    .locals 0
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

    const/4 p1, 0x0

    return p1
.end method

.method public getAcceleration()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAngle()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDeceleration()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGravity()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getSpeed()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public initialize(LServices/CBinaryFile;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    return-void
.end method

.method public kill()V
    .locals 0

    return-void
.end method

.method public move()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public reverse()V
    .locals 0

    return-void
.end method

.method public set8Dirs(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dirs"
        }
    .end annotation

    return-void
.end method

.method public setAcc(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "acc"
        }
    .end annotation

    return-void
.end method

.method public setAngle(F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "angle"
        }
    .end annotation

    return-void
.end method

.method public setDec(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dec"
        }
    .end annotation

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

.method public setGravity(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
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

    return-void
.end method

.method public setPosition(II)V
    .locals 0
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

    return-void
.end method

.method public setRotSpeed(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    return-void
.end method

.method public setSpeed(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    return-void
.end method

.method public setXPosition(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    return-void
.end method

.method public setYPosition(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    return-void
.end method

.method public start()V
    .locals 0

    return-void
.end method

.method public stop(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bCurrent"
        }
    .end annotation

    return-void
.end method
