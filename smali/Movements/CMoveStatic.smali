.class public LMovements/CMoveStatic;
.super LMovements/CMove;
.source "CMoveStatic.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 0

    return-void
.end method

.method public init(LObjects/CObject;LMovements/CMoveDef;)V
    .locals 0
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

    .line 32
    iput-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    .line 33
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 p2, 0x0

    iput p2, p1, LObjects/CRCom;->rcSpeed:I

    .line 34
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 p2, 0x1

    iput-boolean p2, p1, LObjects/CRCom;->rcCheckCollides:Z

    .line 35
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean p2, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method

.method public kill()V
    .locals 0

    return-void
.end method

.method public move()V
    .locals 2

    .line 46
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0}, LAnimations/CRAni;->animate()Z

    .line 53
    :cond_0
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-boolean v0, v0, LObjects/CRCom;->rcCheckCollides:Z

    if-eqz v0, :cond_1

    .line 55
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput-boolean v1, v0, LObjects/CRCom;->rcCheckCollides:Z

    .line 56
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v1}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    :cond_1
    return-void
.end method

.method public reverse()V
    .locals 0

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
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 93
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    const/4 v1, 0x1

    if-eq v0, p1, :cond_0

    .line 95
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoX:I

    .line 96
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 97
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, p1, LObjects/CRCom;->rcChanged:Z

    .line 99
    :cond_0
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, p1, LObjects/CRCom;->rcCheckCollides:Z

    return-void
.end method

.method public setYPosition(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    .line 105
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    const/4 v1, 0x1

    if-eq v0, p1, :cond_0

    .line 107
    iget-object v0, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoY:I

    .line 108
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 109
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, p1, LObjects/CRCom;->rcChanged:Z

    .line 111
    :cond_0
    iget-object p1, p0, LMovements/CMoveStatic;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, p1, LObjects/CRCom;->rcCheckCollides:Z

    return-void
.end method

.method public start()V
    .locals 0

    return-void
.end method

.method public stop()V
    .locals 0

    return-void
.end method
