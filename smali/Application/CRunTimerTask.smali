.class public LApplication/CRunTimerTask;
.super Ljava/lang/Object;
.source "CRunTimerTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public dead:Z

.field handler:Landroid/os/Handler;

.field public interval:J


# direct methods
.method public constructor <init>(Landroid/os/Handler;J)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handler",
            "interval"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, LApplication/CRunTimerTask;->dead:Z

    .line 36
    iput-object p1, p0, LApplication/CRunTimerTask;->handler:Landroid/os/Handler;

    .line 37
    iput-wide p2, p0, LApplication/CRunTimerTask;->interval:J

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 43
    monitor-enter p0

    .line 45
    :try_start_0
    iget-boolean v0, p0, LApplication/CRunTimerTask;->dead:Z

    if-eqz v0, :cond_0

    .line 46
    monitor-exit p0

    return-void

    .line 48
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 50
    sget-boolean v2, LRuntime/SurfaceView;->hasSurface:Z

    if-eqz v2, :cond_1

    .line 51
    sget-object v2, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v2}, LRuntime/SurfaceView;->makeCurrentIfNecessary()V

    .line 53
    :cond_1
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, LApplication/CRunApp;->playApplication(Z)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-eqz v2, :cond_2

    const-string v0, "Application was reported quit"

    .line 56
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 57
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->endApplication()V

    .line 58
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-boolean v3, v0, LRuntime/MMFRuntime;->askToDie:Z

    .line 59
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->isBackPressed:Z

    if-nez v0, :cond_3

    .line 60
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->finish()V

    goto :goto_0

    .line 64
    :cond_2
    iget-wide v2, p0, LApplication/CRunTimerTask;->interval:J

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, LApplication/CRunTimerTask;->schedule(J)V

    .line 65
    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public schedule(J)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "when"
        }
    .end annotation

    .line 72
    iget-object v0, p0, LApplication/CRunTimerTask;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    return-void
.end method
