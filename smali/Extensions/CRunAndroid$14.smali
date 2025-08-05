.class LExtensions/CRunAndroid$14;
.super Ljava/lang/Object;
.source "CRunAndroid.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroid;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroid;

.field final synthetic val$var:I


# direct methods
.method constructor <init>(LExtensions/CRunAndroid;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$var"
        }
    .end annotation

    .line 1049
    iput-object p1, p0, LExtensions/CRunAndroid$14;->this$0:LExtensions/CRunAndroid;

    iput p2, p0, LExtensions/CRunAndroid$14;->val$var:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1052
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    monitor-enter v0

    .line 1053
    :try_start_0
    iget v1, p0, LExtensions/CRunAndroid$14;->val$var:I

    if-eqz v1, :cond_0

    .line 1054
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->hideSystemUI(I)V

    goto :goto_0

    .line 1056
    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->showSystemUI()V

    .line 1057
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
