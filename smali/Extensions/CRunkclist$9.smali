.class LExtensions/CRunkclist$9;
.super LRuntime/PermissionsResultAction;
.source "CRunkclist.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkclist;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunkclist;

.field final synthetic val$savefile:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/CRunkclist;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$savefile"
        }
    .end annotation

    .line 871
    iput-object p1, p0, LExtensions/CRunkclist$9;->this$0:LExtensions/CRunkclist;

    iput-object p2, p0, LExtensions/CRunkclist$9;->val$savefile:Ljava/lang/String;

    invoke-direct {p0}, LRuntime/PermissionsResultAction;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    .line 879
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-le p1, v0, :cond_0

    .line 880
    iget-object p1, p0, LExtensions/CRunkclist$9;->this$0:LExtensions/CRunkclist;

    iget-object v0, p0, LExtensions/CRunkclist$9;->val$savefile:Ljava/lang/String;

    invoke-static {p1, v0}, LExtensions/CRunkclist;->access$500(LExtensions/CRunkclist;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onGranted()V
    .locals 2

    .line 874
    iget-object v0, p0, LExtensions/CRunkclist$9;->this$0:LExtensions/CRunkclist;

    iget-object v1, p0, LExtensions/CRunkclist$9;->val$savefile:Ljava/lang/String;

    invoke-static {v0, v1}, LExtensions/CRunkclist;->access$500(LExtensions/CRunkclist;Ljava/lang/String;)V

    return-void
.end method
