.class public LRuntime/CTouchManagerAPI5;
.super LRuntime/CTouchManager;
.source "CTouchManagerAPI5.java"


# instance fields
.field nSizeCount:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, LRuntime/CTouchManager;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, LRuntime/CTouchManagerAPI5;->nSizeCount:I

    return-void
.end method


# virtual methods
.method public process(Landroid/view/MotionEvent;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 32
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 33
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 34
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    const/4 v5, 0x2

    if-eq v2, v5, :cond_1

    const/4 v5, 0x3

    if-eq v2, v5, :cond_0

    const/4 v5, 0x5

    if-eq v2, v5, :cond_3

    const/4 p1, 0x6

    if-eq v2, p1, :cond_2

    goto :goto_2

    :cond_0
    const/4 p1, -0x1

    .line 59
    invoke-virtual {p0, p1}, LRuntime/CTouchManagerAPI5;->endTouch(I)V

    goto :goto_1

    .line 46
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    :goto_0
    if-ge v3, v0, :cond_4

    .line 48
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    invoke-virtual {p0, v1, v2, v5}, LRuntime/CTouchManagerAPI5;->touchMoved(IFF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 55
    :cond_2
    invoke-virtual {p0, v1}, LRuntime/CTouchManagerAPI5;->endTouch(I)V

    goto :goto_1

    .line 40
    :cond_3
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-virtual {p0, v1, v2, p1}, LRuntime/CTouchManagerAPI5;->newTouch(IFF)V

    :cond_4
    :goto_1
    const/4 v3, 0x1

    :goto_2
    return v3
.end method
