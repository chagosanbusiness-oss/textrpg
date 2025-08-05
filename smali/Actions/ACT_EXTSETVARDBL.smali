.class public LActions/ACT_EXTSETVARDBL;
.super LActions/CAct;
.source "ACT_EXTSETVARDBL.java"


# instance fields
.field value:D

.field varNum:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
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

    .line 38
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 41
    :cond_0
    iget-object v0, p1, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v0, :cond_2

    .line 43
    iget v0, p0, LActions/ACT_EXTSETVARDBL;->varNum:I

    iget-object v1, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v1, v1, LValues/CRVal;->rvNumberOfValues:I

    if-lt v0, v1, :cond_1

    .line 45
    iget-object v0, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v1, p0, LActions/ACT_EXTSETVARDBL;->varNum:I

    add-int/lit8 v1, v1, 0xa

    invoke-virtual {v0, v1}, LValues/CRVal;->extendValues(I)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 48
    :cond_1
    iget-object p1, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v0, p0, LActions/ACT_EXTSETVARDBL;->varNum:I

    invoke-virtual {p1, v0}, LValues/CRVal;->getValue(I)LExpressions/CValue;

    move-result-object p1

    iget-wide v0, p0, LActions/ACT_EXTSETVARDBL;->value:D

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    :cond_2
    return-void
.end method
