.class public abstract LParams/CPosition;
.super LParams/CParam;
.source "CPosition.java"


# static fields
.field public static final CPF_ACTION:S = 0x2s

.field public static final CPF_DEFAULTDIR:S = 0x8s

.field public static final CPF_DIRECTION:S = 0x1s

.field public static final CPF_INITIALDIR:S = 0x4s


# instance fields
.field public posAngle:S

.field public posDir:I

.field public posFlags:S

.field public posLayer:S

.field public posOINUMParent:S

.field public posOiList:S

.field public posSlope:S

.field public posTypeParent:S

.field public posX:S

.field public posY:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, LParams/CParam;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract load(LApplication/CRunApp;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation
.end method

.method public read_Position(LRunLoop/CRun;ILParams/CPositionInfo;)Z
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "getDir",
            "pInfo"
        }
    .end annotation

    const/4 v0, -0x1

    .line 60
    iput v0, p3, LParams/CPositionInfo;->layer:I

    .line 62
    iget-short v1, p0, LParams/CPosition;->posOINUMParent:S

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v0, :cond_2

    if-eqz p2, :cond_0

    .line 68
    iput v0, p3, LParams/CPositionInfo;->dir:I

    .line 69
    iget-short v0, p0, LParams/CPosition;->posFlags:S

    and-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_0

    .line 71
    iget v0, p0, LParams/CPosition;->posDir:I

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_Direction(I)I

    move-result v0

    iput v0, p3, LParams/CPositionInfo;->dir:I

    .line 74
    :cond_0
    iget-short v0, p0, LParams/CPosition;->posX:S

    iput v0, p3, LParams/CPositionInfo;->x:I

    .line 75
    iget-short v0, p0, LParams/CPosition;->posY:S

    iput v0, p3, LParams/CPositionInfo;->y:I

    .line 76
    iget-short v0, p0, LParams/CPosition;->posLayer:S

    .line 77
    iget-object v1, p1, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->nLayers:I

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_1

    .line 78
    iget-object v0, p1, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    sub-int/2addr v0, v2

    .line 79
    :cond_1
    iput v0, p3, LParams/CPositionInfo;->layer:I

    .line 80
    iput-boolean v3, p3, LParams/CPositionInfo;->bRepeat:Z

    goto/16 :goto_1

    .line 85
    :cond_2
    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v3, v1, LEvents/CEventProgram;->rh2EnablePick:Z

    .line 86
    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v4, p0, LParams/CPosition;->posOiList:S

    invoke-virtual {v1, v4}, LEvents/CEventProgram;->get_CurrentObjects(S)LObjects/CObject;

    move-result-object v1

    .line 87
    iget-object v4, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v4, v4, LEvents/CEventProgram;->repeatFlag:Z

    iput-boolean v4, p3, LParams/CPositionInfo;->bRepeat:Z

    if-nez v1, :cond_3

    return v3

    .line 90
    :cond_3
    iget v4, v1, LObjects/CObject;->hoX:I

    iput v4, p3, LParams/CPositionInfo;->x:I

    .line 91
    iget v4, v1, LObjects/CObject;->hoY:I

    iput v4, p3, LParams/CPositionInfo;->y:I

    .line 92
    iget v4, v1, LObjects/CObject;->hoLayer:I

    iput v4, p3, LParams/CPositionInfo;->layer:I

    .line 94
    iget-short v4, p0, LParams/CPosition;->posFlags:S

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_6

    .line 96
    iget v4, v1, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v4, v4, 0x20

    if-eqz v4, :cond_6

    .line 98
    iget-object v4, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v4, v4, LObjects/CRCom;->rcImage:S

    if-ltz v4, :cond_6

    .line 102
    iget-object v4, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcAngle:F

    const/4 v5, 0x0

    .line 104
    iget-object v6, p1, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 105
    invoke-virtual {p1, v1}, LRunLoop/CRun;->GetMBase(LObjects/CObject;)LRunLoop/CRunMBase;

    move-result-object v5

    :cond_4
    if-eqz v5, :cond_5

    .line 107
    invoke-virtual {v5}, LRunLoop/CRunMBase;->getAngle()F

    move-result v4

    .line 108
    :cond_5
    iget-object v5, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v6, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v6, v6, LObjects/CRCom;->rcImage:S

    iget-object v7, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v7, v7, LObjects/CRCom;->rcScaleX:F

    iget-object v8, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v8, v8, LObjects/CRCom;->rcScaleY:F

    invoke-virtual {v5, v6, v4, v7, v8}, LBanks/CImageBank;->getImageInfoEx(SFFF)LBanks/CImageInfo;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 110
    iget v5, p3, LParams/CPositionInfo;->x:I

    iget v6, v4, LBanks/CImageInfo;->xAP:I

    iget v7, v4, LBanks/CImageInfo;->xSpot:I

    sub-int/2addr v6, v7

    add-int/2addr v5, v6

    iput v5, p3, LParams/CPositionInfo;->x:I

    .line 111
    iget v5, p3, LParams/CPositionInfo;->y:I

    iget v6, v4, LBanks/CImageInfo;->yAP:I

    iget v4, v4, LBanks/CImageInfo;->ySpot:I

    sub-int/2addr v6, v4

    add-int/2addr v5, v6

    iput v5, p3, LParams/CPositionInfo;->y:I

    .line 117
    :cond_6
    iget-short v4, p0, LParams/CPosition;->posFlags:S

    and-int/2addr v4, v2

    if-eqz v4, :cond_7

    .line 119
    iget-short v4, p0, LParams/CPosition;->posAngle:S

    invoke-virtual {p1, v1}, LRunLoop/CRun;->getDir(LObjects/CObject;)I

    move-result v5

    add-int/2addr v4, v5

    and-int/lit8 v4, v4, 0x1f

    .line 120
    iget-short v5, p0, LParams/CPosition;->posSlope:S

    invoke-static {v5, v4}, LMovements/CMove;->getDeltaX(II)I

    move-result v5

    .line 121
    iget-short v6, p0, LParams/CPosition;->posSlope:S

    invoke-static {v6, v4}, LMovements/CMove;->getDeltaY(II)I

    move-result v4

    .line 122
    iget v6, p3, LParams/CPositionInfo;->x:I

    add-int/2addr v6, v5

    iput v6, p3, LParams/CPositionInfo;->x:I

    .line 123
    iget v5, p3, LParams/CPositionInfo;->y:I

    add-int/2addr v5, v4

    iput v5, p3, LParams/CPositionInfo;->y:I

    goto :goto_0

    .line 127
    :cond_7
    iget v4, p3, LParams/CPositionInfo;->x:I

    iget-short v5, p0, LParams/CPosition;->posX:S

    add-int/2addr v4, v5

    iput v4, p3, LParams/CPositionInfo;->x:I

    .line 128
    iget v4, p3, LParams/CPositionInfo;->y:I

    iget-short v5, p0, LParams/CPosition;->posY:S

    add-int/2addr v4, v5

    iput v4, p3, LParams/CPositionInfo;->y:I

    :goto_0
    and-int/lit8 v4, p2, 0x1

    if-eqz v4, :cond_a

    .line 133
    iget-short v4, p0, LParams/CPosition;->posFlags:S

    and-int/lit8 v5, v4, 0x8

    if-eqz v5, :cond_8

    .line 135
    iput v0, p3, LParams/CPositionInfo;->dir:I

    goto :goto_1

    :cond_8
    and-int/lit8 v0, v4, 0x4

    if-eqz v0, :cond_9

    .line 139
    invoke-virtual {p1, v1}, LRunLoop/CRun;->getDir(LObjects/CObject;)I

    move-result v0

    iput v0, p3, LParams/CPositionInfo;->dir:I

    goto :goto_1

    .line 143
    :cond_9
    iget v0, p0, LParams/CPosition;->posDir:I

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_Direction(I)I

    move-result v0

    iput v0, p3, LParams/CPositionInfo;->dir:I

    :cond_a
    :goto_1
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_d

    .line 151
    iget p2, p3, LParams/CPositionInfo;->x:I

    iget v0, p1, LRunLoop/CRun;->rh3XMinimumKill:I

    if-lt p2, v0, :cond_c

    iget p2, p3, LParams/CPositionInfo;->x:I

    iget v0, p1, LRunLoop/CRun;->rh3XMaximumKill:I

    if-le p2, v0, :cond_b

    goto :goto_2

    .line 153
    :cond_b
    iget p2, p3, LParams/CPositionInfo;->y:I

    iget v0, p1, LRunLoop/CRun;->rh3YMinimumKill:I

    if-lt p2, v0, :cond_c

    iget p2, p3, LParams/CPositionInfo;->y:I

    iget p1, p1, LRunLoop/CRun;->rh3YMaximumKill:I

    if-le p2, p1, :cond_d

    :cond_c
    :goto_2
    return v3

    :cond_d
    return v2
.end method
