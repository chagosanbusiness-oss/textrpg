.class LExtensions/CRunkcedit$5;
.super Ljava/lang/Object;
.source "CRunkcedit.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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
.method constructor <init>(LExtensions/CRunkcedit;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 435
    iput-object p1, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "v",
            "actionId",
            "event"
        }
    .end annotation

    .line 438
    iget-object p3, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    invoke-static {p3}, LExtensions/CRunkcedit;->access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;

    move-result-object p3

    if-ne p1, p3, :cond_2

    const/4 p1, 0x6

    if-eq p2, p1, :cond_0

    const/4 p1, 0x4

    if-eq p2, p1, :cond_0

    const/4 p1, 0x3

    if-eq p2, p1, :cond_0

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    const/4 p1, 0x5

    if-ne p2, p1, :cond_2

    .line 443
    :cond_0
    iget-object p1, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    invoke-static {p1}, LExtensions/CRunkcedit;->access$400(LExtensions/CRunkcedit;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 444
    iget-object p1, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    const/4 p2, 0x1

    invoke-static {p1, p2}, LExtensions/CRunkcedit;->access$502(LExtensions/CRunkcedit;Z)Z

    .line 446
    :cond_1
    iget-object p1, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    const/16 p2, 0x42

    invoke-static {p1, p2}, LExtensions/CRunkcedit;->access$002(LExtensions/CRunkcedit;I)I

    .line 447
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p2, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    invoke-static {p2}, LExtensions/CRunkcedit;->access$000(LExtensions/CRunkcedit;)I

    move-result p2

    invoke-virtual {p1, p2}, LApplication/CRunApp;->keyDown(I)V

    .line 448
    iget-object p1, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    invoke-static {p1}, LExtensions/CRunkcedit;->access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;

    move-result-object p1

    iget-object p2, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    invoke-static {p2}, LExtensions/CRunkcedit;->access$100(LExtensions/CRunkcedit;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 v0, 0x4b

    invoke-virtual {p1, p2, v0, v1}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 449
    iget-object p1, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    iget-object p1, p1, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_2

    .line 450
    iget-object p1, p0, LExtensions/CRunkcedit$5;->this$0:LExtensions/CRunkcedit;

    iget-object p1, p1, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
