.class public LExtensions/CRunOUYA;
.super LExtensions/CRunExtension;
.source "CRunOUYA.java"


# instance fields
.field private expRet:LExpressions/CValue;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    .line 45
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LExtensions/CRunOUYA;->expRet:LExpressions/CValue;

    return-void
.end method

.method public static getControllerPlayerNum(Landroid/view/KeyEvent;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    const/4 p0, -0x1

    return p0
.end method

.method public static getControllerPlayerNum(Landroid/view/MotionEvent;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    const/4 p0, -0x1

    return p0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    return-void
.end method

.method public static keyDownAtPlayerNumber(ILandroid/view/KeyEvent;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "msg"
        }
    .end annotation

    .line 108
    invoke-static {p1}, LExtensions/CRunOUYA;->getControllerPlayerNum(Landroid/view/KeyEvent;)I

    move-result p0

    return p0
.end method

.method public static keyUpAtPlayerNumber(ILandroid/view/KeyEvent;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "msg"
        }
    .end annotation

    .line 113
    invoke-static {p1}, LExtensions/CRunOUYA;->getControllerPlayerNum(Landroid/view/KeyEvent;)I

    move-result p0

    return p0
.end method

.method public static onMotionEvent(Landroid/view/MotionEvent;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 118
    invoke-static {p0}, LExtensions/CRunOUYA;->getControllerPlayerNum(Landroid/view/MotionEvent;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public OnSystemTapped(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flag"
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

    const/4 p1, 0x1

    return p1
.end method

.method public expression(I)LExpressions/CValue;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getDefTouchPad()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/16 v0, 0x39

    return v0
.end method

.method public keyDown(ILandroid/view/KeyEvent;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "msg"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method public keyUp(ILandroid/view/KeyEvent;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "msg"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method
