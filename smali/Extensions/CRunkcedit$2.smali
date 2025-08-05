.class LExtensions/CRunkcedit$2;
.super Landroid/widget/EditText;
.source "CRunkcedit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkcedit;->createRunView(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunkcedit;


# direct methods
.method constructor <init>(LExtensions/CRunkcedit;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "context"
        }
    .end annotation

    .line 261
    iput-object p1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-direct {p0, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "event"
        }
    .end annotation

    .line 264
    iget-object v0, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {v0, p1}, LExtensions/CRunkcedit;->access$002(LExtensions/CRunkcedit;I)I

    .line 265
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {v1}, LExtensions/CRunkcedit;->access$000(LExtensions/CRunkcedit;)I

    move-result v1

    invoke-virtual {v0, v1}, LApplication/CRunApp;->keyDown(I)V

    .line 266
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->keyBoardOn:Z

    if-eqz v0, :cond_0

    .line 267
    iget-object v0, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    iget-object v0, v0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    iget-object v1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {v1}, LExtensions/CRunkcedit;->access$100(LExtensions/CRunkcedit;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    const/16 v0, 0x3d

    const/4 v1, 0x1

    if-eq p1, v0, :cond_3

    const/16 v0, 0x16

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x15

    if-ne p1, v0, :cond_2

    .line 273
    iget-object p1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-virtual {p1}, LExtensions/CRunkcedit;->focusNext()Z

    return v1

    .line 276
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 269
    :cond_3
    :goto_0
    iget-object p1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-virtual {p1}, LExtensions/CRunkcedit;->focusNext()Z

    return v1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "event"
        }
    .end annotation

    .line 289
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    .line 290
    iget-object p1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {p1}, LExtensions/CRunkcedit;->access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {p1}, LExtensions/CRunkcedit;->access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 291
    iget-object p1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {p1}, LExtensions/CRunkcedit;->access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    :cond_0
    return v1

    .line 295
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyCode",
            "event"
        }
    .end annotation

    .line 280
    iget-object v0, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {v0}, LExtensions/CRunkcedit;->access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 281
    iget-object v0, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {v0}, LExtensions/CRunkcedit;->access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    invoke-static {v0, v1}, LExtensions/CRunkcedit;->access$302(LExtensions/CRunkcedit;I)I

    .line 283
    :cond_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->keyBoardOn:Z

    if-nez v0, :cond_1

    .line 284
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v1, p0, LExtensions/CRunkcedit$2;->this$0:LExtensions/CRunkcedit;

    invoke-static {v1}, LExtensions/CRunkcedit;->access$000(LExtensions/CRunkcedit;)I

    move-result v1

    invoke-virtual {v0, v1}, LApplication/CRunApp;->keyUp(I)V

    .line 285
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
