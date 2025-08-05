.class public LMovements/CMoveExtension;
.super LMovements/CMove;
.source "CMoveExtension.java"


# instance fields
.field public callParam1:D

.field public callParam2:D

.field public movement:LMovements/CRunMvtExtension;


# direct methods
.method public constructor <init>(LMovements/CRunMvtExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    const-wide/16 v0, 0x0

    .line 31
    iput-wide v0, p0, LMovements/CMoveExtension;->callParam1:D

    .line 32
    iput-wide v0, p0, LMovements/CMoveExtension;->callParam2:D

    .line 36
    iput-object p1, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 3

    .line 77
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    iget-short v1, p0, LMovements/CMoveExtension;->rmCollisionCount:S

    iget-object v2, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v2, v2, LRunLoop/CRun;->rh3CollisionCount:S

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, LMovements/CRunMvtExtension;->bounce(Z)V

    return-void
.end method

.method public callMovement(ID)D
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

    .line 117
    iput-wide p2, p0, LMovements/CMoveExtension;->callParam1:D

    .line 118
    iget-object p2, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {p2, p1}, LMovements/CRunMvtExtension;->actionEntry(I)D

    move-result-wide p1

    return-wide p1
.end method

.method public callMovement2(IDD)D
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "function",
            "param1",
            "param2"
        }
    .end annotation

    .line 122
    iput-wide p2, p0, LMovements/CMoveExtension;->callParam1:D

    .line 123
    iput-wide p4, p0, LMovements/CMoveExtension;->callParam2:D

    .line 124
    iget-object p2, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {p2, p1}, LMovements/CRunMvtExtension;->actionEntry(I)D

    move-result-wide p1

    return-wide p1
.end method

.method public init(LObjects/CObject;LMovements/CMoveDef;)V
    .locals 1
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

    .line 42
    iput-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    .line 44
    check-cast p2, LMovements/CMoveDefExtension;

    .line 45
    new-instance v0, LServices/CBinaryFile;

    iget-object p2, p2, LMovements/CMoveDefExtension;->data:[B

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-boolean p1, p1, LApplication/CRunApp;->bUnicode:Z

    invoke-direct {v0, p2, p1}, LServices/CBinaryFile;-><init>([BZ)V

    .line 46
    iget-object p1, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {p1, v0}, LMovements/CRunMvtExtension;->initialize(LServices/CBinaryFile;)V

    .line 47
    iget-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 p2, 0x1

    iput-boolean p2, p1, LObjects/CRCom;->rcCheckCollides:Z

    .line 48
    iget-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean p2, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method

.method public kill()V
    .locals 1

    .line 53
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->kill()V

    return-void
.end method

.method public move()V
    .locals 2

    .line 59
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->move()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x1

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    :cond_0
    return-void
.end method

.method public reverse()V
    .locals 1

    .line 92
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->reverse()V

    return-void
.end method

.method public setDir(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    .line 111
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setDir(I)V

    .line 112
    iget-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 113
    iget-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    return-void
.end method

.method public setMaxSpeed(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    .line 87
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setMaxSpeed(I)V

    return-void
.end method

.method public setSpeed(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    .line 82
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setSpeed(I)V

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

    .line 97
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setXPosition(I)V

    .line 98
    iget-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 99
    iget-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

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

    .line 104
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0, p1}, LMovements/CRunMvtExtension;->setYPosition(I)V

    .line 105
    iget-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 106
    iget-object p1, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    return-void
.end method

.method public start()V
    .locals 1

    .line 72
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->start()V

    return-void
.end method

.method public stop()V
    .locals 3

    .line 67
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    iget-short v1, p0, LMovements/CMoveExtension;->rmCollisionCount:S

    iget-object v2, p0, LMovements/CMoveExtension;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v2, v2, LRunLoop/CRun;->rh3CollisionCount:S

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, LMovements/CRunMvtExtension;->stop(Z)V

    return-void
.end method

.method public stopped()Z
    .locals 1

    .line 128
    iget-object v0, p0, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    invoke-virtual {v0}, LMovements/CRunMvtExtension;->stopped()Z

    move-result v0

    return v0
.end method
