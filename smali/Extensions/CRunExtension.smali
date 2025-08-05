.class public abstract LExtensions/CRunExtension;
.super Ljava/lang/Object;
.source "CRunExtension.java"


# static fields
.field public static final REFLAG_DISPLAY:I = 0x1

.field public static final REFLAG_ONESHOT:I = 0x2


# instance fields
.field public ho:LObjects/CExtension;

.field public rh:LRunLoop/CRun;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 108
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

.method public init(LObjects/CExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 54
    iput-object p1, p0, LExtensions/CRunExtension;->ho:LObjects/CExtension;

    .line 55
    iget-object p1, p1, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iput-object p1, p0, LExtensions/CRunExtension;->rh:LRunLoop/CRun;

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "requestCode",
            "resultCode",
            "data"
        }
    .end annotation

    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "menu"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onEndOfGameLoop()V
    .locals 0

    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "intent"
        }
    .end annotation

    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "menu"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public onStop()V
    .locals 0

    return-void
.end method

.method public pauseRunObject()V
    .locals 0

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
