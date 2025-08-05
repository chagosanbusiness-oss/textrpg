.class public LRunLoop/CRunBaseParent;
.super LExtensions/CRunExtension;
.source "CRunBaseParent.java"


# instance fields
.field public RunFactor:F

.field public identifier:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const v0, 0x3e90e560    # 0.283f

    .line 19
    iput v0, p0, LRunLoop/CRunBaseParent;->RunFactor:F

    return-void
.end method


# virtual methods
.method public AddPhysicsAttractor(LObjects/CObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    return-void
.end method

.method public action(ILActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    return-void
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "cnd"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public continueRunObject()V
    .locals 0

    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public destroyRunObject(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    return-void
.end method

.method public displayRunObject()V
    .locals 0

    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 83
    new-instance p1, LExpressions/CValue;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(I)V

    return-object p1
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getRunObjectCollisionMask(I)LSprites/CMask;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getRunObjectFont()LServices/CFontInfo;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRunObjectTextColor()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getZoneInfos()V
    .locals 0

    return-void
.end method

.method public handleRunObject()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public isPaused()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method

.method public rAddABackdrop(IISS)Lcom/badlogic/gdx/physics/box2d/Body;
    .locals 0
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
            "img",
            "colType"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public rAddNormalObject(LObjects/CObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    return-void
.end method

.method public rAddObject(LRunLoop/CRunMBase;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mBase"
        }
    .end annotation

    return-void
.end method

.method public rCreateBullet(FFLRunLoop/CRunMBase;)Lcom/badlogic/gdx/physics/box2d/Body;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "angle",
            "speed",
            "pMBase"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public rDestroyBody(Lcom/badlogic/gdx/physics/box2d/Body;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "body"
        }
    .end annotation

    return-void
.end method

.method public rGetBodyPosition(Lcom/badlogic/gdx/physics/box2d/Body;LExtensions/CRunBox2DBasePosAndAngle;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pBody",
            "o"
        }
    .end annotation

    return-void
.end method

.method public rRemoveObject(LRunLoop/CRunMBase;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mBase"
        }
    .end annotation

    return-void
.end method

.method public rStartObject()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public rSubABackdrop(Lcom/badlogic/gdx/physics/box2d/Body;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "body"
        }
    .end annotation

    return-void
.end method

.method public reinitDisplay()V
    .locals 0

    return-void
.end method

.method public setRunObjectFont(LServices/CFontInfo;LServices/CRect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "fi",
            "rc"
        }
    .end annotation

    return-void
.end method

.method public setRunObjectTextColor(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    return-void
.end method
