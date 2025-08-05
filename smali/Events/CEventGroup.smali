.class public LEvents/CEventGroup;
.super Ljava/lang/Object;
.source "CEventGroup.java"


# static fields
.field public static final EVGFLAGS_ALWAYSCLEAN:S = 0x200s

.field public static final EVGFLAGS_BREAK:S = 0x80s

.field public static final EVGFLAGS_BREAKPOINT:S = 0x100s

.field public static final EVGFLAGS_DEFAULTMASK:S = -0x5ec0s

.field public static final EVGFLAGS_EDITORMARK:S = 0x20s

.field public static final EVGFLAGS_GROUPED:S = 0x2000s

.field public static final EVGFLAGS_HASCHILDREN:S = 0x40s

.field public static final EVGFLAGS_HASPARENT:S = -0x8000s

.field public static final EVGFLAGS_INACTIVE:S = 0x4000s

.field public static final EVGFLAGS_LIMITED:S = 0x1es

.field public static final EVGFLAGS_NOMORE:S = 0x8s

.field public static final EVGFLAGS_NOTALWAYS:S = 0x2s

.field public static final EVGFLAGS_ONCE:S = 0x1s

.field public static final EVGFLAGS_ORINGROUP:S = 0x400s

.field public static final EVGFLAGS_ORLOGICAL:S = 0x1000s

.field public static final EVGFLAGS_REPEAT:S = 0x4s

.field public static final EVGFLAGS_SHUFFLE:S = 0x10s

.field public static final EVGFLAGS_STOPINGROUP:S = 0x800s


# instance fields
.field public evgEvents:[LEvents/CEvent;

.field public evgFlags:S

.field public evgInhibit:I

.field public evgInhibitCpt:I

.field public evgLine:S

.field public evgNAct:S

.field public evgNCond:S


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    return-void
.end method

.method public static create(LApplication/CRunApp;)LEvents/CEventGroup;
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 64
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    .line 66
    iget-object v2, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAShort()S

    move-result v2

    .line 67
    new-instance v3, LEvents/CEventGroup;

    invoke-direct {v3}, LEvents/CEventGroup;-><init>()V

    .line 69
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readUnsignedByte()I

    move-result v4

    int-to-short v4, v4

    iput-short v4, v3, LEvents/CEventGroup;->evgNCond:S

    .line 70
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readUnsignedByte()I

    move-result v4

    int-to-short v4, v4

    iput-short v4, v3, LEvents/CEventGroup;->evgNAct:S

    .line 71
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readAShort()S

    move-result v4

    iput-short v4, v3, LEvents/CEventGroup;->evgFlags:S

    .line 72
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readAShort()S

    move-result v4

    iput-short v4, v3, LEvents/CEventGroup;->evgLine:S

    .line 73
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readAInt()I

    move-result v4

    iput v4, v3, LEvents/CEventGroup;->evgInhibit:I

    .line 74
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readAInt()I

    move-result v4

    iput v4, v3, LEvents/CEventGroup;->evgInhibitCpt:I

    .line 76
    iget-short v4, v3, LEvents/CEventGroup;->evgNCond:S

    iget-short v5, v3, LEvents/CEventGroup;->evgNAct:S

    add-int/2addr v4, v5

    new-array v4, v4, [LEvents/CEvent;

    iput-object v4, v3, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 80
    :goto_0
    iget-short v7, v3, LEvents/CEventGroup;->evgNCond:S

    if-ge v5, v7, :cond_0

    .line 82
    iget-object v7, v3, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    add-int/lit8 v8, v6, 0x1

    invoke-static {p0}, LConditions/CCnd;->create(LApplication/CRunApp;)LConditions/CCnd;

    move-result-object v9

    aput-object v9, v7, v6

    add-int/lit8 v5, v5, 0x1

    move v6, v8

    goto :goto_0

    .line 85
    :cond_0
    :goto_1
    iget-short v5, v3, LEvents/CEventGroup;->evgNAct:S

    if-ge v4, v5, :cond_1

    .line 87
    iget-object v5, v3, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    add-int/lit8 v7, v6, 0x1

    invoke-static {p0}, LActions/CAct;->create(LApplication/CRunApp;)LActions/CAct;

    move-result-object v8

    aput-object v8, v5, v6

    add-int/lit8 v4, v4, 0x1

    move v6, v7

    goto :goto_1

    .line 91
    :cond_1
    iget-object p0, p0, LApplication/CRunApp;->file:LServices/CFile;

    int-to-long v4, v2

    sub-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, LServices/CFile;->seek(J)V

    return-object v3
.end method
