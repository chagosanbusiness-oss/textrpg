.class public LExtensions/kcclockActs;
.super Ljava/lang/Object;
.source "kcclockActs.java"


# static fields
.field static final ACT_HIDE:I = 0xc

.field static final ACT_RESETCHRONO:I = 0x8

.field static final ACT_SETCENTIEMES:I = 0x0

.field static final ACT_SETCOUNTDOWN:I = 0xe

.field static final ACT_SETDAYOFMONTH:I = 0x5

.field static final ACT_SETDAYOFWEEK:I = 0x4

.field static final ACT_SETHOURS:I = 0x3

.field static final ACT_SETMINUTES:I = 0x2

.field static final ACT_SETMONTH:I = 0x6

.field static final ACT_SETPOSITION:I = 0xd

.field static final ACT_SETSECONDES:I = 0x1

.field static final ACT_SETXPOSITION:I = 0x11

.field static final ACT_SETXSIZE:I = 0x13

.field static final ACT_SETYEAR:I = 0x7

.field static final ACT_SETYPOSITION:I = 0x12

.field static final ACT_SETYSIZE:I = 0x14

.field static final ACT_SHOW:I = 0xb

.field static final ACT_STARTCHRONO:I = 0x9

.field static final ACT_STARTCOUNTDOWN:I = 0xf

.field static final ACT_STOPCHRONO:I = 0xa

.field static final ACT_STOPCOUNTDOWN:I = 0x10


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
    iput-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    return-void
.end method

.method private Hide()V
    .locals 2

    .line 265
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-boolean v0, v0, LExtensions/CRunkcclock;->sVisible:Z

    if-eqz v0, :cond_0

    .line 267
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    const/4 v1, 0x0

    iput-boolean v1, v0, LExtensions/CRunkcclock;->sVisible:Z

    .line 268
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private ResetChrono()V
    .locals 3

    .line 225
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, LExtensions/CRunkcclock;->dChronoStart:D

    .line 226
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    const/4 v1, 0x0

    iput v1, v0, LExtensions/CRunkcclock;->lChrono:I

    .line 227
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->redraw()V

    return-void
.end method

.method private SetCentiemes(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hundredths"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x64

    if-ge p1, v0, :cond_0

    .line 133
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xe

    mul-int/lit8 p1, p1, 0xa

    .line 134
    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 135
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, LExtensions/CRunkcclock;->changeTime(Ljava/util/Date;)V

    .line 136
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private SetCountdown(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "time"
        }
    .end annotation

    .line 280
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    div-int/lit8 p1, p1, 0xa

    iput p1, v0, LExtensions/CRunkcclock;->lCountdownStart:I

    .line 281
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    const-wide/16 v0, 0x0

    iput-wide v0, p1, LExtensions/CRunkcclock;->dChronoStart:D

    .line 282
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    const/4 v0, 0x0

    iput v0, p1, LExtensions/CRunkcclock;->lChrono:I

    .line 283
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    return-void
.end method

.method private SetDayOfMonth(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "day"
        }
    .end annotation

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v0, 0x20

    if-ge p1, v0, :cond_0

    .line 194
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x5

    .line 195
    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 196
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, LExtensions/CRunkcclock;->changeTime(Ljava/util/Date;)V

    .line 197
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private SetDayOfWeek(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "day"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/4 v0, 0x7

    if-ge p1, v0, :cond_0

    .line 183
    iget-object v1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    add-int/lit8 p1, p1, 0x1

    .line 184
    invoke-virtual {v1, v0, p1}, Ljava/util/Calendar;->set(II)V

    .line 185
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, LExtensions/CRunkcclock;->changeTime(Ljava/util/Date;)V

    .line 186
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private SetHours(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hours"
        }
    .end annotation

    if-ltz p1, :cond_1

    const/16 v0, 0x18

    if-ge p1, v0, :cond_1

    .line 166
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xc

    const/16 v2, 0x9

    if-lt p1, v1, :cond_0

    const/4 v1, 0x1

    .line 168
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    add-int/lit8 p1, p1, -0xc

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 172
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    :goto_0
    const/16 v1, 0xa

    .line 173
    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 174
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, LExtensions/CRunkcclock;->changeTime(Ljava/util/Date;)V

    .line 175
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    :cond_1
    return-void
.end method

.method private SetMinutes(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mins"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x3c

    if-ge p1, v0, :cond_0

    .line 155
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xc

    .line 156
    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 157
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, LExtensions/CRunkcclock;->changeTime(Ljava/util/Date;)V

    .line 158
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private SetMonth(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "month"
        }
    .end annotation

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v1, 0xd

    if-ge p1, v1, :cond_0

    .line 205
    iget-object v1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v1

    const/4 v2, 0x2

    sub-int/2addr p1, v0

    .line 206
    invoke-virtual {v1, v2, p1}, Ljava/util/Calendar;->set(II)V

    .line 207
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, LExtensions/CRunkcclock;->changeTime(Ljava/util/Date;)V

    .line 208
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private SetPosition(LParams/CPositionInfo;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    .line 274
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, p1, LParams/CPositionInfo;->x:I

    iget p1, p1, LParams/CPositionInfo;->y:I

    invoke-virtual {v0, v1, p1}, LObjects/CExtension;->setPosition(II)V

    .line 275
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    return-void
.end method

.method private SetSeconds(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "secs"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x3c

    if-ge p1, v0, :cond_0

    .line 144
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xd

    .line 145
    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 146
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, LExtensions/CRunkcclock;->changeTime(Ljava/util/Date;)V

    .line 147
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private SetXPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 312
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v0, p1}, LObjects/CExtension;->setX(I)V

    .line 313
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    return-void
.end method

.method private SetXSize(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "w"
        }
    .end annotation

    .line 324
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v0, p1}, LObjects/CExtension;->setWidth(I)V

    .line 325
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    return-void
.end method

.method private SetYPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    .line 318
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v0, p1}, LObjects/CExtension;->setY(I)V

    .line 319
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    return-void
.end method

.method private SetYSize(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "h"
        }
    .end annotation

    .line 330
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v0, p1}, LObjects/CExtension;->setHeight(I)V

    .line 331
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    return-void
.end method

.method private SetYear(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "year"
        }
    .end annotation

    const/16 v0, 0x7bb

    if-le p1, v0, :cond_0

    const/16 v0, 0x834

    if-ge p1, v0, :cond_0

    .line 216
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x1

    .line 217
    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 218
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, LExtensions/CRunkcclock;->changeTime(Ljava/util/Date;)V

    .line 219
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private Show()V
    .locals 2

    .line 256
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-boolean v0, v0, LExtensions/CRunkcclock;->sVisible:Z

    if-nez v0, :cond_0

    .line 258
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    const/4 v1, 0x1

    iput-boolean v1, v0, LExtensions/CRunkcclock;->sVisible:Z

    .line 259
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->redraw()V

    :cond_0
    return-void
.end method

.method private StartChrono()V
    .locals 7

    .line 232
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-wide v0, v0, LExtensions/CRunkcclock;->dChronoStart:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    .line 234
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 235
    iget-object v1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v1, LExtensions/CRunkcclock;->months:[D

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    aget-wide v3, v2, v3

    const/4 v2, 0x5

    .line 236
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const v5, 0x83d600

    mul-int v2, v2, v5

    int-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const v5, 0x57e40

    mul-int v2, v2, v5

    int-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v2, 0xc

    .line 237
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    mul-int/lit16 v2, v2, 0x1770

    int-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v2, 0xd

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x64

    int-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v2, 0xe

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    iput-wide v3, v1, LExtensions/CRunkcclock;->dChronoStart:D

    :cond_0
    return-void
.end method

.method private StartCountdown()V
    .locals 7

    .line 288
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-wide v0, v0, LExtensions/CRunkcclock;->dChronoStart:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    .line 290
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 291
    iget-object v1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v2, v1, LExtensions/CRunkcclock;->months:[D

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    aget-wide v3, v2, v3

    const/4 v2, 0x5

    .line 292
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const v5, 0x83d600

    mul-int v2, v2, v5

    int-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const v5, 0x57e40

    mul-int v2, v2, v5

    int-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v2, 0xc

    .line 293
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    mul-int/lit16 v2, v2, 0x1770

    int-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v2, 0xd

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x64

    int-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v2, 0xe

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    iput-wide v3, v1, LExtensions/CRunkcclock;->dChronoStart:D

    :cond_0
    return-void
.end method

.method private StopChrono()V
    .locals 10

    .line 243
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-wide v0, v0, LExtensions/CRunkcclock;->dChronoStart:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_0

    .line 245
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 246
    iget-object v1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->months:[D

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aget-wide v4, v1, v4

    const/4 v1, 0x5

    .line 247
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v6, 0x83d600

    mul-int v1, v1, v6

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v6, 0x57e40

    mul-int v1, v1, v6

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    const/16 v1, 0xc

    .line 248
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x1770

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v0

    .line 249
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget v1, v0, LExtensions/CRunkcclock;->lChrono:I

    int-to-double v6, v1

    iget-object v1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-wide v8, v1, LExtensions/CRunkcclock;->dChronoStart:D

    sub-double/2addr v4, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v6, v4

    double-to-int v1, v6

    iput v1, v0, LExtensions/CRunkcclock;->lChrono:I

    .line 250
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iput-wide v2, v0, LExtensions/CRunkcclock;->dChronoStart:D

    :cond_0
    return-void
.end method

.method private StopCountdown()V
    .locals 10

    .line 299
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-wide v0, v0, LExtensions/CRunkcclock;->dChronoStart:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_0

    .line 301
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 302
    iget-object v1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->months:[D

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aget-wide v4, v1, v4

    const/4 v1, 0x5

    .line 303
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v6, 0x83d600

    mul-int v1, v1, v6

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v6, 0x57e40

    mul-int v1, v1, v6

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    const/16 v1, 0xc

    .line 304
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x1770

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v0

    .line 305
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget v1, v0, LExtensions/CRunkcclock;->lChrono:I

    int-to-double v6, v1

    iget-object v1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-wide v8, v1, LExtensions/CRunkcclock;->dChronoStart:D

    sub-double/2addr v4, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v6, v4

    double-to-int v1, v6

    iput v1, v0, LExtensions/CRunkcclock;->lChrono:I

    .line 306
    iget-object v0, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iput-wide v2, v0, LExtensions/CRunkcclock;->dChronoStart:D

    :cond_0
    return-void
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 124
    :pswitch_0
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetYSize(I)V

    goto/16 :goto_0

    .line 121
    :pswitch_1
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetXSize(I)V

    goto/16 :goto_0

    .line 118
    :pswitch_2
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetYPosition(I)V

    goto/16 :goto_0

    .line 115
    :pswitch_3
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetXPosition(I)V

    goto/16 :goto_0

    .line 112
    :pswitch_4
    invoke-direct {p0}, LExtensions/kcclockActs;->StopCountdown()V

    goto/16 :goto_0

    .line 109
    :pswitch_5
    invoke-direct {p0}, LExtensions/kcclockActs;->StartCountdown()V

    goto/16 :goto_0

    .line 106
    :pswitch_6
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamTime(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetCountdown(I)V

    goto/16 :goto_0

    .line 103
    :pswitch_7
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamPosition(LRunLoop/CRun;I)LParams/CPositionInfo;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetPosition(LParams/CPositionInfo;)V

    goto/16 :goto_0

    .line 100
    :pswitch_8
    invoke-direct {p0}, LExtensions/kcclockActs;->Hide()V

    goto/16 :goto_0

    .line 97
    :pswitch_9
    invoke-direct {p0}, LExtensions/kcclockActs;->Show()V

    goto/16 :goto_0

    .line 94
    :pswitch_a
    invoke-direct {p0}, LExtensions/kcclockActs;->StopChrono()V

    goto :goto_0

    .line 91
    :pswitch_b
    invoke-direct {p0}, LExtensions/kcclockActs;->StartChrono()V

    goto :goto_0

    .line 88
    :pswitch_c
    invoke-direct {p0}, LExtensions/kcclockActs;->ResetChrono()V

    goto :goto_0

    .line 85
    :pswitch_d
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetYear(I)V

    goto :goto_0

    .line 82
    :pswitch_e
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetMonth(I)V

    goto :goto_0

    .line 79
    :pswitch_f
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetDayOfMonth(I)V

    goto :goto_0

    .line 76
    :pswitch_10
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetDayOfWeek(I)V

    goto :goto_0

    .line 73
    :pswitch_11
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetHours(I)V

    goto :goto_0

    .line 70
    :pswitch_12
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetMinutes(I)V

    goto :goto_0

    .line 67
    :pswitch_13
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetSeconds(I)V

    goto :goto_0

    .line 64
    :pswitch_14
    iget-object p1, p0, LExtensions/kcclockActs;->thisObject:LExtensions/CRunkcclock;

    iget-object p1, p1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/kcclockActs;->SetCentiemes(I)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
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
