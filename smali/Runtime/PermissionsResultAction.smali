.class public abstract LRuntime/PermissionsResultAction;
.super Ljava/lang/Object;
.source "PermissionsResultAction.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PermissionsResultAction"


# instance fields
.field private mLooper:Landroid/os/Looper;

.field private final mPermissions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, LRuntime/PermissionsResultAction;->mPermissions:Ljava/util/Set;

    .line 19
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, LRuntime/PermissionsResultAction;->mLooper:Landroid/os/Looper;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "looper"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, LRuntime/PermissionsResultAction;->mPermissions:Ljava/util/Set;

    .line 19
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, LRuntime/PermissionsResultAction;->mLooper:Landroid/os/Looper;

    .line 35
    iput-object p1, p0, LRuntime/PermissionsResultAction;->mLooper:Landroid/os/Looper;

    return-void
.end method


# virtual methods
.method public abstract onDenied(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation
.end method

.method public abstract onGranted()V
.end method

.method protected final declared-synchronized onResult(Ljava/lang/String;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "permission",
            "result"
        }
    .end annotation

    monitor-enter p0

    if-nez p2, :cond_0

    .line 84
    :try_start_0
    sget-object p2, LRuntime/Permissions;->GRANTED:LRuntime/Permissions;

    invoke-virtual {p0, p1, p2}, LRuntime/PermissionsResultAction;->onResult(Ljava/lang/String;LRuntime/Permissions;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 86
    :cond_0
    :try_start_1
    sget-object p2, LRuntime/Permissions;->DENIED:LRuntime/Permissions;

    invoke-virtual {p0, p1, p2}, LRuntime/PermissionsResultAction;->onResult(Ljava/lang/String;LRuntime/Permissions;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected final declared-synchronized onResult(Ljava/lang/String;LRuntime/Permissions;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "permission",
            "result"
        }
    .end annotation

    monitor-enter p0

    .line 105
    :try_start_0
    iget-object v0, p0, LRuntime/PermissionsResultAction;->mPermissions:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 106
    sget-object v0, LRuntime/Permissions;->GRANTED:LRuntime/Permissions;

    const/4 v1, 0x1

    if-ne p2, v0, :cond_0

    .line 107
    iget-object p1, p0, LRuntime/PermissionsResultAction;->mPermissions:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 108
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, LRuntime/PermissionsResultAction;->mLooper:Landroid/os/Looper;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, LRuntime/PermissionsResultAction$1;

    invoke-direct {p2, p0}, LRuntime/PermissionsResultAction$1;-><init>(LRuntime/PermissionsResultAction;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    monitor-exit p0

    return v1

    .line 116
    :cond_0
    :try_start_1
    sget-object v0, LRuntime/Permissions;->DENIED:LRuntime/Permissions;

    if-ne p2, v0, :cond_1

    .line 117
    new-instance p2, Landroid/os/Handler;

    iget-object v0, p0, LRuntime/PermissionsResultAction;->mLooper:Landroid/os/Looper;

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, LRuntime/PermissionsResultAction$2;

    invoke-direct {v0, p0, p1}, LRuntime/PermissionsResultAction$2;-><init>(LRuntime/PermissionsResultAction;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    monitor-exit p0

    return v1

    .line 124
    :cond_1
    :try_start_2
    sget-object v0, LRuntime/Permissions;->NOT_FOUND:LRuntime/Permissions;

    if-ne p2, v0, :cond_3

    .line 125
    invoke-virtual {p0, p1}, LRuntime/PermissionsResultAction;->shouldIgnorePermissionNotFound(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 126
    iget-object p1, p0, LRuntime/PermissionsResultAction;->mPermissions:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 127
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, LRuntime/PermissionsResultAction;->mLooper:Landroid/os/Looper;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, LRuntime/PermissionsResultAction$3;

    invoke-direct {p2, p0}, LRuntime/PermissionsResultAction$3;-><init>(LRuntime/PermissionsResultAction;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 133
    monitor-exit p0

    return v1

    .line 136
    :cond_2
    :try_start_3
    new-instance p2, Landroid/os/Handler;

    iget-object v0, p0, LRuntime/PermissionsResultAction;->mLooper:Landroid/os/Looper;

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, LRuntime/PermissionsResultAction$4;

    invoke-direct {v0, p0, p1}, LRuntime/PermissionsResultAction$4;-><init>(LRuntime/PermissionsResultAction;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 142
    monitor-exit p0

    return v1

    :cond_3
    const/4 p1, 0x0

    .line 145
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected final declared-synchronized registerPermissions([Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "perms"
        }
    .end annotation

    monitor-enter p0

    .line 158
    :try_start_0
    iget-object v0, p0, LRuntime/PermissionsResultAction;->mPermissions:Ljava/util/Set;

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized shouldIgnorePermissionNotFound(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    monitor-enter p0

    .line 76
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Permission not found: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    .line 77
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
