.class public LRunLoop/TimerEvents;
.super Ljava/lang/Object;
.source "TimerEvents.java"


# static fields
.field public static final TIMEREVENTTYPE_ONESHOT:I = 0x0

.field public static final TIMEREVENTTYPE_REPEAT:I = 0x1


# instance fields
.field public bDelete:Z

.field public index:I

.field public loops:I

.field public name:Ljava/lang/String;

.field public next:LRunLoop/TimerEvents;

.field public timer:J

.field public timerNext:J

.field public timerPosition:J

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, LRunLoop/TimerEvents;->next:LRunLoop/TimerEvents;

    const/4 v1, 0x0

    .line 31
    iput v1, p0, LRunLoop/TimerEvents;->type:I

    .line 32
    iput-object v0, p0, LRunLoop/TimerEvents;->name:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 33
    iput-wide v2, p0, LRunLoop/TimerEvents;->timer:J

    .line 34
    iput-wide v2, p0, LRunLoop/TimerEvents;->timerNext:J

    .line 35
    iput-wide v2, p0, LRunLoop/TimerEvents;->timerPosition:J

    .line 36
    iput v1, p0, LRunLoop/TimerEvents;->loops:I

    .line 37
    iput v1, p0, LRunLoop/TimerEvents;->index:I

    .line 38
    iput-boolean v1, p0, LRunLoop/TimerEvents;->bDelete:Z

    return-void
.end method
