.class public LExtensions/CRunFIRETV;
.super LExtensions/CRunExtension;
.source "CRunFIRETV.java"


# static fields
.field public static final ACTSTARTFRAME:I = 0x0

.field public static final CNDISDEVICEFTV:I = 0x0

.field public static final CND_LAST:I = 0x28

.field public static final EXPCURRENTPLAYER:I = 0x0

.field public static final EXPL2CP:I = 0x5

.field public static final EXPL2PN:I = 0xb

.field public static final EXPLEFTSTICKXCP:I = 0x1

.field public static final EXPLEFTSTICKXPN:I = 0x7

.field public static final EXPLEFTSTICKYCP:I = 0x2

.field public static final EXPLEFTSTICKYPN:I = 0x8

.field public static final EXPR2CP:I = 0x6

.field public static final EXPR2PN:I = 0xc

.field public static final EXPRIGHTSTICKXCP:I = 0x3

.field public static final EXPRIGHTSTICKXPN:I = 0x9

.field public static final EXPRIGHTSTICKYCP:I = 0x4

.field public static final EXPRIGHTSTICKYPN:I = 0xa


# instance fields
.field private expRet:LExpressions/CValue;

.field private lastButtonPress:I

.field private lastButtonReleased:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 61
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    .line 62
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LExtensions/CRunFIRETV;->expRet:LExpressions/CValue;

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

    const/4 p0, -0x2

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

    const/4 p0, -0x2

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

    .line 121
    invoke-static {p1}, LExtensions/CRunFIRETV;->getControllerPlayerNum(Landroid/view/KeyEvent;)I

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

    .line 126
    invoke-static {p1}, LExtensions/CRunFIRETV;->getControllerPlayerNum(Landroid/view/KeyEvent;)I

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

    .line 131
    invoke-static {p0}, LExtensions/CRunFIRETV;->getControllerPlayerNum(Landroid/view/MotionEvent;)I

    move-result p0

    return p0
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

.method public getNumberOfConditions()I
    .locals 1

    const/16 v0, 0x28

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

    const/4 p1, 0x0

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

    const/4 p1, 0x0

    return p1
.end method
