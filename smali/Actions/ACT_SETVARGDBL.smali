.class public LActions/ACT_SETVARGDBL;
.super LActions/CAct;
.source "ACT_SETVARGDBL.java"


# instance fields
.field value:D

.field varNum:I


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

    .line 35
    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, p0, LActions/ACT_SETVARGDBL;->varNum:I

    invoke-virtual {p1, v0}, LApplication/CRunApp;->getGlobalValueAt(I)LExpressions/CValue;

    move-result-object p1

    iget-wide v0, p0, LActions/ACT_SETVARGDBL;->value:D

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    return-void
.end method
