.class public LExtensions/CRunMultipleTouch$MultiTouch;
.super Ljava/lang/Object;
.source "CRunMultipleTouch.java"

# interfaces
.implements LRuntime/ITouchAware;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunMultipleTouch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MultiTouch"
.end annotation


# instance fields
.field public lastEndTouch:I

.field public lastNewTouch:I

.field public lastNewTouchId:I

.field public lastTouch:I

.field public objects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LExtensions/CRunMultipleTouch;",
            ">;"
        }
    .end annotation
.end field

.field public touchCount:I

.field public touches:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LExtensions/CRunMultipleTouchItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    const/4 v0, -0x1

    .line 54
    iput v0, p0, LExtensions/CRunMultipleTouch$MultiTouch;->lastTouch:I

    iput v0, p0, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouch:I

    iput v0, p0, LExtensions/CRunMultipleTouch$MultiTouch;->lastEndTouch:I

    const/4 v1, 0x0

    iput v1, p0, LExtensions/CRunMultipleTouch$MultiTouch;->touchCount:I

    iput v0, p0, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouchId:I

    .line 56
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LExtensions/CRunMultipleTouch$MultiTouch;->objects:Ljava/util/Set;

    .line 60
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    invoke-virtual {v0, p0}, LRuntime/CTouchManager;->addTouchAware(LRuntime/ITouchAware;)V

    return-void
.end method


# virtual methods
.method public endTouch(I)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 199
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    monitor-enter v0

    .line 202
    :try_start_0
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 205
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunMultipleTouchItem;

    .line 206
    sget-object v3, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v3, v3, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 208
    iget-boolean v4, v2, LExtensions/CRunMultipleTouchItem;->free:Z

    if-nez v4, :cond_0

    iget v4, v2, LExtensions/CRunMultipleTouchItem;->id:I

    const/4 v5, -0x1

    if-eq v4, p1, :cond_1

    if-ne p1, v5, :cond_0

    .line 210
    :cond_1
    sget-object v4, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v6, v4, LExtensions/CRunMultipleTouch$MultiTouch;->touchCount:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v4, LExtensions/CRunMultipleTouch$MultiTouch;->touchCount:I

    .line 212
    sget-object v4, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    sget-object v6, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iput v3, v6, LExtensions/CRunMultipleTouch$MultiTouch;->lastEndTouch:I

    iput v3, v4, LExtensions/CRunMultipleTouch$MultiTouch;->lastTouch:I

    .line 215
    sget-object v3, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v3, v3, LExtensions/CRunMultipleTouch$MultiTouch;->objects:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 217
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LExtensions/CRunMultipleTouch;

    .line 219
    iget v6, v4, LExtensions/CRunMultipleTouch;->pitch1:I

    if-ne p1, v6, :cond_2

    .line 220
    iput v5, v4, LExtensions/CRunMultipleTouch;->pitch1:I

    goto :goto_1

    .line 221
    :cond_2
    iget v6, v4, LExtensions/CRunMultipleTouch;->pitch2:I

    if-ne p1, v6, :cond_3

    .line 222
    iput v5, v4, LExtensions/CRunMultipleTouch;->pitch2:I

    .line 224
    :cond_3
    :goto_1
    iget v6, v4, LExtensions/CRunMultipleTouch;->flags:I

    and-int/2addr v6, v7

    if-eqz v6, :cond_5

    iget-boolean v6, v4, LExtensions/CRunMultipleTouch;->touchRecord:Z

    if-ne v6, v7, :cond_5

    .line 226
    iget v6, v2, LExtensions/CRunMultipleTouchItem;->x:F

    iget v8, v4, LExtensions/CRunMultipleTouch;->touchXPrevious:F

    cmpl-float v6, v6, v8

    if-nez v6, :cond_4

    iget v6, v2, LExtensions/CRunMultipleTouchItem;->y:F

    iget v8, v4, LExtensions/CRunMultipleTouch;->touchYPrevious:F

    cmpl-float v6, v6, v8

    if-eqz v6, :cond_5

    .line 228
    :cond_4
    iget-object v6, v4, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    iget-object v8, v4, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v8}, LServices/CArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v7

    invoke-virtual {v6, v8}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LServices/CArrayList;

    iget v8, v2, LExtensions/CRunMultipleTouchItem;->x:F

    iget-object v9, v4, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v9, v9, LObjects/CExtension;->hoX:I

    int-to-float v9, v9

    sub-float/2addr v8, v9

    float-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    .line 229
    iget-object v6, v4, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    iget-object v8, v4, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v8}, LServices/CArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v7

    invoke-virtual {v6, v8}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LServices/CArrayList;

    iget v8, v2, LExtensions/CRunMultipleTouchItem;->y:F

    iget-object v9, v4, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v9, v9, LObjects/CExtension;->hoY:I

    int-to-float v9, v9

    sub-float/2addr v8, v9

    float-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    .line 232
    :cond_5
    iget-object v6, v4, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {v6}, LObjects/CExtension;->getEventCount()I

    move-result v6

    iput v6, v4, LExtensions/CRunMultipleTouch;->endTouchCount:I

    .line 233
    iget-object v6, v4, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, LObjects/CExtension;->generateEvent(II)V

    .line 234
    iget-object v4, v4, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    const/4 v6, 0x3

    invoke-virtual {v4, v6, v8}, LObjects/CExtension;->generateEvent(II)V

    goto/16 :goto_0

    .line 242
    :cond_6
    iput-boolean v7, v2, LExtensions/CRunMultipleTouchItem;->free:Z

    if-eq p1, v5, :cond_0

    .line 247
    :cond_7
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public newTouch(IFF)V
    .locals 8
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

    .line 68
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    monitor-enter v0

    const/4 v1, 0x0

    .line 73
    :try_start_0
    sget-object v2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v2, v2, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    .line 75
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/CRunMultipleTouchItem;

    .line 76
    sget-object v3, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v3, v3, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 78
    iget-boolean v6, v1, LExtensions/CRunMultipleTouchItem;->free:Z

    if-eqz v6, :cond_0

    .line 80
    iput p1, v1, LExtensions/CRunMultipleTouchItem;->id:I

    .line 81
    iput-boolean v5, v1, LExtensions/CRunMultipleTouchItem;->free:Z

    .line 83
    iput p2, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iput p2, v1, LExtensions/CRunMultipleTouchItem;->dragX:F

    iput p2, v1, LExtensions/CRunMultipleTouchItem;->startX:F

    .line 84
    iput p3, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iput p3, v1, LExtensions/CRunMultipleTouchItem;->dragY:F

    iput p3, v1, LExtensions/CRunMultipleTouchItem;->startY:F

    .line 86
    sget-object v2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    sget-object v6, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iput v3, v6, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouch:I

    iput v3, v2, LExtensions/CRunMultipleTouch$MultiTouch;->lastTouch:I

    .line 87
    sget-object v2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iput p1, v2, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouchId:I

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_2

    .line 96
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    sget-object v2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    sget-object v3, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v3, v3, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    iput v3, v2, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouch:I

    iput v3, v1, LExtensions/CRunMultipleTouch$MultiTouch;->lastTouch:I

    .line 98
    new-instance v1, LExtensions/CRunMultipleTouchItem;

    invoke-direct {v1, p1, p2, p3}, LExtensions/CRunMultipleTouchItem;-><init>(IFF)V

    .line 99
    sget-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object p2, p2, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    :cond_2
    if-eqz v2, :cond_3

    .line 104
    sget-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget p3, p2, LExtensions/CRunMultipleTouch$MultiTouch;->touchCount:I

    add-int/2addr p3, v4

    iput p3, p2, LExtensions/CRunMultipleTouch$MultiTouch;->touchCount:I

    .line 106
    :cond_3
    sget-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object p2, p2, LExtensions/CRunMultipleTouch$MultiTouch;->objects:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_8

    .line 108
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, LExtensions/CRunMultipleTouch;

    .line 109
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {v2}, LObjects/CExtension;->getEventCount()I

    move-result v2

    iput v2, p3, LExtensions/CRunMultipleTouch;->newTouchCount:I

    .line 111
    iget v2, p3, LExtensions/CRunMultipleTouch;->pitch1:I

    if-gez v2, :cond_4

    .line 113
    iput p1, p3, LExtensions/CRunMultipleTouch;->pitch1:I

    goto :goto_2

    .line 115
    :cond_4
    iget v2, p3, LExtensions/CRunMultipleTouch;->pitch2:I

    if-gez v2, :cond_5

    .line 117
    iput p1, p3, LExtensions/CRunMultipleTouch;->pitch2:I

    .line 118
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    const/16 v3, 0x8

    invoke-virtual {v2, v3, v5}, LObjects/CExtension;->generateEvent(II)V

    .line 119
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {v2}, LObjects/CExtension;->getEventCount()I

    move-result v2

    iput v2, p3, LExtensions/CRunMultipleTouch;->newPitchCount:I

    .line 120
    invoke-static {p3}, LExtensions/CRunMultipleTouch;->access$000(LExtensions/CRunMultipleTouch;)I

    move-result v2

    iput v2, p3, LExtensions/CRunMultipleTouch;->pitchDistance:I

    goto :goto_2

    :cond_5
    const/4 v2, -0x1

    .line 124
    iput v2, p3, LExtensions/CRunMultipleTouch;->pitch1:I

    .line 125
    iput v2, p3, LExtensions/CRunMultipleTouch;->pitch2:I

    .line 128
    :goto_2
    iget v2, p3, LExtensions/CRunMultipleTouch;->flags:I

    and-int/2addr v2, v4

    if-eqz v2, :cond_7

    .line 130
    iget v2, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iget-object v3, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v3, v3, LObjects/CExtension;->hoX:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_7

    iget v2, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iget-object v3, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v3, v3, LObjects/CExtension;->hoX:I

    iget v6, p3, LExtensions/CRunMultipleTouch;->width:I

    add-int/2addr v3, v6

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_7

    iget v2, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iget-object v3, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v3, v3, LObjects/CExtension;->hoY:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_7

    iget v2, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iget-object v3, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v3, v3, LObjects/CExtension;->hoY:I

    iget v6, p3, LExtensions/CRunMultipleTouch;->height:I

    add-int/2addr v3, v6

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_7

    .line 132
    iput-boolean v4, p3, LExtensions/CRunMultipleTouch;->touchRecord:Z

    .line 133
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v2}, LServices/CArrayList;->size()I

    move-result v2

    iget v3, p3, LExtensions/CRunMultipleTouch;->depth:I

    if-lt v2, v3, :cond_6

    .line 135
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v2, v5}, LServices/CArrayList;->remove(I)Ljava/lang/Object;

    .line 137
    :cond_6
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v2}, LServices/CArrayList;->size()I

    move-result v2

    .line 138
    iget-object v3, p3, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    new-instance v6, LServices/CArrayList;

    invoke-direct {v6}, LServices/CArrayList;-><init>()V

    invoke-virtual {v3, v6}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    iget-object v3, p3, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v3, v2}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LServices/CArrayList;

    iget v6, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iget-object v7, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v7, v7, LObjects/CExtension;->hoX:I

    int-to-float v7, v7

    sub-float/2addr v6, v7

    float-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v6}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    iget-object v3, p3, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v3, v2}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LServices/CArrayList;

    iget v3, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iget-object v6, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v6, v6, LObjects/CExtension;->hoY:I

    int-to-float v6, v6

    sub-float/2addr v3, v6

    float-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    const/high16 v2, 0x4f000000

    .line 141
    iput v2, p3, LExtensions/CRunMultipleTouch;->touchYPrevious:F

    iput v2, p3, LExtensions/CRunMultipleTouch;->touchXPrevious:F

    .line 144
    :cond_7
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {v2}, LObjects/CExtension;->getEventCount()I

    move-result v2

    iput v2, p3, LExtensions/CRunMultipleTouch;->newTouchCount:I

    .line 145
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {v2, v5, v5}, LObjects/CExtension;->generateEvent(II)V

    .line 146
    iget-object v2, p3, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    const/4 v3, 0x2

    invoke-virtual {v2, v3, v5}, LObjects/CExtension;->generateEvent(II)V

    .line 147
    iget v2, v1, LExtensions/CRunMultipleTouchItem;->x:F

    float-to-int v2, v2

    iget v3, v1, LExtensions/CRunMultipleTouchItem;->y:F

    float-to-int v3, v3

    invoke-virtual {p3, v2, v3}, LExtensions/CRunMultipleTouch;->callObjectConditions(II)V

    goto/16 :goto_1

    .line 149
    :cond_8
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public touchMoved(IFF)V
    .locals 4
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

    .line 158
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 161
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/CRunMultipleTouchItem;

    .line 162
    sget-object v2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v2, v2, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 163
    sget-object v3, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iput v2, v3, LExtensions/CRunMultipleTouch$MultiTouch;->lastTouch:I

    .line 165
    iget v2, v1, LExtensions/CRunMultipleTouchItem;->id:I

    if-ne v2, p1, :cond_0

    .line 168
    iput p2, v1, LExtensions/CRunMultipleTouchItem;->dragX:F

    iput p2, v1, LExtensions/CRunMultipleTouchItem;->x:F

    .line 169
    iput p3, v1, LExtensions/CRunMultipleTouchItem;->dragY:F

    iput p3, v1, LExtensions/CRunMultipleTouchItem;->y:F

    .line 172
    sget-object p1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object p1, p1, LExtensions/CRunMultipleTouch$MultiTouch;->objects:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 174
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LExtensions/CRunMultipleTouch;

    .line 176
    iget p3, p2, LExtensions/CRunMultipleTouch;->flags:I

    const/4 v0, 0x1

    and-int/2addr p3, v0

    if-eqz p3, :cond_2

    iget-boolean p3, p2, LExtensions/CRunMultipleTouch;->touchRecord:Z

    if-ne p3, v0, :cond_2

    .line 178
    iget p3, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iget v2, p2, LExtensions/CRunMultipleTouch;->touchXPrevious:F

    cmpl-float p3, p3, v2

    if-nez p3, :cond_1

    iget p3, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iget v2, p2, LExtensions/CRunMultipleTouch;->touchYPrevious:F

    cmpl-float p3, p3, v2

    if-eqz p3, :cond_2

    .line 180
    :cond_1
    iget p3, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iput p3, p2, LExtensions/CRunMultipleTouch;->touchXPrevious:F

    .line 181
    iget p3, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iput p3, p2, LExtensions/CRunMultipleTouch;->touchYPrevious:F

    .line 182
    iget-object p3, p2, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    iget-object v2, p2, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v2}, LServices/CArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p3, v2}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, LServices/CArrayList;

    iget v2, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iget-object v3, p2, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v3, v3, LObjects/CExtension;->hoX:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p3, v2}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    iget-object p3, p2, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    iget-object v2, p2, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v2}, LServices/CArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p3, v2}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, LServices/CArrayList;

    iget v0, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iget-object v2, p2, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget v2, v2, LObjects/CExtension;->hoY:I

    int-to-float v2, v2

    sub-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    .line 186
    :cond_2
    iget-object p3, p2, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p3}, LObjects/CExtension;->getEventCount()I

    move-result p3

    iput p3, p2, LExtensions/CRunMultipleTouch;->movedTouchCount:I

    .line 187
    iget-object p2, p2, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    const/4 p3, 0x4

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_0

    :cond_3
    return-void
.end method
