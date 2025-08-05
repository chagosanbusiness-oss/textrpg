.class public abstract LRuntime/CTouchManager;
.super Ljava/lang/Object;
.source "CTouchManager.java"


# instance fields
.field protected activeTouches:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public lastTouch:I

.field protected pendingAdd:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LRuntime/ITouchAware;",
            ">;"
        }
    .end annotation
.end field

.field protected pendingRemove:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LRuntime/ITouchAware;",
            ">;"
        }
    .end annotation
.end field

.field protected touchAwareSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LRuntime/ITouchAware;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LRuntime/CTouchManager;->touchAwareSet:Ljava/util/Set;

    .line 34
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LRuntime/CTouchManager;->pendingAdd:Ljava/util/Set;

    .line 35
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LRuntime/CTouchManager;->pendingRemove:Ljava/util/Set;

    .line 37
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LRuntime/CTouchManager;->activeTouches:Ljava/util/Set;

    return-void
.end method

.method private procPending()V
    .locals 3

    .line 41
    iget-object v0, p0, LRuntime/CTouchManager;->pendingAdd:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 45
    iget-object v0, p0, LRuntime/CTouchManager;->pendingAdd:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LRuntime/ITouchAware;

    if-eqz v1, :cond_0

    .line 47
    iget-object v2, p0, LRuntime/CTouchManager;->touchAwareSet:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 49
    :cond_1
    iget-object v0, p0, LRuntime/CTouchManager;->pendingAdd:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 52
    :cond_2
    iget-object v0, p0, LRuntime/CTouchManager;->pendingRemove:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_5

    .line 56
    iget-object v0, p0, LRuntime/CTouchManager;->pendingRemove:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LRuntime/ITouchAware;

    if-eqz v1, :cond_3

    .line 58
    iget-object v2, p0, LRuntime/CTouchManager;->touchAwareSet:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 60
    :cond_4
    iget-object v0, p0, LRuntime/CTouchManager;->pendingRemove:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    :cond_5
    return-void
.end method


# virtual methods
.method public addTouchAware(LRuntime/ITouchAware;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "touchAware"
        }
    .end annotation

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Adding touch aware: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, LRuntime/CTouchManager;->pendingRemove:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 137
    iget-object v0, p0, LRuntime/CTouchManager;->pendingAdd:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected endTouch(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 111
    iget v0, p0, LRuntime/CTouchManager;->lastTouch:I

    const/4 v1, -0x1

    if-ne v0, p1, :cond_0

    .line 112
    iput v1, p0, LRuntime/CTouchManager;->lastTouch:I

    .line 114
    :cond_0
    iget-object v0, p0, LRuntime/CTouchManager;->activeTouches:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eq p1, v1, :cond_1

    return-void

    .line 117
    :cond_1
    iget-object v0, p0, LRuntime/CTouchManager;->activeTouches:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-ne p1, v1, :cond_2

    .line 120
    iget-object v0, p0, LRuntime/CTouchManager;->activeTouches:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 122
    :cond_2
    invoke-direct {p0}, LRuntime/CTouchManager;->procPending()V

    .line 126
    iget-object v0, p0, LRuntime/CTouchManager;->touchAwareSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LRuntime/ITouchAware;

    if-eqz v1, :cond_3

    .line 128
    invoke-interface {v1, p1}, LRuntime/ITouchAware;->endTouch(I)V

    goto :goto_0

    :cond_4
    return-void
.end method

.method protected newTouch(IFF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "x",
            "y"
        }
    .end annotation

    .line 66
    iget-object v0, p0, LRuntime/CTouchManager;->activeTouches:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 69
    :cond_0
    iget-object v0, p0, LRuntime/CTouchManager;->activeTouches:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 71
    iput p1, p0, LRuntime/CTouchManager;->lastTouch:I

    .line 73
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportX:I

    int-to-float v0, v0

    sub-float/2addr p2, v0

    .line 74
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportY:I

    int-to-float v0, v0

    sub-float/2addr p3, v0

    .line 76
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    div-float/2addr p2, v0

    .line 77
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    div-float/2addr p3, v0

    .line 79
    invoke-direct {p0}, LRuntime/CTouchManager;->procPending()V

    .line 83
    iget-object v0, p0, LRuntime/CTouchManager;->touchAwareSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LRuntime/ITouchAware;

    if-eqz v1, :cond_1

    .line 85
    invoke-interface {v1, p1, p2, p3}, LRuntime/ITouchAware;->newTouch(IFF)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public abstract process(Landroid/view/MotionEvent;)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation
.end method

.method public removeTouchAware(LRuntime/ITouchAware;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "touchAware"
        }
    .end annotation

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Removing touch aware: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, LRuntime/CTouchManager;->pendingAdd:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 144
    iget-object v0, p0, LRuntime/CTouchManager;->pendingRemove:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected touchMoved(IFF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "x",
            "y"
        }
    .end annotation

    .line 91
    iput p1, p0, LRuntime/CTouchManager;->lastTouch:I

    .line 93
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportX:I

    int-to-float v0, v0

    sub-float/2addr p2, v0

    .line 94
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportY:I

    int-to-float v0, v0

    sub-float/2addr p3, v0

    .line 96
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    div-float/2addr p2, v0

    .line 97
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    div-float/2addr p3, v0

    .line 99
    invoke-direct {p0}, LRuntime/CTouchManager;->procPending()V

    .line 103
    iget-object v0, p0, LRuntime/CTouchManager;->touchAwareSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LRuntime/ITouchAware;

    if-eqz v1, :cond_0

    .line 105
    invoke-interface {v1, p1, p2, p3}, LRuntime/ITouchAware;->touchMoved(IFF)V

    goto :goto_0

    :cond_1
    return-void
.end method
