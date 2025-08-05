.class LExtensions/CRunAndroidPlus$17;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroidPlus;->actActionBarTitle(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroidPlus;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/CRunAndroidPlus;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$title"
        }
    .end annotation

    .line 1665
    iput-object p1, p0, LExtensions/CRunAndroidPlus$17;->this$0:LExtensions/CRunAndroidPlus;

    iput-object p2, p0, LExtensions/CRunAndroidPlus$17;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1669
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    monitor-enter v0

    .line 1670
    :try_start_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, p0, LExtensions/CRunAndroidPlus$17;->val$title:Ljava/lang/String;

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->setActionBarTitle(Ljava/lang/String;)V

    .line 1671
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
