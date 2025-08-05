.class LExtensions/CRunAndroidPlus$8;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroidPlus;->actLandscape(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroidPlus;

.field final synthetic val$flg:I


# direct methods
.method constructor <init>(LExtensions/CRunAndroidPlus;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$flg"
        }
    .end annotation

    .line 1486
    iput-object p1, p0, LExtensions/CRunAndroidPlus$8;->this$0:LExtensions/CRunAndroidPlus;

    iput p2, p0, LExtensions/CRunAndroidPlus$8;->val$flg:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1490
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    monitor-enter v0

    const/4 v1, 0x1

    .line 1491
    :try_start_0
    sput-boolean v1, LRuntime/MMFRuntime;->isShortOut:Z

    .line 1492
    iget v1, p0, LExtensions/CRunAndroidPlus$8;->val$flg:I

    if-eqz v1, :cond_0

    .line 1493
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->setRequestedOrientation(I)V

    goto :goto_0

    .line 1495
    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->setRequestedOrientation(I)V

    .line 1496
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
