.class public LActions/ACT_STARTLOOP;
.super LActions/CAct;
.source "ACT_STARTLOOP.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 39
    iget-object v0, p0, LActions/ACT_STARTLOOP;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    .line 40
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v2, v2, LEvents/CEventProgram;->complexOnLoop:Z

    const/16 v3, 0xa

    const/4 v4, 0x1

    const-string v5, ""

    if-nez v2, :cond_7

    iget-object v2, p1, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    if-eqz v2, :cond_7

    .line 42
    iget-short v2, v0, LParams/CParamExpression;->comparaison:S

    if-nez v2, :cond_2

    .line 45
    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionStringLowercase(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object v5

    .line 47
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x0

    .line 50
    :goto_0
    iget-object v7, p1, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_1

    .line 52
    iget-object v7, p1, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LEvents/CPosOnLoop;

    iget-object v7, v7, LEvents/CPosOnLoop;->m_name:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    add-int/lit8 v2, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    if-eqz v2, :cond_8

    .line 60
    iget-object v7, p1, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    sub-int/2addr v2, v4

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LEvents/CPosOnLoop;

    if-eqz v2, :cond_8

    .line 61
    iget-boolean v7, v2, LEvents/CPosOnLoop;->m_bOR:Z

    if-nez v7, :cond_8

    .line 63
    iget-object v0, v2, LEvents/CPosOnLoop;->m_name:Ljava/lang/String;

    .line 64
    iget-object v5, p0, LActions/ACT_STARTLOOP;->evtParams:[LParams/CParam;

    aget-object v5, v5, v4

    check-cast v5, LParams/CParamExpression;

    invoke-virtual {p1, v5}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v5

    .line 67
    invoke-virtual {p1, v0}, LRunLoop/CRun;->addFastLoop(Ljava/lang/String;)LActions/CLoop;

    move-result-object v6

    .line 68
    iget-short v7, v6, LActions/CLoop;->flags:S

    and-int/lit8 v7, v7, -0x2

    int-to-short v7, v7

    iput-short v7, v6, LActions/CLoop;->flags:S

    if-gez v5, :cond_3

    const/16 v5, 0xa

    const/4 v7, 0x1

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    .line 75
    :goto_3
    iget-object v8, p1, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    .line 76
    iget-object v9, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v9, v9, LEvents/CEventProgram;->rh2ActionLoop:Z

    .line 77
    iget-object v10, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v10, v10, LEvents/CEventProgram;->rh2ActionLoopCount:I

    .line 78
    iget-object v11, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v11, v11, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    .line 79
    iput v1, v6, LActions/CLoop;->index:I

    :goto_4
    iget v12, v6, LActions/CLoop;->index:I

    if-ge v12, v5, :cond_6

    .line 81
    iput-object v0, p1, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    .line 82
    iget-object v12, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v1, v12, LEvents/CEventProgram;->rh2ActionOn:Z

    .line 83
    iget-object v12, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v13, v2, LEvents/CPosOnLoop;->m_pointers:[LEvents/CEventGroup;

    invoke-virtual {v12, v13}, LEvents/CEventProgram;->computeEventFastLoopList([LEvents/CEventGroup;)V

    .line 84
    iget-short v12, v6, LActions/CLoop;->flags:S

    and-int/2addr v12, v4

    if-eqz v12, :cond_4

    goto :goto_5

    :cond_4
    if-eqz v7, :cond_5

    .line 87
    iget v5, v6, LActions/CLoop;->index:I

    add-int/2addr v5, v3

    .line 79
    :cond_5
    iget v12, v6, LActions/CLoop;->index:I

    add-int/2addr v12, v4

    iput v12, v6, LActions/CLoop;->index:I

    goto :goto_4

    .line 89
    :cond_6
    :goto_5
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-object v11, v0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    .line 90
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v10, v0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    .line 91
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v9, v0, LEvents/CEventProgram;->rh2ActionLoop:Z

    .line 92
    iput-object v8, p1, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    .line 93
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v4, p1, LEvents/CEventProgram;->rh2ActionOn:Z

    return-void

    :cond_7
    const/4 v6, 0x0

    :cond_8
    if-nez v6, :cond_9

    .line 101
    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionStringLowercase(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object v5

    .line 102
    :cond_9
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 104
    :cond_a
    iget-object v0, p0, LActions/ACT_STARTLOOP;->evtParams:[LParams/CParam;

    aget-object v0, v0, v4

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 110
    :cond_b
    invoke-virtual {p1, v5}, LRunLoop/CRun;->addFastLoop(Ljava/lang/String;)LActions/CLoop;

    move-result-object v2

    .line 111
    iget-short v6, v2, LActions/CLoop;->flags:S

    and-int/lit8 v6, v6, -0x2

    int-to-short v6, v6

    iput-short v6, v2, LActions/CLoop;->flags:S

    if-gez v0, :cond_c

    const/16 v0, 0xa

    const/4 v6, 0x1

    goto :goto_6

    :cond_c
    const/4 v6, 0x0

    .line 119
    :goto_6
    iget-object v7, p1, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    .line 120
    iget-object v8, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v8, v8, LEvents/CEventProgram;->rh2ActionLoop:Z

    .line 121
    iget-object v9, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v9, v9, LEvents/CEventProgram;->rh2ActionLoopCount:I

    .line 122
    iget-object v10, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v10, v10, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    .line 123
    iput v1, v2, LActions/CLoop;->index:I

    :goto_7
    iget v11, v2, LActions/CLoop;->index:I

    if-ge v11, v0, :cond_f

    .line 125
    iput-object v5, p1, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    .line 126
    iget-object v11, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v1, v11, LEvents/CEventProgram;->rh2ActionOn:Z

    .line 127
    iget-object v11, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const v12, -0xf0001

    invoke-virtual {v11, v12}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    .line 128
    iget-short v11, v2, LActions/CLoop;->flags:S

    and-int/2addr v11, v4

    if-eqz v11, :cond_d

    goto :goto_8

    :cond_d
    if-eqz v6, :cond_e

    .line 131
    iget v0, v2, LActions/CLoop;->index:I

    add-int/2addr v0, v3

    .line 123
    :cond_e
    iget v11, v2, LActions/CLoop;->index:I

    add-int/2addr v11, v4

    iput v11, v2, LActions/CLoop;->index:I

    goto :goto_7

    .line 133
    :cond_f
    :goto_8
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-object v10, v0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    .line 134
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v9, v0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    .line 135
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v8, v0, LEvents/CEventProgram;->rh2ActionLoop:Z

    .line 136
    iput-object v7, p1, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    .line 137
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v4, p1, LEvents/CEventProgram;->rh2ActionOn:Z

    return-void
.end method
