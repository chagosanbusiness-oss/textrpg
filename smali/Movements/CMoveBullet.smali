.class public LMovements/CMoveBullet;
.super LMovements/CMove;
.source "CMoveBullet.java"


# instance fields
.field public MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

.field public MBul_MBase:LRunLoop/CRunMBase;

.field public MBul_ShootObject:LObjects/CObject;

.field public MBul_Wait:Z

.field public m_posAndAngle:LExtensions/CRunBox2DBasePosAndAngle;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, LMovements/CMoveBullet;->MBul_Wait:Z

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, LMovements/CMoveBullet;->MBul_ShootObject:LObjects/CObject;

    .line 40
    iput-object v0, p0, LMovements/CMoveBullet;->MBul_MBase:LRunLoop/CRunMBase;

    .line 41
    iput-object v0, p0, LMovements/CMoveBullet;->MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

    .line 43
    new-instance v0, LExtensions/CRunBox2DBasePosAndAngle;

    invoke-direct {v0}, LExtensions/CRunBox2DBasePosAndAngle;-><init>()V

    iput-object v0, p0, LMovements/CMoveBullet;->m_posAndAngle:LExtensions/CRunBox2DBasePosAndAngle;

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 0

    return-void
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

    .line 48
    iput-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    .line 49
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object p1, p1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 51
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object p1, p1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {p1, p2}, LSprites/CSprite;->setSpriteColFlag(I)I

    .line 53
    :cond_0
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz p1, :cond_1

    .line 55
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v0, p1, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v0, v0, -0x21

    int-to-short v0, v0

    iput-short v0, p1, LSprites/CRSpr;->rsFlags:S

    .line 56
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {p1}, LSprites/CRSpr;->obHide()V

    :cond_1
    const/4 p1, 0x1

    .line 58
    iput-boolean p1, p0, LMovements/CMoveBullet;->MBul_Wait:Z

    .line 59
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iput p2, v0, LObjects/CObject;->hoCalculX:I

    .line 60
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iput p2, v0, LObjects/CObject;->hoCalculY:I

    .line 61
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_2

    .line 63
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0, p1}, LAnimations/CRAni;->init_Animation(I)V

    .line 65
    :cond_2
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p2, v0, LObjects/CRCom;->rcSpeed:I

    .line 66
    iget-object p2, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p2, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean p1, p2, LObjects/CRCom;->rcCheckCollides:Z

    .line 67
    iget-object p2, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p2, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean p1, p2, LObjects/CRCom;->rcChanged:Z

    return-void
.end method

.method public init2(LObjects/CObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "parent"
        }
    .end annotation

    .line 71
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcSpeed:I

    iput v1, v0, LObjects/CRCom;->rcMaxSpeed:I

    .line 72
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcSpeed:I

    iput v1, v0, LObjects/CRCom;->rcMinSpeed:I

    .line 73
    iput-object p1, p0, LMovements/CMoveBullet;->MBul_ShootObject:LObjects/CObject;

    return-void
.end method

.method public kill()V
    .locals 3

    .line 78
    iget-object v0, p0, LMovements/CMoveBullet;->MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 80
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    .line 82
    iget-object v2, p0, LMovements/CMoveBullet;->MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

    invoke-virtual {v0, v2}, LRunLoop/CRunBaseParent;->rDestroyBody(Lcom/badlogic/gdx/physics/box2d/Body;)V

    .line 84
    :cond_0
    iput-object v1, p0, LMovements/CMoveBullet;->MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

    .line 86
    :cond_1
    iget-object v0, p0, LMovements/CMoveBullet;->MBul_MBase:LRunLoop/CRunMBase;

    if-eqz v0, :cond_2

    .line 88
    iput-object v1, p0, LMovements/CMoveBullet;->MBul_MBase:LRunLoop/CRunMBase;

    :cond_2
    return-void
.end method

.method public move()V
    .locals 4

    .line 94
    iget-boolean v0, p0, LMovements/CMoveBullet;->MBul_Wait:Z

    if-eqz v0, :cond_1

    .line 98
    iget-object v0, p0, LMovements/CMoveBullet;->MBul_ShootObject:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_0

    .line 100
    iget-object v0, p0, LMovements/CMoveBullet;->MBul_ShootObject:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    iget v0, v0, LAnimations/CRAni;->raAnimOn:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    return-void

    .line 103
    :cond_0
    invoke-virtual {p0}, LMovements/CMoveBullet;->startBullet()V

    .line 108
    :cond_1
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_2

    .line 110
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0}, LAnimations/CRAni;->animate()Z

    .line 113
    :cond_2
    iget-object v0, p0, LMovements/CMoveBullet;->MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 114
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    .line 115
    iget-object v2, v0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v0, v0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    if-eqz v0, :cond_4

    .line 117
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    .line 118
    iget-object v2, p0, LMovements/CMoveBullet;->MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

    iget-object v3, p0, LMovements/CMoveBullet;->m_posAndAngle:LExtensions/CRunBox2DBasePosAndAngle;

    invoke-virtual {v0, v2, v3}, LRunLoop/CRunBaseParent;->rGetBodyPosition(Lcom/badlogic/gdx/physics/box2d/Body;LExtensions/CRunBox2DBasePosAndAngle;)V

    .line 119
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v2, p0, LMovements/CMoveBullet;->m_posAndAngle:LExtensions/CRunBox2DBasePosAndAngle;

    iget v2, v2, LExtensions/CRunBox2DBasePosAndAngle;->x:I

    iput v2, v0, LObjects/CObject;->hoX:I

    .line 120
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v2, p0, LMovements/CMoveBullet;->m_posAndAngle:LExtensions/CRunBox2DBasePosAndAngle;

    iget v2, v2, LExtensions/CRunBox2DBasePosAndAngle;->y:I

    iput v2, v0, LObjects/CObject;->hoY:I

    .line 121
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v2, p0, LMovements/CMoveBullet;->m_posAndAngle:LExtensions/CRunBox2DBasePosAndAngle;

    iget v2, v2, LExtensions/CRunBox2DBasePosAndAngle;->angle:F

    iput v2, v0, LObjects/CRCom;->rcAngle:F

    .line 123
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcDir:I

    .line 124
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v2, 0x1

    iput-boolean v2, v0, LObjects/CRCom;->rcChanged:Z

    goto :goto_0

    .line 130
    :cond_3
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    iget-object v2, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcDir:I

    invoke-virtual {p0, v0, v2}, LMovements/CMoveBullet;->newMake_Move(II)Z

    .line 135
    :cond_4
    :goto_0
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    const/16 v2, -0x40

    if-lt v0, v2, :cond_5

    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iget-object v3, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhLevelSx:I

    add-int/lit8 v3, v3, 0x40

    if-gt v0, v3, :cond_5

    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    if-lt v0, v2, :cond_5

    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iget-object v2, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhLevelSy:I

    add-int/lit8 v2, v2, 0x40

    if-le v0, v2, :cond_6

    .line 139
    :cond_5
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iput-boolean v1, v0, LObjects/CObject;->hoCallRoutine:Z

    .line 140
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-short v2, v2, LObjects/CObject;->hoNumber:S

    invoke-virtual {v0, v2}, LRunLoop/CRun;->destroy_Add(I)V

    .line 142
    :cond_6
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-boolean v0, v0, LObjects/CRCom;->rcCheckCollides:Z

    if-eqz v0, :cond_7

    .line 144
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcCheckCollides:Z

    .line 145
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v1}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    :cond_7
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

    .line 217
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    if-eq v0, p1, :cond_0

    .line 219
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoX:I

    .line 220
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 221
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 222
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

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

    .line 228
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    if-eq v0, p1, :cond_0

    .line 230
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoY:I

    .line 231
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 232
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 233
    iget-object p1, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_0
    return-void
.end method

.method public start()V
    .locals 0

    return-void
.end method

.method public startBullet()V
    .locals 6

    .line 152
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LSprites/CSprite;->setSpriteColFlag(I)I

    .line 156
    :cond_0
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz v0, :cond_1

    .line 158
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v1, v0, LSprites/CRSpr;->rsFlags:S

    or-int/lit8 v1, v1, 0x20

    int-to-short v1, v1

    iput-short v1, v0, LSprites/CRSpr;->rsFlags:S

    .line 159
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->obShow()V

    .line 161
    :cond_1
    iget-object v0, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    .line 162
    iget-object v1, v0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v1, v0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    if-eqz v1, :cond_2

    .line 164
    iget-object v1, p0, LMovements/CMoveBullet;->MBul_ShootObject:LObjects/CObject;

    .line 166
    invoke-virtual {v0, v1}, LRunLoop/CRun;->GetMBase(LObjects/CObject;)LRunLoop/CRunMBase;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 169
    new-instance v3, LRunLoop/CRunMBase;

    invoke-direct {v3}, LRunLoop/CRunMBase;-><init>()V

    .line 170
    iput-object v3, p0, LMovements/CMoveBullet;->MBul_MBase:LRunLoop/CRunMBase;

    .line 171
    iget-object v4, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    const/4 v5, 0x3

    invoke-virtual {v3, v4, v5}, LRunLoop/CRunMBase;->InitBase(LObjects/CObject;I)V

    .line 172
    iget-object v4, v0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    iget v4, v4, LRunLoop/CRunBaseParent;->identifier:I

    iput v4, v3, LRunLoop/CRunMBase;->m_identifier:I

    .line 173
    iget-object v0, v0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    iget-wide v4, v1, LRunLoop/CRunMBase;->m_currentAngle:D

    double-to-float v1, v4

    iget-object v4, p0, LMovements/CMoveBullet;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcSpeed:I

    int-to-float v4, v4

    invoke-virtual {v0, v1, v4, v3}, LRunLoop/CRunBaseParent;->rCreateBullet(FFLRunLoop/CRunMBase;)Lcom/badlogic/gdx/physics/box2d/Body;

    move-result-object v0

    iput-object v0, p0, LMovements/CMoveBullet;->MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

    .line 174
    iput-object v0, v3, LRunLoop/CRunMBase;->m_body:Lcom/badlogic/gdx/physics/box2d/Body;

    .line 175
    iget-object v0, p0, LMovements/CMoveBullet;->MBul_Body:Lcom/badlogic/gdx/physics/box2d/Body;

    if-nez v0, :cond_2

    .line 177
    iput-object v2, p0, LMovements/CMoveBullet;->MBul_MBase:LRunLoop/CRunMBase;

    :cond_2
    const/4 v0, 0x0

    .line 181
    iput-boolean v0, p0, LMovements/CMoveBullet;->MBul_Wait:Z

    .line 182
    iput-object v2, p0, LMovements/CMoveBullet;->MBul_ShootObject:LObjects/CObject;

    return-void
.end method

.method public stop()V
    .locals 0

    return-void
.end method
