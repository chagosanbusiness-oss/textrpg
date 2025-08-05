.class public abstract LEvents/CEvent;
.super Ljava/lang/Object;
.source "CEvent.java"


# static fields
.field public static final EVFLAG2_NOT:B = 0x1t

.field public static final EVFLAGS_ALWAYS:B = 0x20t

.field public static final EVFLAGS_BAD:B = 0x40t

.field public static final EVFLAGS_BADOBJECT:B = -0x80t

.field public static final EVFLAGS_DEFAULT:B = 0x4t

.field public static final EVFLAGS_DEFAULTMASK:B = 0x3dt

.field public static final EVFLAGS_DONE:B = 0x2t

.field public static final EVFLAGS_DONEBEFOREFADEIN:B = 0x8t

.field public static final EVFLAGS_NOTDONEINSTART:B = 0x10t

.field public static final EVFLAGS_REPEAT:B = 0x1t


# instance fields
.field public evtCode:I

.field public evtDefType:B

.field public evtFlags:B

.field public evtFlags2:B

.field public evtNParams:B

.field public evtOi:S

.field public evtOiList:S

.field public evtParams:[LParams/CParam;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, LEvents/CEvent;->evtParams:[LParams/CParam;

    return-void
.end method
