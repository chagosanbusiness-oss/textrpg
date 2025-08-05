.class public LActions/ACT_EXTCLRFLAGINT;
.super LActions/CAct;
.source "ACT_EXTCLRFLAGINT.java"


# instance fields
.field mask:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 34
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 37
    :cond_0
    iget-object v0, p1, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v0, :cond_1

    .line 39
    iget-object p1, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v0, p1, LValues/CRVal;->rvValueFlags:I

    iget v1, p0, LActions/ACT_EXTCLRFLAGINT;->mask:I

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    iput v0, p1, LValues/CRVal;->rvValueFlags:I

    :cond_1
    return-void
.end method
