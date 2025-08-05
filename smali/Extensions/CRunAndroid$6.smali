.class LExtensions/CRunAndroid$6;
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


# direct methods
.method constructor <init>(LExtensions/CRunAndroid;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 787
    iput-object p1, p0, LExtensions/CRunAndroid$6;->this$0:LExtensions/CRunAndroid;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 791
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    monitor-enter v0

    .line 792
    :try_start_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->toggleActionBar(Z)V

    .line 793
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
