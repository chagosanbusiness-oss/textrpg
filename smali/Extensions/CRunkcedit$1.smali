.class LExtensions/CRunkcedit$1;
.super Ljava/lang/Object;
.source "CRunkcedit.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunkcedit;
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

    .line 108
    iput-object p1, p0, LExtensions/CRunkcedit$1;->this$0:LExtensions/CRunkcedit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 112
    iget-object v0, p0, LExtensions/CRunkcedit$1;->this$0:LExtensions/CRunkcedit;

    invoke-static {v0}, LExtensions/CRunkcedit;->access$000(LExtensions/CRunkcedit;)I

    move-result v0

    if-lez v0, :cond_0

    .line 113
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v1, p0, LExtensions/CRunkcedit$1;->this$0:LExtensions/CRunkcedit;

    invoke-static {v1}, LExtensions/CRunkcedit;->access$000(LExtensions/CRunkcedit;)I

    move-result v1

    invoke-virtual {v0, v1}, LApplication/CRunApp;->keyUp(I)V

    .line 114
    iget-object v0, p0, LExtensions/CRunkcedit$1;->this$0:LExtensions/CRunkcedit;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LExtensions/CRunkcedit;->access$002(LExtensions/CRunkcedit;I)I

    :cond_0
    return-void
.end method
