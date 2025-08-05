.class LExtensions/CRunkcedit$4;
.super Ljava/lang/Object;
.source "CRunkcedit.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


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

    .line 418
    iput-object p1, p0, LExtensions/CRunkcedit$4;->this$0:LExtensions/CRunkcedit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2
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

    .line 421
    iget-object v0, p0, LExtensions/CRunkcedit$4;->this$0:LExtensions/CRunkcedit;

    invoke-static {v0}, LExtensions/CRunkcedit;->access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;

    move-result-object v0

    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 423
    iget-object p2, p0, LExtensions/CRunkcedit$4;->this$0:LExtensions/CRunkcedit;

    invoke-static {p2, v0}, LExtensions/CRunkcedit;->access$402(LExtensions/CRunkcedit;Z)Z

    .line 424
    iget-object p2, p0, LExtensions/CRunkcedit$4;->this$0:LExtensions/CRunkcedit;

    move-object v0, p1

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v0

    invoke-static {p2, v0}, LExtensions/CRunkcedit;->access$302(LExtensions/CRunkcedit;I)I

    .line 425
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p1, v1}, LRuntime/MMFRuntime;->HideKeyboard(Landroid/view/View;Z)V

    goto :goto_0

    .line 427
    :cond_0
    iget-object p2, p0, LExtensions/CRunkcedit$4;->this$0:LExtensions/CRunkcedit;

    invoke-static {p2, v1}, LExtensions/CRunkcedit;->access$402(LExtensions/CRunkcedit;Z)Z

    .line 428
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p1, v0}, LRuntime/MMFRuntime;->HideKeyboard(Landroid/view/View;Z)V

    .line 429
    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    :cond_1
    :goto_0
    return-void
.end method
