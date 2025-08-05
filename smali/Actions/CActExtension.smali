.class public LActions/CActExtension;
.super LActions/CAct;
.source "CActExtension.java"


# instance fields
.field paramIndex:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 56
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 62
    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 64
    iget v0, p0, LActions/CActExtension;->evtCode:I

    ushr-int/lit8 v0, v0, 0x10

    int-to-short v0, v0

    add-int/lit8 v0, v0, -0x50

    .line 65
    check-cast p1, LObjects/CExtension;

    .line 66
    invoke-virtual {p1, v0, p0}, LObjects/CExtension;->action(ILActions/CActExtension;)V

    return-void
.end method

.method public getParamAltValue(LRunLoop/CRun;I)S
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 112
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 114
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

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

    .line 139
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 141
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0xa

    if-ne v0, v1, :cond_1

    .line 143
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1

    .line 145
    :cond_1
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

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

    .line 96
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 97
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamClick(LRunLoop/CRun;I)S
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 271
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 273
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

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

    .line 236
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 238
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0x18

    if-ne v0, v1, :cond_1

    .line 240
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_COLOUR;

    iget p1, p1, LParams/PARAM_COLOUR;->color:I

    return p1

    .line 242
    :cond_1
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    invoke-static {p1}, LServices/CServices;->swapRGB(I)I

    move-result p1

    return p1
.end method

.method public getParamCreate(LRunLoop/CRun;I)LParams/PARAM_CREATE;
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 130
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 132
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_CREATE;

    return-object p1
.end method

.method public getParamDirection(LRunLoop/CRun;I)S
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 121
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 123
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamEvery(LRunLoop/CRun;I)LParams/PARAM_EVERY;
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 161
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 163
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_EVERY;

    return-object p1
.end method

.method public getParamExpDouble(LRunLoop/CRun;I)D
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

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 302
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 304
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object p1

    .line 305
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

    .line 310
    invoke-virtual {p0, p1, p2}, LActions/CActExtension;->getParamExpDouble(LRunLoop/CRun;I)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method public getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;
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

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 293
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 295
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getParamExpression(LRunLoop/CRun;I)I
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

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 227
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 229
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method

.method public getParamExtension(LRunLoop/CRun;I)LServices/CBinaryFile;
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

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 330
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 332
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/PARAM_EXTENSION;

    .line 333
    iget-object v0, p2, LParams/PARAM_EXTENSION;->data:[B

    if-eqz v0, :cond_1

    .line 335
    new-instance v0, LServices/CBinaryFile;

    iget-object p2, p2, LParams/PARAM_EXTENSION;->data:[B

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-boolean p1, p1, LApplication/CRunApp;->bUnicode:Z

    invoke-direct {v0, p2, p1}, LServices/CBinaryFile;-><init>([BZ)V

    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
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

    .line 280
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 282
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0x28

    if-ne v0, v1, :cond_1

    .line 284
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_STRING;

    iget-object p1, p1, LParams/PARAM_STRING;->string:Ljava/lang/String;

    return-object p1

    .line 286
    :cond_1
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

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

    .line 317
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 319
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_1

    .line 321
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_STRING;

    iget-object p1, p1, LParams/PARAM_STRING;->string:Ljava/lang/String;

    return-object p1

    .line 323
    :cond_1
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getParamFrame(LRunLoop/CRun;I)S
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 249
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 251
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamJoyDirection(LRunLoop/CRun;I)S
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 200
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 202
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamKey(LRunLoop/CRun;I)I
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 170
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 172
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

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

    .line 258
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 260
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v1, 0x1d

    if-ne v0, v1, :cond_1

    .line 262
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_INT;

    iget p1, p1, LParams/PARAM_INT;->value:I

    return p1

    .line 264
    :cond_1
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method

.method public getParamObject(LRunLoop/CRun;I)LObjects/CObject;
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

    .line 75
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 76
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v1, p2, 0x1

    iput v1, p0, LActions/CActExtension;->paramIndex:I

    :cond_0
    aget-object p2, v0, p2

    check-cast p2, LParams/PARAM_OBJECT;

    iget-short p2, p2, LParams/PARAM_OBJECT;->oiList:S

    .line 75
    invoke-virtual {p1, p2, p0}, LEvents/CEventProgram;->get_ParamActionObjects(SLActions/CAct;)LObjects/CObject;

    move-result-object p1

    return-object p1
.end method

.method public getParamPlayer(LRunLoop/CRun;I)S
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 152
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 154
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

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

    .line 188
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 190
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CPosition;

    .line 191
    new-instance v0, LParams/CPositionInfo;

    invoke-direct {v0}, LParams/CPositionInfo;-><init>()V

    const/4 v1, 0x0

    .line 192
    invoke-virtual {p2, p1, v1, v0}, LParams/CPosition;->read_Position(LRunLoop/CRun;ILParams/CPositionInfo;)Z

    return-object v0
.end method

.method public getParamShoot(LRunLoop/CRun;I)LParams/PARAM_SHOOT;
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 209
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 211
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHOOT;

    return-object p1
.end method

.method public getParamShort(LRunLoop/CRun;I)S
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

    .line 104
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 105
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    :cond_0
    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    return p1
.end method

.method public getParamSpeed(LRunLoop/CRun;I)I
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

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 179
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 181
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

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

    .line 83
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, LActions/CActExtension;->paramIndex:I

    .line 85
    :cond_0
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    iget-short v0, v0, LParams/CParam;->code:S

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 87
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_TIME;

    iget p1, p1, LParams/PARAM_TIME;->timer:I

    return p1

    .line 89
    :cond_1
    iget-object v0, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    invoke-virtual {p1, p2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    return p1
.end method

.method public getParamZone(LRunLoop/CRun;I)LParams/PARAM_ZONE;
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

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 218
    iget p2, p0, LActions/CActExtension;->paramIndex:I

    add-int/lit8 p1, p2, 0x1

    iput p1, p0, LActions/CActExtension;->paramIndex:I

    .line 220
    :cond_0
    iget-object p1, p0, LActions/CActExtension;->evtParams:[LParams/CParam;

    aget-object p1, p1, p2

    check-cast p1, LParams/PARAM_ZONE;

    return-object p1
.end method
