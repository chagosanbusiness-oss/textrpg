.class public LActions/ACT_GRPDEACTIVATE;
.super LActions/CAct;
.source "ACT_GRPDEACTIVATE.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 35
    iget-object v0, p0, LActions/ACT_GRPDEACTIVATE;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_GROUPOINTER;

    .line 36
    iget-short v0, v0, LParams/PARAM_GROUPOINTER;->pointer:S

    .line 37
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v2, v2, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v2, v2, v0

    .line 38
    iget-object v2, v2, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v2, v2, v1

    .line 40
    iget-object v2, v2, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v2, v2, v1

    check-cast v2, LParams/PARAM_GROUP;

    .line 41
    iget-short v3, v2, LParams/PARAM_GROUP;->grpFlags:S

    and-int/lit8 v3, v3, 0x8

    const/4 v4, 0x1

    if-nez v3, :cond_0

    const/4 v1, 0x1

    .line 42
    :cond_0
    iget-short v3, v2, LParams/PARAM_GROUP;->grpFlags:S

    or-int/lit8 v3, v3, 0x8

    int-to-short v3, v3

    iput-short v3, v2, LParams/PARAM_GROUP;->grpFlags:S

    if-ne v1, v4, :cond_1

    .line 44
    iget-short v1, v2, LParams/PARAM_GROUP;->grpFlags:S

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_1

    .line 46
    invoke-virtual {p0, p1, v0}, LActions/ACT_GRPDEACTIVATE;->grpDeactivate(LRunLoop/CRun;I)I

    :cond_1
    return-void
.end method

.method grpDeactivate(LRunLoop/CRun;I)I
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "evg"
        }
    .end annotation

    .line 51
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v0, v0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v0, v0, p2

    .line 52
    iget-object v1, v0, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 53
    iget-object v1, v1, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/PARAM_GROUP;

    .line 55
    iget-short v1, v0, LEvents/CEventGroup;->evgFlags:S

    or-int/lit16 v1, v1, 0x4000

    int-to-short v1, v1

    iput-short v1, v0, LEvents/CEventGroup;->evgFlags:S

    const/4 v0, 0x1

    add-int/2addr p2, v0

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 62
    :goto_0
    iget-object v4, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v4, v4, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v4, v4, p2

    .line 63
    iget-object v5, v4, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v2

    .line 64
    iget v6, v5, LEvents/CEvent;->evtCode:I

    const v7, -0xa0001

    if-eq v6, v7, :cond_4

    const v7, -0x90001

    if-eq v6, v7, :cond_0

    if-ne v1, v0, :cond_5

    .line 95
    iget-short v5, v4, LEvents/CEventGroup;->evgFlags:S

    or-int/lit16 v5, v5, 0x4000

    int-to-short v5, v5

    iput-short v5, v4, LEvents/CEventGroup;->evgFlags:S

    goto :goto_2

    .line 67
    :cond_0
    iget-object v4, v5, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v4, v4, v2

    check-cast v4, LParams/PARAM_GROUP;

    .line 68
    iget-short v5, v4, LParams/PARAM_GROUP;->grpFlags:S

    and-int/lit8 v5, v5, 0x4

    if-nez v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    if-ne v1, v0, :cond_2

    .line 71
    iget-short v6, v4, LParams/PARAM_GROUP;->grpFlags:S

    or-int/lit8 v6, v6, 0x4

    int-to-short v6, v6

    iput-short v6, v4, LParams/PARAM_GROUP;->grpFlags:S

    :cond_2
    if-eqz v5, :cond_3

    .line 73
    iget-short v4, v4, LParams/PARAM_GROUP;->grpFlags:S

    and-int/lit8 v4, v4, 0x8

    if-nez v4, :cond_3

    .line 75
    invoke-virtual {p0, p1, p2}, LActions/ACT_GRPDEACTIVATE;->grpDeactivate(LRunLoop/CRun;I)I

    move-result p2

    goto :goto_0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, -0x1

    if-nez v1, :cond_5

    .line 87
    iget-short v3, v4, LEvents/CEventGroup;->evgFlags:S

    or-int/lit16 v3, v3, 0x4000

    int-to-short v3, v3

    iput-short v3, v4, LEvents/CEventGroup;->evgFlags:S

    add-int/lit8 p2, p2, 0x1

    const/4 v3, 0x1

    :cond_5
    :goto_2
    if-eqz v3, :cond_6

    return p2

    :cond_6
    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method
