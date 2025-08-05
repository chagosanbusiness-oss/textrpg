.class public LActions/ACT_CREATE;
.super LActions/CAct;
.source "ACT_CREATE.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 45
    iget-object v0, p0, LActions/ACT_CREATE;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_CREATE;

    .line 46
    new-instance v1, LParams/CPositionInfo;

    invoke-direct {v1}, LParams/CPositionInfo;-><init>()V

    const/16 v2, 0x11

    .line 47
    invoke-virtual {v0, p1, v2, v1}, LParams/PARAM_CREATE;->read_Position(LRunLoop/CRun;ILParams/CPositionInfo;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 51
    :cond_0
    iget-boolean v2, v1, LParams/CPositionInfo;->bRepeat:Z

    if-eqz v2, :cond_1

    .line 53
    iget-byte v2, p0, LActions/ACT_CREATE;->evtFlags:B

    const/4 v3, 0x1

    or-int/2addr v2, v3

    int-to-byte v2, v2

    iput-byte v2, p0, LActions/ACT_CREATE;->evtFlags:B

    .line 54
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v3, v2, LEvents/CEventProgram;->rh2ActionLoop:Z

    goto :goto_0

    .line 58
    :cond_1
    iget-byte v2, p0, LActions/ACT_CREATE;->evtFlags:B

    and-int/lit8 v2, v2, -0x2

    int-to-byte v2, v2

    iput-byte v2, p0, LActions/ACT_CREATE;->evtFlags:B

    .line 63
    :goto_0
    iget-short v4, v0, LParams/PARAM_CREATE;->cdpHFII:S

    iget-short v5, v0, LParams/PARAM_CREATE;->cdpOi:S

    iget v6, v1, LParams/CPositionInfo;->x:I

    iget v7, v1, LParams/CPositionInfo;->y:I

    iget v8, v1, LParams/CPositionInfo;->dir:I

    const/4 v9, 0x0

    iget v10, v1, LParams/CPositionInfo;->layer:I

    const/4 v11, -0x1

    move-object v3, p1

    invoke-virtual/range {v3 .. v11}, LRunLoop/CRun;->f_CreateObject(SSIIISII)I

    move-result v0

    if-ltz v0, :cond_6

    .line 69
    iget-object v2, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v0, v2, v0

    .line 70
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2, v0}, LEvents/CEventProgram;->evt_AddCurrentObject(LObjects/CObject;)V

    .line 72
    iget-object v2, p1, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 74
    iget-short v2, v0, LObjects/CObject;->hoType:S

    const/16 v3, 0x20

    if-lt v2, v3, :cond_3

    iget-object v2, v0, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v2, v2, LOI/CObjectCommon;->ocIdentifier:I

    const v3, 0x42324641

    if-eq v2, v3, :cond_2

    iget-object v2, v0, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v2, v2, LOI/CObjectCommon;->ocIdentifier:I

    const v3, 0x4232544d

    if-eq v2, v3, :cond_2

    iget-object v2, v0, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v2, v2, LOI/CObjectCommon;->ocIdentifier:I

    const v3, 0x42369856

    if-eq v2, v3, :cond_2

    iget-object v2, v0, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v2, v2, LOI/CObjectCommon;->ocIdentifier:I

    const v3, 0x4232effa

    if-ne v2, v3, :cond_3

    .line 80
    :cond_2
    iget-object v2, p1, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    invoke-virtual {v2, v0}, LRunLoop/CRunBaseParent;->AddPhysicsAttractor(LObjects/CObject;)V

    .line 84
    :cond_3
    invoke-virtual {p1, v0}, LRunLoop/CRun;->GetMBase(LObjects/CObject;)LRunLoop/CRunMBase;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 87
    invoke-virtual {v2}, LRunLoop/CRunMBase;->CreateBody()Ljava/lang/Boolean;

    goto :goto_1

    .line 90
    :cond_4
    iget-object v2, p1, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    if-eqz v2, :cond_5

    .line 92
    iget-object v2, p1, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    invoke-virtual {v2, v0}, LRunLoop/CRunBaseParent;->rAddNormalObject(LObjects/CObject;)V

    .line 96
    :cond_5
    :goto_1
    iget v2, v1, LParams/CPositionInfo;->layer:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_6

    .line 98
    iget v2, v0, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v2, v2, 0x200

    if-eqz v2, :cond_6

    .line 101
    iget-object p1, p1, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object p1, p1, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    iget v1, v1, LParams/CPositionInfo;->layer:I

    aget-object p1, p1, v1

    .line 102
    iget p1, p1, LFrame/CLayer;->dwOptions:I

    const v1, 0x20010

    and-int/2addr p1, v1

    const/16 v1, 0x10

    if-eq p1, v1, :cond_6

    .line 104
    iget-object p1, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {p1}, LSprites/CRSpr;->obHide()V

    :cond_6
    return-void
.end method
