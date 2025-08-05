.class public LActions/ACT_EXTSETPOS;
.super LActions/CAct;
.source "ACT_EXTSETPOS.java"


# static fields
.field private static info:LParams/CPositionInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, LParams/CPositionInfo;

    invoke-direct {v0}, LParams/CPositionInfo;-><init>()V

    sput-object v0, LActions/ACT_EXTSETPOS;->info:LParams/CPositionInfo;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 36
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 42
    :cond_0
    iget-object v1, p0, LActions/ACT_EXTSETPOS;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, LParams/CPosition;

    .line 44
    sget-object v3, LActions/ACT_EXTSETPOS;->info:LParams/CPositionInfo;

    const/4 v4, 0x1

    invoke-virtual {v1, p1, v4, v3}, LParams/CPosition;->read_Position(LRunLoop/CRun;ILParams/CPositionInfo;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 46
    sget-object v1, LActions/ACT_EXTSETPOS;->info:LParams/CPositionInfo;

    iget v1, v1, LParams/CPositionInfo;->x:I

    invoke-static {v0, v1}, LRunLoop/CRun;->setXPosition(LObjects/CObject;I)V

    .line 47
    sget-object v1, LActions/ACT_EXTSETPOS;->info:LParams/CPositionInfo;

    iget v1, v1, LParams/CPositionInfo;->y:I

    invoke-static {v0, v1}, LRunLoop/CRun;->setYPosition(LObjects/CObject;I)V

    .line 48
    sget-object v1, LActions/ACT_EXTSETPOS;->info:LParams/CPositionInfo;

    iget v1, v1, LParams/CPositionInfo;->dir:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    .line 50
    sget-object v1, LActions/ACT_EXTSETPOS;->info:LParams/CPositionInfo;

    iget v3, v1, LParams/CPositionInfo;->dir:I

    and-int/lit8 v3, v3, 0x1f

    iput v3, v1, LParams/CPositionInfo;->dir:I

    .line 51
    invoke-virtual {p1, v0}, LRunLoop/CRun;->getDir(LObjects/CObject;)I

    move-result p1

    if-eq p1, v3, :cond_1

    .line 53
    iget-object p1, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v3, p1, LObjects/CRCom;->rcDir:I

    .line 54
    iget-object p1, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, p1, LObjects/CRCom;->rcChanged:Z

    .line 55
    iget-object p1, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object p1, p1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {p1, v3}, LMovements/CMove;->setDir(I)V

    .line 57
    iget-short p1, v0, LObjects/CObject;->hoType:S

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    .line 58
    iget-object p1, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {p1, v2}, LAnimations/CRAni;->animIn(I)Z

    :cond_1
    return-void
.end method
