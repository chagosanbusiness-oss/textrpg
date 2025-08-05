.class LExtensions/CRunkcedit$9;
.super LRuntime/PermissionsResultAction;
.source "CRunkcedit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkcedit;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunkcedit;

.field final synthetic val$field:Landroid/widget/EditText;

.field final synthetic val$savename:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/CRunkcedit;Ljava/lang/String;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$savename",
            "val$field"
        }
    .end annotation

    .line 821
    iput-object p1, p0, LExtensions/CRunkcedit$9;->this$0:LExtensions/CRunkcedit;

    iput-object p2, p0, LExtensions/CRunkcedit$9;->val$savename:Ljava/lang/String;

    iput-object p3, p0, LExtensions/CRunkcedit$9;->val$field:Landroid/widget/EditText;

    invoke-direct {p0}, LRuntime/PermissionsResultAction;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    .line 829
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-le p1, v0, :cond_0

    .line 830
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, p0, LExtensions/CRunkcedit$9;->val$savename:Ljava/lang/String;

    iget-object v1, p0, LExtensions/CRunkcedit$9;->val$field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, LServices/CServices;->saveFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onGranted()V
    .locals 3

    .line 824
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, p0, LExtensions/CRunkcedit$9;->val$savename:Ljava/lang/String;

    iget-object v2, p0, LExtensions/CRunkcedit$9;->val$field:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, LServices/CServices;->saveFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
