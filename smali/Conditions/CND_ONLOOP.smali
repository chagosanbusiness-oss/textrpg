.class public LConditions/CND_ONLOOP;
.super LConditions/CCnd;
.source "CND_ONLOOP.java"


# instance fields
.field bDeterminedName:Z

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, LConditions/CND_ONLOOP;->bDeterminedName:Z

    return-void
.end method


# virtual methods
.method public eva1(LRunLoop/CRun;LObjects/CObject;)Z
    .locals 2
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

    .line 36
    iget-boolean p2, p0, LConditions/CND_ONLOOP;->bDeterminedName:Z

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 37
    iget-object p2, p0, LConditions/CND_ONLOOP;->evtParams:[LParams/CParam;

    aget-object p2, p2, v0

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionStringLowercase(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, LConditions/CND_ONLOOP;->name:Ljava/lang/String;

    .line 38
    :cond_0
    iget-object p2, p1, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    iget-object v1, p0, LConditions/CND_ONLOOP;->name:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    return v0

    .line 40
    :cond_1
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v0, p1, LEvents/CEventProgram;->rh2ActionOn:Z

    const/4 p1, 0x1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method
