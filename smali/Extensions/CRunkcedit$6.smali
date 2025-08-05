.class LExtensions/CRunkcedit$6;
.super Ljava/lang/Object;
.source "CRunkcedit.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 457
    iput-object p1, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 487
    iget-object p1, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    iget-object p1, p1, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p1, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    iget-object p1, p1, LExtensions/CRunkcedit;->view:Landroid/view/View;

    instance-of p1, p1, Landroid/widget/EditText;

    if-eqz p1, :cond_0

    .line 488
    iget-object p1, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    iget-object v0, p1, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v0

    invoke-static {p1, v0}, LExtensions/CRunkcedit;->access$302(LExtensions/CRunkcedit;I)I

    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "count",
            "after"
        }
    .end annotation

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "before",
            "count"
        }
    .end annotation

    .line 461
    iget-object p2, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-static {p2}, LExtensions/CRunkcedit;->access$400(LExtensions/CRunkcedit;)Z

    move-result p2

    const/4 p3, 0x1

    if-eqz p2, :cond_0

    .line 462
    iget-object p2, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-static {p2, p3}, LExtensions/CRunkcedit;->access$502(LExtensions/CRunkcedit;Z)Z

    .line 463
    :cond_0
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p2, p2, LRuntime/MMFRuntime;->keyBoardOn:Z

    if-eqz p2, :cond_5

    .line 464
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    iget-object p4, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-static {p4}, LExtensions/CRunkcedit;->access$600(LExtensions/CRunkcedit;)I

    move-result p4

    if-le p2, p4, :cond_4

    .line 465
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p4

    sub-int/2addr p4, p3

    invoke-virtual {p2, p4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 p3, 0x41

    const-wide/16 v0, 0x4b

    if-lt p2, p3, :cond_1

    const/16 p3, 0x5a

    if-le p2, p3, :cond_2

    :cond_1
    const/16 p3, 0x20

    if-ne p2, p3, :cond_3

    .line 467
    :cond_2
    iget-object p3, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-static {p2}, LApplication/CKeyConvert;->getJavaKey(I)I

    move-result p4

    invoke-static {p3, p4}, LExtensions/CRunkcedit;->access$002(LExtensions/CRunkcedit;I)I

    .line 468
    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p3, p3, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p4, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-static {p4}, LExtensions/CRunkcedit;->access$000(LExtensions/CRunkcedit;)I

    move-result p4

    invoke-virtual {p3, p4}, LApplication/CRunApp;->keyDown(I)V

    .line 469
    iget-object p3, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    iget-object p3, p3, LExtensions/CRunkcedit;->view:Landroid/view/View;

    iget-object p4, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-static {p4}, LExtensions/CRunkcedit;->access$100(LExtensions/CRunkcedit;)Ljava/lang/Runnable;

    move-result-object p4

    invoke-virtual {p3, p4, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 471
    :cond_3
    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p3, p3, LRuntime/MMFRuntime;->keyBoardOn:Z

    if-eqz p3, :cond_4

    const/16 p3, 0xa

    if-ne p2, p3, :cond_4

    .line 472
    iget-object p2, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    const/16 p3, 0x42

    invoke-static {p2, p3}, LExtensions/CRunkcedit;->access$002(LExtensions/CRunkcedit;I)I

    .line 473
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p2, p2, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p3, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-static {p3}, LExtensions/CRunkcedit;->access$000(LExtensions/CRunkcedit;)I

    move-result p3

    invoke-virtual {p2, p3}, LApplication/CRunApp;->keyDown(I)V

    .line 474
    iget-object p2, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    iget-object p2, p2, LExtensions/CRunkcedit;->view:Landroid/view/View;

    iget-object p3, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-static {p3}, LExtensions/CRunkcedit;->access$100(LExtensions/CRunkcedit;)Ljava/lang/Runnable;

    move-result-object p3

    invoke-virtual {p2, p3, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 478
    :cond_4
    iget-object p2, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-static {p2, p1}, LExtensions/CRunkcedit;->access$602(LExtensions/CRunkcedit;I)I

    .line 479
    iget-object p1, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    iget-object p1, p1, LExtensions/CRunkcedit;->view:Landroid/view/View;

    instance-of p1, p1, Landroid/widget/EditText;

    if-eqz p1, :cond_5

    .line 480
    iget-object p1, p0, LExtensions/CRunkcedit$6;->this$0:LExtensions/CRunkcedit;

    iget-object p2, p1, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast p2, Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p2

    invoke-static {p1, p2}, LExtensions/CRunkcedit;->access$302(LExtensions/CRunkcedit;I)I

    :cond_5
    return-void
.end method
