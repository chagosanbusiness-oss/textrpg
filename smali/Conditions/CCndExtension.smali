.class public LConditions/CCndExtension;
.super LConditions/CCnd;
.source "CCndExtension.java"


# instance fields
.field paramIndex:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTime(LRunLoop/CRun;II)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num",
            "t"
        }
    .end annotation

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 247
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LConditions/CCndExtension;->paramIndex:I

    .line 248
    :cond_0
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_CMPTIME;

    .line 249
    new-instance p2, LExpressions/CValue;

    iget v0, p1, LParams/PARAM_CMPTIME;->timer:I

    invoke-direct {p2, v0}, LExpressions/CValue;-><init>(I)V

    .line 250
    iget-short p1, p1, LParams/PARAM_CMPTIME;->comparaison:S

    .line 251
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0, p3}, LExpressions/CValue;-><init>(I)V

    .line 252
    invoke-static {v0, p2, p1}, LRunLoop/CRun;->compareTo(LExpressions/CValue;LExpressions/CValue;S)Z

    move-result p1

    return p1
.end method

.method public compareValues(LRunLoop/CRun;ILExpressions/CValue;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num",
            "value"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 240
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    .line 241
    :cond_0
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object p1

    .line 242
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    iget-short p2, p2, LParams/CParamExpression;->comparaison:S

    .line 243
    invoke-static {p3, p1, p2}, LRunLoop/CRun;->compareTo(LExpressions/CValue;LExpressions/CValue;S)Z

    move-result p1

    return p1
.end method

.method public eva1(LRunLoop/CRun;LObjects/CObject;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "pHo"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 51
    invoke-virtual {p0, p1}, LConditions/CCndExtension;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1

    .line 53
    :cond_0
    move-object v0, p2

    check-cast v0, LObjects/CExtension;

    .line 54
    iget-short v1, p2, LObjects/CObject;->hoFlags:S

    or-int/lit8 v1, v1, 0x2

    int-to-short v1, v1

    iput-short v1, p2, LObjects/CObject;->hoFlags:S

    .line 55
    iget v1, p0, LConditions/CCndExtension;->evtCode:I

    ushr-int/lit8 v1, v1, 0x10

    int-to-short v1, v1

    neg-int v1, v1

    add-int/lit8 v1, v1, -0x50

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    .line 57
    iput v3, p0, LConditions/CCndExtension;->paramIndex:I

    .line 59
    invoke-virtual {v0, v1, p0}, LObjects/CExtension;->condition(ILConditions/CCndExtension;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 61
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1, p2}, LEvents/CEventProgram;->evt_AddCurrentObject(LObjects/CObject;)V

    return v2

    :cond_1
    return v3
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 69
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LConditions/CCndExtension;->evtOiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v0

    .line 70
    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 71
    iget v2, p0, LConditions/CCndExtension;->evtCode:I

    ushr-int/lit8 v2, v2, 0x10

    int-to-short v2, v2

    neg-int v2, v2

    add-int/lit8 v2, v2, -0x50

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_0
    const/4 v4, 0x0

    if-eqz v0, :cond_2

    .line 75
    move-object v5, v0

    check-cast v5, LObjects/CExtension;

    .line 76
    iget-short v6, v0, LObjects/CObject;->hoFlags:S

    and-int/lit8 v6, v6, -0x3

    int-to-short v6, v6

    iput-short v6, v0, LObjects/CObject;->hoFlags:S

    .line 78
    iput v4, p0, LConditions/CCndExtension;->paramIndex:I

    .line 80
    invoke-virtual {v5, v2, p0}, LObjects/CExtension;->condition(ILConditions/CCndExtension;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 82
    iget-byte v0, p0, LConditions/CCndExtension;->evtFlags2:B

    and-int/2addr v0, v3

    if-eqz v0, :cond_1

    add-int/lit8 v1, v1, -0x1

    .line 85
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    goto :goto_1

    .line 90
    :cond_0
    iget-byte v0, p0, LConditions/CCndExtension;->evtFlags2:B

    and-int/2addr v0, v3

    if-nez v0, :cond_1

    add-int/lit8 v1, v1, -0x1

    .line 93
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 96
    :cond_1
    :goto_1
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    return v3

    :cond_3
    return v4
.end method

.method public getParamAltValue(LRunLoop/CRun;I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 126
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamAnimation(LRunLoop/CRun;I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 134
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    .line 136
    :cond_0
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0xa

    if-ne v0, v1, :cond_1

    .line 138
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1

    .line 140
    :cond_1
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method

.method public getParamBorder(LRunLoop/CRun;I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 122
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamClick(LRunLoop/CRun;I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 203
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamColour(LRunLoop/CRun;I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 180
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    .line 182
    :cond_0
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0x18

    if-ne v0, v1, :cond_1

    .line 184
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_COLOUR;

    iget p1, p1, LParams/PARAM_COLOUR;->color:I

    return p1

    .line 186
    :cond_1
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method

.method public getParamDirection(LRunLoop/CRun;I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 130
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamEvery(LRunLoop/CRun;I)LParams/PARAM_EVERY;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 148
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_EVERY;

    return-object p1
.end method

.method public getParamExpDouble(LRunLoop/CRun;I)D
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 221
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 222
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v1, p2, 0x1

    iput v1, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object p1

    .line 223
    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide p1

    return-wide p1
.end method

.method public getParamExpFloat(LRunLoop/CRun;I)F
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 227
    invoke-virtual {p0, p1, p2}, LConditions/CCndExtension;->getParamExpDouble(LRunLoop/CRun;I)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method public getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 216
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 217
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v1, p2, 0x1

    iput v1, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    .line 216
    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getParamExpression(LRunLoop/CRun;I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 175
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 176
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v1, p2, 0x1

    iput v1, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    .line 175
    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method

.method public getParamFilename(LRunLoop/CRun;I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 207
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    .line 208
    :cond_0
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0x28

    if-ne v0, v1, :cond_1

    .line 210
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_STRING;

    iget-object p1, p1, LParams/PARAM_STRING;->string:Ljava/lang/String;

    return-object p1

    .line 212
    :cond_1
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getParamFilename2(LRunLoop/CRun;I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 231
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    .line 232
    :cond_0
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_1

    .line 234
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_STRING;

    iget-object p1, p1, LParams/PARAM_STRING;->string:Ljava/lang/String;

    return-object p1

    .line 236
    :cond_1
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getParamFrame(LRunLoop/CRun;I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 190
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamJoyDirection(LRunLoop/CRun;I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 171
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamKey(LRunLoop/CRun;I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 152
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_KEY;

    iget p1, p1, LParams/PARAM_KEY;->key:I

    return p1
.end method

.method public getParamNewDirection(LRunLoop/CRun;I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 194
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    .line 195
    :cond_0
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0x1d

    if-ne v0, v1, :cond_1

    .line 197
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1

    .line 199
    :cond_1
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method

.method public getParamObject(LRunLoop/CRun;I)LParams/PARAM_OBJECT;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 108
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_OBJECT;

    return-object p1
.end method

.method public getParamPlayer(LRunLoop/CRun;I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 144
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamPosition(LRunLoop/CRun;I)LParams/CPositionInfo;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 163
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    .line 164
    :cond_0
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CPosition;

    .line 165
    new-instance v0, LParams/CPositionInfo;

    invoke-direct {v0}, LParams/CPositionInfo;-><init>()V

    const/4 v1, 0x0

    .line 166
    invoke-virtual {p2, p1, v1, v0}, LParams/CPosition;->read_Position(LRunLoop/CRun;ILParams/CPositionInfo;)Z

    return-object v0
.end method

.method public getParamSpeed(LRunLoop/CRun;I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    .line 156
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 157
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v1, p2, 0x1

    iput v1, p0, LConditions/CCndExtension;->paramIndex:I

    :cond_0
    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    .line 156
    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method

.method public getParamTime(LRunLoop/CRun;I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "_num"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 112
    iget p2, p0, LConditions/CCndExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LConditions/CCndExtension;->paramIndex:I

    .line 114
    :cond_0
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 116
    iget-object p1, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_TIME;

    iget p1, p1, LParams/PARAM_TIME;->timer:I

    return p1

    .line 118
    :cond_1
    iget-object v0, p0, LConditions/CCndExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method
