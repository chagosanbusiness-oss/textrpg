.class public LMovements/CMoveMouse;
.super LMovements/CMove;
.source "CMoveMouse.java"


# instance fields
.field public MM_DXMouse:I

.field public MM_DYMouse:I

.field public MM_FXMouse:I

.field public MM_FYMouse:I

.field public MM_OldSpeed:I

.field public MM_Stopped:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 0

    return-void
.end method

.method public init(LObjects/CObject;LMovements/CMoveDef;)V
    .locals 2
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

    .line 22
    iput-object p1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    .line 24
    move-object p1, p2

    check-cast p1, LMovements/CMoveDefMouse;

    .line 26
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v1, p1, LMovements/CMoveDefMouse;->mvControl:S

    iput v1, v0, LObjects/CRCom;->rcPlayer:I

    .line 27
    iget v0, p1, LMovements/CMoveDefMouse;->mmDx:I

    iget-object v1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    add-int/2addr v0, v1

    iput v0, p0, LMovements/CMoveMouse;->MM_DXMouse:I

    .line 28
    iget v0, p1, LMovements/CMoveDefMouse;->mmDy:I

    iget-object v1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoY:I

    add-int/2addr v0, v1

    iput v0, p0, LMovements/CMoveMouse;->MM_DYMouse:I

    .line 29
    iget v0, p1, LMovements/CMoveDefMouse;->mmFx:I

    iget-object v1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    add-int/2addr v0, v1

    iput v0, p0, LMovements/CMoveMouse;->MM_FXMouse:I

    .line 30
    iget v0, p1, LMovements/CMoveDefMouse;->mmFy:I

    iget-object v1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoY:I

    add-int/2addr v0, v1

    iput v0, p0, LMovements/CMoveMouse;->MM_FYMouse:I

    .line 31
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 32
    iput v1, p0, LMovements/CMoveMouse;->MM_OldSpeed:I

    .line 33
    iput v1, p0, LMovements/CMoveMouse;->MM_Stopped:I

    .line 34
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcMinSpeed:I

    .line 35
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/16 v1, 0x64

    iput v1, v0, LObjects/CRCom;->rcMaxSpeed:I

    .line 36
    iget-byte p1, p1, LMovements/CMoveDefMouse;->mvOpt:B

    iput-byte p1, p0, LMovements/CMoveMouse;->rmOpt:B

    .line 37
    invoke-virtual {p0, p2}, LMovements/CMoveMouse;->moveAtStart(LMovements/CMoveDef;)V

    .line 38
    iget-object p1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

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
    .locals 9

    .line 44
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    .line 45
    iget-object v1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoY:I

    .line 48
    iget v2, p0, LMovements/CMoveMouse;->rmStopSpeed:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_b

    .line 50
    iget-object v2, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rh2InputMask:[B

    iget-object v5, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v5, LObjects/CRCom;->rcPlayer:I

    sub-int/2addr v5, v4

    aget-byte v2, v2, v5

    if-eqz v2, :cond_b

    .line 52
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->mouseX:I

    .line 53
    iget v1, p0, LMovements/CMoveMouse;->MM_DXMouse:I

    if-ge v0, v1, :cond_0

    move v0, v1

    .line 55
    :cond_0
    iget v1, p0, LMovements/CMoveMouse;->MM_FXMouse:I

    if-le v0, v1, :cond_1

    move v0, v1

    .line 58
    :cond_1
    iget-object v1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->mouseY:I

    .line 59
    iget v2, p0, LMovements/CMoveMouse;->MM_DYMouse:I

    if-ge v1, v2, :cond_2

    move v1, v2

    .line 61
    :cond_2
    iget v2, p0, LMovements/CMoveMouse;->MM_FYMouse:I

    if-le v1, v2, :cond_3

    move v1, v2

    .line 66
    :cond_3
    iget-object v2, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoX:I

    sub-int v2, v0, v2

    .line 67
    iget-object v5, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoY:I

    sub-int v5, v1, v5

    if-gez v2, :cond_4

    neg-int v2, v2

    const/4 v6, 0x1

    goto :goto_0

    :cond_4
    const/4 v6, 0x0

    :goto_0
    if-gez v5, :cond_5

    neg-int v5, v5

    or-int/lit8 v6, v6, 0x2

    :cond_5
    add-int v7, v2, v5

    shl-int/lit8 v7, v7, 0x2

    const/16 v8, 0xfa

    if-le v7, v8, :cond_6

    const/16 v7, 0xfa

    .line 81
    :cond_6
    iget-object v8, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v8, v8, LObjects/CObject;->roc:LObjects/CRCom;

    iput v7, v8, LObjects/CRCom;->rcSpeed:I

    if-eqz v7, :cond_b

    shl-int/lit8 v2, v2, 0x8

    if-nez v5, :cond_7

    const/4 v5, 0x1

    .line 87
    :cond_7
    div-int/2addr v2, v5

    const/4 v5, 0x0

    .line 91
    :goto_1
    sget-object v7, LMovements/CMoveMouse;->CosSurSin32:[I

    aget v7, v7, v5

    if-lt v2, v7, :cond_a

    .line 94
    sget-object v2, LMovements/CMoveMouse;->CosSurSin32:[I

    add-int/2addr v5, v4

    aget v2, v2, v5

    and-int/lit8 v5, v6, 0x2

    if-eqz v5, :cond_8

    neg-int v2, v2

    add-int/lit8 v2, v2, 0x20

    and-int/lit8 v2, v2, 0x1f

    :cond_8
    and-int/lit8 v5, v6, 0x1

    if-eqz v5, :cond_9

    add-int/lit8 v2, v2, -0x8

    and-int/lit8 v2, v2, 0x1f

    neg-int v2, v2

    and-int/lit8 v2, v2, 0x1f

    add-int/lit8 v2, v2, 0x8

    and-int/lit8 v2, v2, 0x1f

    .line 109
    :cond_9
    iget-object v5, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iput v2, v5, LObjects/CRCom;->rcDir:I

    goto :goto_2

    :cond_a
    add-int/lit8 v5, v5, 0x2

    goto :goto_1

    .line 116
    :cond_b
    :goto_2
    iget-object v2, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcSpeed:I

    if-eqz v2, :cond_c

    .line 118
    iput v3, p0, LMovements/CMoveMouse;->MM_Stopped:I

    .line 119
    iget-object v2, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcSpeed:I

    iput v2, p0, LMovements/CMoveMouse;->MM_OldSpeed:I

    .line 121
    :cond_c
    iget v2, p0, LMovements/CMoveMouse;->MM_Stopped:I

    add-int/2addr v2, v4

    iput v2, p0, LMovements/CMoveMouse;->MM_Stopped:I

    const/16 v5, 0xa

    if-le v2, v5, :cond_d

    .line 124
    iput v3, p0, LMovements/CMoveMouse;->MM_OldSpeed:I

    .line 126
    :cond_d
    iget-object v2, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v3, p0, LMovements/CMoveMouse;->MM_OldSpeed:I

    iput v3, v2, LObjects/CRCom;->rcSpeed:I

    .line 127
    iget-object v2, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v2, :cond_e

    .line 128
    iget-object v2, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v2}, LAnimations/CRAni;->animate()Z

    .line 132
    :cond_e
    iget-object v2, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iput v0, v2, LObjects/CObject;->hoX:I

    .line 133
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 134
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v4, v0, LObjects/CRCom;->rcChanged:Z

    .line 135
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, v0, LRunLoop/CRun;->rh3CollisionCount:S

    add-int/2addr v1, v4

    int-to-short v1, v1

    iput-short v1, v0, LRunLoop/CRun;->rh3CollisionCount:S

    .line 136
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v0, v0, LRunLoop/CRun;->rh3CollisionCount:S

    iput-short v0, p0, LMovements/CMoveMouse;->rmCollisionCount:S

    .line 137
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v1}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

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
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 161
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    if-eq v0, p1, :cond_0

    .line 163
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoX:I

    .line 164
    iget-object p1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 165
    iget-object p1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 166
    iget-object p1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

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

    .line 172
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    if-eq v0, p1, :cond_0

    .line 174
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoY:I

    .line 175
    iget-object p1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 176
    iget-object p1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 177
    iget-object p1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    const/4 v0, 0x0

    .line 154
    iput v0, p0, LMovements/CMoveMouse;->rmStopSpeed:I

    .line 155
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public stop()V
    .locals 3

    .line 144
    iget-short v0, p0, LMovements/CMoveMouse;->rmCollisionCount:S

    iget-object v1, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, v1, LRunLoop/CRun;->rh3CollisionCount:S

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 146
    iget-byte v0, p0, LMovements/CMoveMouse;->rmOpt:B

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v1}, LMovements/CMoveMouse;->mv_Approach(Z)V

    .line 148
    :cond_1
    iget-object v0, p0, LMovements/CMoveMouse;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v2, v0, LObjects/CRCom;->rcSpeed:I

    return-void
.end method
