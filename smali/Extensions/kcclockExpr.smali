.class public LExtensions/kcclockExpr;
.super Ljava/lang/Object;
.source "kcclockExpr.java"


# static fields
.field static final EXP_GETCENTERX:I = 0x9

.field static final EXP_GETCENTERY:I = 0xa

.field static final EXP_GETCENTIEMES:I = 0x0

.field static final EXP_GETCHRONO:I = 0x8

.field static final EXP_GETCOUNTDOWN:I = 0x11

.field static final EXP_GETDAYOFMONTH:I = 0x5

.field static final EXP_GETDAYOFWEEK:I = 0x4

.field static final EXP_GETHOURS:I = 0x3

.field static final EXP_GETHOURX:I = 0xb

.field static final EXP_GETHOURY:I = 0xc

.field static final EXP_GETMINUTES:I = 0x2

.field static final EXP_GETMINUTEX:I = 0xd

.field static final EXP_GETMINUTEY:I = 0xe

.field static final EXP_GETMONTH:I = 0x6

.field static final EXP_GETSECONDES:I = 0x1

.field static final EXP_GETSECONDX:I = 0xf

.field static final EXP_GETSECONDY:I = 0x10

.field static final EXP_GETXPOSITION:I = 0x12

.field static final EXP_GETXSIZE:I = 0x14

.field static final EXP_GETYEAR:I = 0x7

.field static final EXP_GETYPOSITION:I = 0x13

.field static final EXP_GETYSIZE:I = 0x15


# instance fields
.field thisObject:LExtensions/CRunkcclock;


# direct methods
.method public constructor <init>(LExtensions/CRunkcclock;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "object"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    return-void
.end method

.method private GetCentiemes()LExpressions/CValue;
    .locals 3

    .line 113
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 114
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetCentreX()LExpressions/CValue;
    .locals 3

    .line 185
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v0, v0, LExtensions/CRunkcclock;->sType:S

    if-nez v0, :cond_0

    .line 187
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v1, v1, LExtensions/CRunkcclock;->sCenterX:S

    iget-object v2, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v2, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 191
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 193
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetCentreY()LExpressions/CValue;
    .locals 3

    .line 198
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v0, v0, LExtensions/CRunkcclock;->sType:S

    if-nez v0, :cond_0

    .line 200
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v1, v1, LExtensions/CRunkcclock;->sCenterY:S

    iget-object v2, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v2, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 204
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 206
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetChrono()LExpressions/CValue;
    .locals 6

    .line 168
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-wide v0, v0, LExtensions/CRunkcclock;->dChronoStart:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_0

    .line 170
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 171
    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->months:[D

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    aget-wide v2, v1, v2

    const/4 v1, 0x5

    .line 172
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v4, 0x83d600

    mul-int v1, v1, v4

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v4, 0x57e40

    mul-int v1, v1, v4

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    const/16 v1, 0xc

    .line 173
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x1770

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v0

    .line 174
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget v1, v1, LExtensions/CRunkcclock;->lChrono:I

    iget-object v4, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-wide v4, v4, LExtensions/CRunkcclock;->dChronoStart:D

    sub-double/2addr v2, v4

    double-to-int v2, v2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 178
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget v1, v1, LExtensions/CRunkcclock;->lChrono:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 180
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetCountdown()LExpressions/CValue;
    .locals 6

    .line 290
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-wide v0, v0, LExtensions/CRunkcclock;->dChronoStart:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_0

    .line 292
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 293
    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->months:[D

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    aget-wide v2, v1, v2

    const/4 v1, 0x5

    .line 294
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v4, 0x83d600

    mul-int v1, v1, v4

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v4, 0x57e40

    mul-int v1, v1, v4

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    const/16 v1, 0xc

    .line 295
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x1770

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v0

    .line 296
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget v0, v0, LExtensions/CRunkcclock;->lCountdownStart:I

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget v1, v1, LExtensions/CRunkcclock;->lChrono:I

    iget-object v4, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-wide v4, v4, LExtensions/CRunkcclock;->dChronoStart:D

    sub-double/2addr v2, v4

    double-to-int v2, v2

    add-int/2addr v1, v2

    goto :goto_0

    .line 300
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget v0, v0, LExtensions/CRunkcclock;->lCountdownStart:I

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget v1, v1, LExtensions/CRunkcclock;->lChrono:I

    :goto_0
    sub-int/2addr v0, v1

    if-gez v0, :cond_1

    const/4 v0, 0x0

    .line 304
    :cond_1
    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 305
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetDayOfMonth()LExpressions/CValue;
    .locals 3

    .line 150
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 151
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetDayOfWeek()LExpressions/CValue;
    .locals 3

    .line 144
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 145
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetHourX()LExpressions/CValue;
    .locals 3

    .line 211
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v0, v0, LExtensions/CRunkcclock;->sType:S

    if-nez v0, :cond_0

    .line 213
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v1, v1, LExtensions/CRunkcclock;->sHourX:S

    iget-object v2, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v2, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 217
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 219
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetHourY()LExpressions/CValue;
    .locals 3

    .line 224
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v0, v0, LExtensions/CRunkcclock;->sType:S

    if-nez v0, :cond_0

    .line 226
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v1, v1, LExtensions/CRunkcclock;->sHourY:S

    iget-object v2, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v2, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 230
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 232
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetHours()LExpressions/CValue;
    .locals 3

    .line 131
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xa

    .line 132
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0x9

    .line 133
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    if-ge v1, v0, :cond_0

    add-int/lit8 v1, v1, 0xc

    .line 138
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 139
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetMinuteX()LExpressions/CValue;
    .locals 3

    .line 237
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v0, v0, LExtensions/CRunkcclock;->sType:S

    if-nez v0, :cond_0

    .line 239
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v1, v1, LExtensions/CRunkcclock;->sMinuteX:S

    iget-object v2, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v2, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 243
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 245
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetMinuteY()LExpressions/CValue;
    .locals 3

    .line 250
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v0, v0, LExtensions/CRunkcclock;->sType:S

    if-nez v0, :cond_0

    .line 252
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v1, v1, LExtensions/CRunkcclock;->sMinuteY:S

    iget-object v2, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v2, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 256
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 258
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetMinutes()LExpressions/CValue;
    .locals 3

    .line 125
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 126
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetMonth()LExpressions/CValue;
    .locals 3

    .line 156
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 157
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetSecondX()LExpressions/CValue;
    .locals 3

    .line 263
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v0, v0, LExtensions/CRunkcclock;->sType:S

    if-nez v0, :cond_0

    .line 265
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v1, v1, LExtensions/CRunkcclock;->sSecondX:S

    iget-object v2, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v2, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 269
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 271
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetSecondY()LExpressions/CValue;
    .locals 3

    .line 276
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v0, v0, LExtensions/CRunkcclock;->sType:S

    if-nez v0, :cond_0

    .line 278
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-short v1, v1, LExtensions/CRunkcclock;->sSecondY:S

    iget-object v2, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v2, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 282
    :cond_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 284
    :goto_0
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetSeconds()LExpressions/CValue;
    .locals 3

    .line 119
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 120
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetXPosition()LExpressions/CValue;
    .locals 2

    .line 310
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getX()I

    move-result v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 311
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetXSize()LExpressions/CValue;
    .locals 2

    .line 322
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 323
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetYPosition()LExpressions/CValue;
    .locals 2

    .line 316
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getY()I

    move-result v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 317
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetYSize()LExpressions/CValue;
    .locals 2

    .line 328
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 329
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method

.method private GetYear()LExpressions/CValue;
    .locals 3

    .line 162
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 163
    iget-object v0, p0, LExtensions/kcclockExpr;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-object v0
.end method


# virtual methods
.method public get(I)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    .line 108
    new-instance p1, LExpressions/CValue;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(I)V

    return-object p1

    .line 106
    :pswitch_0
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetYSize()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 104
    :pswitch_1
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetXSize()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 102
    :pswitch_2
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetYPosition()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 100
    :pswitch_3
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetXPosition()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 98
    :pswitch_4
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetCountdown()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 96
    :pswitch_5
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetSecondY()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 94
    :pswitch_6
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetSecondX()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 92
    :pswitch_7
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetMinuteY()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 90
    :pswitch_8
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetMinuteX()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 88
    :pswitch_9
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetHourY()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 86
    :pswitch_a
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetHourX()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 84
    :pswitch_b
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetCentreY()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 82
    :pswitch_c
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetCentreX()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 80
    :pswitch_d
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetChrono()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 78
    :pswitch_e
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetYear()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 76
    :pswitch_f
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetMonth()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 74
    :pswitch_10
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetDayOfMonth()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 72
    :pswitch_11
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetDayOfWeek()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 70
    :pswitch_12
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetHours()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 68
    :pswitch_13
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetMinutes()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 66
    :pswitch_14
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetSeconds()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 64
    :pswitch_15
    invoke-direct {p0}, LExtensions/kcclockExpr;->GetCentiemes()LExpressions/CValue;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
