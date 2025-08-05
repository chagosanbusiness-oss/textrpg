.class LExtensions/CRunkcedit$8;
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

.field final synthetic val$filename:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/CRunkcedit;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$filename"
        }
    .end annotation

    .line 790
    iput-object p1, p0, LExtensions/CRunkcedit$8;->this$0:LExtensions/CRunkcedit;

    iput-object p2, p0, LExtensions/CRunkcedit$8;->val$filename:Ljava/lang/String;

    invoke-direct {p0}, LRuntime/PermissionsResultAction;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    return-void
.end method

.method public onGranted()V
    .locals 2

    .line 793
    iget-object v0, p0, LExtensions/CRunkcedit$8;->this$0:LExtensions/CRunkcedit;

    iget-object v1, p0, LExtensions/CRunkcedit$8;->val$filename:Ljava/lang/String;

    invoke-static {v0, v1}, LExtensions/CRunkcedit;->access$700(LExtensions/CRunkcedit;Ljava/lang/String;)V

    return-void
.end method
