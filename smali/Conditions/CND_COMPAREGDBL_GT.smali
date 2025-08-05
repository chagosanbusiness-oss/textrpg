.class public LConditions/CND_COMPAREGDBL_GT;
.super LConditions/CCnd;
.source "CND_COMPAREGDBL_GT.java"


# instance fields
.field value:D

.field varNum:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    return-void
.end method


# virtual methods
.method public eva1(LRunLoop/CRun;LObjects/CObject;)Z
    .locals 0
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
    invoke-virtual {p0, p1}, LConditions/CND_COMPAREGDBL_GT;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 40
    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, p0, LConditions/CND_COMPAREGDBL_GT;->varNum:I

    invoke-virtual {p1, v0}, LApplication/CRunApp;->getGlobalValueAt(I)LExpressions/CValue;

    move-result-object p1

    .line 41
    iget-wide v0, p0, LConditions/CND_COMPAREGDBL_GT;->value:D

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->greaterThan(D)Z

    move-result p1

    return p1
.end method
