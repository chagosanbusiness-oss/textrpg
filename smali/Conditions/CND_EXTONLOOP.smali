.class public LConditions/CND_EXTONLOOP;
.super LConditions/CCnd;
.source "CND_EXTONLOOP.java"


# instance fields
.field bDeterminedName:Z

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, LConditions/CND_EXTONLOOP;->bDeterminedName:Z

    return-void
.end method


# virtual methods
.method public eva1(LRunLoop/CRun;LObjects/CObject;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "hoPtr"
        }
    .end annotation

    .line 39
    iget-boolean v0, p0, LConditions/CND_EXTONLOOP;->bDeterminedName:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 40
    iget-object v0, p0, LConditions/CND_EXTONLOOP;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LConditions/CND_EXTONLOOP;->name:Ljava/lang/String;

    .line 41
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rh4CurrentForEach:LEvents/CForEach;

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 43
    iget-object v0, p0, LConditions/CND_EXTONLOOP;->name:Ljava/lang/String;

    iget-object v3, p1, LRunLoop/CRun;->rh4CurrentForEach:LEvents/CForEach;

    iget-object v3, v3, LEvents/CForEach;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 45
    iget-byte v0, p0, LConditions/CND_EXTONLOOP;->evtNParams:B

    if-le v0, v2, :cond_1

    .line 47
    iget-object v0, p0, LConditions/CND_EXTONLOOP;->evtParams:[LParams/CParam;

    aget-object v0, v0, v2

    check-cast v0, LParams/PARAM_MULTIPLEVAR;

    invoke-virtual {v0, p2}, LParams/PARAM_MULTIPLEVAR;->evaluate(LObjects/CObject;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 51
    :cond_1
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v0, p0, LConditions/CND_EXTONLOOP;->evtOiList:S

    invoke-virtual {p1, v0, p2}, LEvents/CEventProgram;->evt_ForceOneObject(SLObjects/CObject;)V

    return v2

    .line 55
    :cond_2
    iget-object v0, p1, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    if-eqz v0, :cond_4

    .line 57
    iget-object v0, p0, LConditions/CND_EXTONLOOP;->name:Ljava/lang/String;

    iget-object v3, p1, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    iget-object v3, v3, LEvents/CForEach;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 59
    iget-byte v0, p0, LConditions/CND_EXTONLOOP;->evtNParams:B

    if-le v0, v2, :cond_3

    .line 61
    iget-object v0, p0, LConditions/CND_EXTONLOOP;->evtParams:[LParams/CParam;

    aget-object v0, v0, v2

    check-cast v0, LParams/PARAM_MULTIPLEVAR;

    invoke-virtual {v0, p2}, LParams/PARAM_MULTIPLEVAR;->evaluate(LObjects/CObject;)Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    .line 65
    :cond_3
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v0, p0, LConditions/CND_EXTONLOOP;->evtOiList:S

    invoke-virtual {p1, v0, p2}, LEvents/CEventProgram;->evt_ForceOneObject(SLObjects/CObject;)V

    return v2

    :cond_4
    return v1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 73
    iget-boolean v0, p0, LConditions/CND_EXTONLOOP;->bDeterminedName:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 74
    iget-object v0, p0, LConditions/CND_EXTONLOOP;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LConditions/CND_EXTONLOOP;->name:Ljava/lang/String;

    .line 75
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rh4CurrentForEach:LEvents/CForEach;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 79
    iget-object v3, v0, LEvents/CForEach;->name:Ljava/lang/String;

    iget-object v4, p0, LConditions/CND_EXTONLOOP;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 81
    iget v3, v0, LEvents/CForEach;->oi:I

    iget-short v4, p0, LConditions/CND_EXTONLOOP;->evtOiList:S

    if-ne v3, v4, :cond_1

    .line 83
    iget-object v2, v0, LEvents/CForEach;->objects:[LObjects/CObject;

    iget v3, v0, LEvents/CForEach;->index:I

    iget v0, v0, LEvents/CForEach;->number:I

    rem-int/2addr v3, v0

    aget-object v2, v2, v3

    .line 87
    :cond_1
    iget-object v0, p1, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    if-eqz v0, :cond_2

    .line 90
    iget-object v3, v0, LEvents/CForEach;->name:Ljava/lang/String;

    iget-object v4, p0, LConditions/CND_EXTONLOOP;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 92
    iget v3, v0, LEvents/CForEach;->oi:I

    iget-short v4, p0, LConditions/CND_EXTONLOOP;->evtOiList:S

    if-ne v3, v4, :cond_2

    .line 94
    iget-object v2, v0, LEvents/CForEach;->objects:[LObjects/CObject;

    iget v3, v0, LEvents/CForEach;->index:I

    iget v0, v0, LEvents/CForEach;->number:I

    rem-int/2addr v3, v0

    aget-object v2, v2, v3

    :cond_2
    if-eqz v2, :cond_4

    .line 100
    iget-byte v0, p0, LConditions/CND_EXTONLOOP;->evtNParams:B

    const/4 v3, 0x1

    if-le v0, v3, :cond_3

    .line 102
    iget-object v0, p0, LConditions/CND_EXTONLOOP;->evtParams:[LParams/CParam;

    aget-object v0, v0, v3

    check-cast v0, LParams/PARAM_MULTIPLEVAR;

    invoke-virtual {v0, v2}, LParams/PARAM_MULTIPLEVAR;->evaluate(LObjects/CObject;)Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    .line 106
    :cond_3
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v0, p0, LConditions/CND_EXTONLOOP;->evtOiList:S

    invoke-virtual {p1, v0, v2}, LEvents/CEventProgram;->evt_ForceOneObject(SLObjects/CObject;)V

    return v3

    :cond_4
    return v1
.end method
