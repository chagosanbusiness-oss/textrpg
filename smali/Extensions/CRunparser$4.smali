.class LExtensions/CRunparser$4;
.super LRuntime/PermissionsResultAction;
.source "CRunparser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunparser;->SP_appendFromFile(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunparser;

.field final synthetic val$filename:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/CRunparser;Ljava/lang/String;)V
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

    .line 671
    iput-object p1, p0, LExtensions/CRunparser$4;->this$0:LExtensions/CRunparser;

    iput-object p2, p0, LExtensions/CRunparser$4;->val$filename:Ljava/lang/String;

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
    .locals 3

    .line 674
    iget-object v0, p0, LExtensions/CRunparser$4;->this$0:LExtensions/CRunparser;

    iget-object v1, p0, LExtensions/CRunparser$4;->val$filename:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, LExtensions/CRunparser;->access$100(LExtensions/CRunparser;Ljava/lang/String;Z)V

    return-void
.end method
