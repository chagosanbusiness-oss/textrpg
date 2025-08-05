.class public LExtensions/KeyboardHeight;
.super Landroid/widget/PopupWindow;
.source "KeyboardHeight.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/KeyboardHeight$HeightListener;
    }
.end annotation


# instance fields
.field private heightMax:I

.field private listener:LExtensions/KeyboardHeight$HeightListener;

.field private mActivity:Landroid/app/Activity;

.field private parentView:Landroid/view/View;

.field private rootView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 27
    iput-object p1, p0, LExtensions/KeyboardHeight;->mActivity:Landroid/app/Activity;

    .line 30
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, LExtensions/KeyboardHeight;->rootView:Landroid/view/View;

    .line 31
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/WindowManager$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    iget-object v0, p0, LExtensions/KeyboardHeight;->rootView:Landroid/view/View;

    invoke-virtual {p0, v0}, LExtensions/KeyboardHeight;->setContentView(Landroid/view/View;)V

    const/16 v0, 0x15

    .line 35
    invoke-virtual {p0, v0}, LExtensions/KeyboardHeight;->setSoftInputMode(I)V

    const/4 v0, 0x1

    .line 36
    invoke-virtual {p0, v0}, LExtensions/KeyboardHeight;->setInputMethodMode(I)V

    const v0, 0x1020002

    .line 38
    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, LExtensions/KeyboardHeight;->parentView:Landroid/view/View;

    .line 40
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p1}, LExtensions/KeyboardHeight;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 43
    invoke-virtual {p0, v0}, LExtensions/KeyboardHeight;->setWidth(I)V

    .line 44
    invoke-virtual {p0, v2}, LExtensions/KeyboardHeight;->setHeight(I)V

    .line 47
    iget-object p1, p0, LExtensions/KeyboardHeight;->rootView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, LExtensions/KeyboardHeight$1;

    invoke-direct {v0, p0}, LExtensions/KeyboardHeight$1;-><init>(LExtensions/KeyboardHeight;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private getScreenOrientation()I
    .locals 1

    .line 87
    iget-object v0, p0, LExtensions/KeyboardHeight;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    return v0
.end method


# virtual methods
.method public handleGlobalLayout()V
    .locals 4

    .line 68
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 69
    iget-object v1, p0, LExtensions/KeyboardHeight;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 71
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 72
    iget-object v2, p0, LExtensions/KeyboardHeight;->rootView:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 74
    invoke-direct {p0}, LExtensions/KeyboardHeight;->getScreenOrientation()I

    move-result v2

    .line 75
    iget v0, v0, Landroid/graphics/Point;->y:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v1

    .line 77
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Size: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "MMFRuntime"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    iget-object v1, p0, LExtensions/KeyboardHeight;->listener:LExtensions/KeyboardHeight$HeightListener;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    int-to-float v1, v0

    .line 80
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->scaleY:F

    div-float/2addr v1, v3

    float-to-int v1, v1

    .line 81
    iget-object v3, p0, LExtensions/KeyboardHeight;->listener:LExtensions/KeyboardHeight$HeightListener;

    invoke-interface {v3, v0, v1, v2}, LExtensions/KeyboardHeight$HeightListener;->onHeightChanged(III)V

    :cond_0
    return-void
.end method

.method public init()LExtensions/KeyboardHeight;
    .locals 2

    .line 56
    invoke-virtual {p0}, LExtensions/KeyboardHeight;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, LExtensions/KeyboardHeight;->parentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, LExtensions/KeyboardHeight;->parentView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, v1}, LExtensions/KeyboardHeight;->showAtLocation(Landroid/view/View;III)V

    :cond_0
    return-object p0
.end method

.method public setHeightListener(LExtensions/KeyboardHeight$HeightListener;)LExtensions/KeyboardHeight;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 63
    iput-object p1, p0, LExtensions/KeyboardHeight;->listener:LExtensions/KeyboardHeight$HeightListener;

    return-object p0
.end method
