.class public LRuntime/ControlView;
.super Landroid/view/ViewGroup;
.source "ControlView.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LRuntime/ControlView$LayoutParams;
    }
.end annotation


# instance fields
.field app:LApplication/CRunApp;


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 32
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {p0, v0}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 34
    iput-object p1, p0, LRuntime/ControlView;->app:LApplication/CRunApp;

    const/4 p1, 0x1

    .line 36
    invoke-virtual {p0, p1}, LRuntime/ControlView;->setClipChildren(Z)V

    .line 37
    invoke-virtual {p0, p1}, LRuntime/ControlView;->setClipToPadding(Z)V

    const/4 p1, 0x0

    .line 38
    invoke-virtual {p0, p1}, LRuntime/ControlView;->setBackgroundColor(I)V

    const/high16 p1, 0x20000

    .line 39
    invoke-virtual {p0, p1}, LRuntime/ControlView;->setDescendantFocusability(I)V

    return-void
.end method


# virtual methods
.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "p"
        }
    .end annotation

    .line 126
    instance-of p1, p1, LRuntime/ControlView$LayoutParams;

    return p1
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 3

    .line 90
    new-instance v0, LRuntime/ControlView$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v1, v2, v2}, LRuntime/ControlView$LayoutParams;-><init>(IIII)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "p"
        }
    .end annotation

    .line 132
    new-instance v0, LRuntime/ControlView$LayoutParams;

    invoke-direct {v0, p1}, LRuntime/ControlView$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "hasFocus"
        }
    .end annotation

    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "v",
            "keyCode",
            "event"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "changed",
            "l",
            "t",
            "r",
            "b"
        }
    .end annotation

    .line 97
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->scaleX:F

    .line 98
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p2, p2, LRuntime/MMFRuntime;->scaleY:F

    .line 100
    invoke-virtual {p0}, LRuntime/ControlView;->getChildCount()I

    move-result p3

    const/4 p4, 0x0

    :goto_0
    if-ge p4, p3, :cond_1

    .line 104
    invoke-virtual {p0, p4}, LRuntime/ControlView;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 106
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    goto :goto_1

    .line 110
    :cond_0
    invoke-virtual {p5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, LRuntime/ControlView$LayoutParams;

    .line 112
    iget v1, v0, LRuntime/ControlView$LayoutParams;->x:I

    int-to-float v1, v1

    mul-float v1, v1, p1

    float-to-int v1, v1

    .line 113
    iget v0, v0, LRuntime/ControlView$LayoutParams;->y:I

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int v0, v0

    .line 115
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    .line 116
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    add-int/2addr v2, v1

    add-int/2addr v3, v0

    .line 118
    invoke-virtual {p5, v1, v0, v2, v3}, Landroid/view/View;->layout(IIII)V

    :goto_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "widthMeasureSpec",
            "heightMeasureSpec"
        }
    .end annotation

    .line 46
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    .line 47
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleY:F

    .line 49
    invoke-virtual {p0}, LRuntime/ControlView;->getChildCount()I

    move-result v2

    .line 51
    invoke-virtual {p0}, LRuntime/ControlView;->getSuggestedMinimumHeight()I

    move-result v3

    .line 52
    invoke-virtual {p0}, LRuntime/ControlView;->getSuggestedMinimumWidth()I

    move-result v4

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_3

    .line 56
    invoke-virtual {p0, v5}, LRuntime/ControlView;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 58
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    const/16 v8, 0x8

    if-ne v7, v8, :cond_0

    goto :goto_1

    .line 62
    :cond_0
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, LRuntime/ControlView$LayoutParams;

    .line 64
    iget v8, v7, LRuntime/ControlView$LayoutParams;->width:I

    int-to-float v8, v8

    mul-float v8, v8, v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 65
    iget v9, v7, LRuntime/ControlView$LayoutParams;->height:I

    int-to-float v9, v9

    mul-float v9, v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    .line 67
    invoke-static {v8, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    .line 68
    invoke-static {v9, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    .line 67
    invoke-virtual {v6, v11, v10}, Landroid/view/View;->measure(II)V

    .line 70
    iget v6, v7, LRuntime/ControlView$LayoutParams;->x:I

    int-to-float v6, v6

    mul-float v6, v6, v0

    float-to-int v6, v6

    .line 71
    iget v7, v7, LRuntime/ControlView$LayoutParams;->y:I

    int-to-float v7, v7

    mul-float v7, v7, v1

    float-to-int v7, v7

    add-int/2addr v6, v8

    if-le v6, v4, :cond_1

    move v4, v6

    :cond_1
    add-int/2addr v7, v9

    if-le v7, v3, :cond_2

    move v3, v7

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 83
    :cond_3
    iget-object v0, p0, LRuntime/ControlView;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v0, v0

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    invoke-static {v0, p1}, LRuntime/ControlView;->resolveSize(II)I

    move-result p1

    iget-object v0, p0, LRuntime/ControlView;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v0, v0

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 84
    invoke-static {v0, p2}, LRuntime/ControlView;->resolveSize(II)I

    move-result p2

    .line 83
    invoke-virtual {p0, p1, p2}, LRuntime/ControlView;->setMeasuredDimension(II)V

    return-void
.end method
