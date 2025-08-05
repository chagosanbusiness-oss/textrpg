.class public LExtensions/kcclockCnds;
.super Ljava/lang/Object;
.source "kcclockCnds.java"


# static fields
.field static final CND_CMPCHRONO:I = 0x0

.field static final CND_CMPCOUNTDOWN:I = 0x7

.field static final CND_NEWDAY:I = 0x4

.field static final CND_NEWHOUR:I = 0x3

.field static final CND_NEWMINUTE:I = 0x2

.field static final CND_NEWMONTH:I = 0x5

.field static final CND_NEWSECOND:I = 0x1

.field static final CND_NEWYEAR:I = 0x6

.field static final CND_VISIBLE:I = 0x8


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

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    return-void
.end method

.method private CmpChrono(LConditions/CCndExtension;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 79
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-wide v0, v0, LExtensions/CRunkcclock;->dChronoStart:D

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    cmpl-double v5, v0, v3

    if-eqz v5, :cond_0

    .line 81
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 82
    iget-object v1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->months:[D

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    aget-wide v3, v1, v3

    const/4 v1, 0x5

    .line 83
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v5, 0x83d600

    mul-int v1, v1, v5

    int-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v5, 0x57e40

    mul-int v1, v1, v5

    int-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v1, 0xc

    .line 84
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x1770

    int-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    int-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v0

    .line 85
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget-object v1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget v1, v1, LExtensions/CRunkcclock;->lChrono:I

    iget-object v5, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-wide v5, v5, LExtensions/CRunkcclock;->dChronoStart:D

    sub-double/2addr v3, v5

    double-to-int v3, v3

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0xa

    invoke-virtual {p1, v0, v2, v1}, LConditions/CCndExtension;->compareTime(LRunLoop/CRun;II)Z

    move-result p1

    return p1

    .line 89
    :cond_0
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget-object v1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget v1, v1, LExtensions/CRunkcclock;->lChrono:I

    mul-int/lit8 v1, v1, 0xa

    invoke-virtual {p1, v0, v2, v1}, LConditions/CCndExtension;->compareTime(LRunLoop/CRun;II)Z

    move-result p1

    return p1
.end method

.method private CmpCountdown(LConditions/CCndExtension;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 109
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-wide v0, v0, LExtensions/CRunkcclock;->dChronoStart:D

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    cmpl-double v5, v0, v3

    if-eqz v5, :cond_1

    .line 111
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    invoke-virtual {v0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 112
    iget-object v1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->months:[D

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    aget-wide v3, v1, v3

    const/4 v1, 0x5

    .line 113
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v5, 0x83d600

    mul-int v1, v1, v5

    int-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const v5, 0x57e40

    mul-int v1, v1, v5

    int-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v1, 0xc

    .line 114
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x1770

    int-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    int-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v0

    .line 115
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget v0, v0, LExtensions/CRunkcclock;->lCountdownStart:I

    iget-object v1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget v1, v1, LExtensions/CRunkcclock;->lChrono:I

    iget-object v5, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-wide v5, v5, LExtensions/CRunkcclock;->dChronoStart:D

    sub-double/2addr v3, v5

    double-to-int v3, v3

    add-int/2addr v1, v3

    sub-int/2addr v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x0

    .line 126
    :cond_0
    iget-object v1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, v1, v2, v0}, LConditions/CCndExtension;->compareTime(LRunLoop/CRun;II)Z

    move-result p1

    return p1

    .line 119
    :cond_1
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget v0, v0, LExtensions/CRunkcclock;->lCountdownStart:I

    iget-object v1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget v1, v1, LExtensions/CRunkcclock;->lChrono:I

    sub-int/2addr v0, v1

    .line 120
    iget-object v1, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-object v1, v1, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, v1, v2, v0}, LConditions/CCndExtension;->compareTime(LRunLoop/CRun;II)Z

    move-result p1

    return p1
.end method

.method private IsVisible()Z
    .locals 1

    .line 131
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-boolean v0, v0, LExtensions/CRunkcclock;->sVisible:Z

    return v0
.end method

.method private NewSecond()Z
    .locals 3

    .line 95
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-short v0, v0, LObjects/CExtension;->hoFlags:S

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 99
    :cond_0
    iget-object v0, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-object v0, v0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh4EventCount:I

    iget-object v2, p0, LExtensions/kcclockCnds;->thisObject:LExtensions/CRunkcclock;

    iget-short v2, v2, LExtensions/CRunkcclock;->sEventCount:S

    if-ne v0, v2, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public get(ILConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "cnd"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 72
    :pswitch_0
    invoke-direct {p0}, LExtensions/kcclockCnds;->IsVisible()Z

    move-result p1

    return p1

    .line 70
    :pswitch_1
    invoke-direct {p0, p2}, LExtensions/kcclockCnds;->CmpCountdown(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 68
    :pswitch_2
    invoke-direct {p0}, LExtensions/kcclockCnds;->NewSecond()Z

    move-result p1

    return p1

    .line 66
    :pswitch_3
    invoke-direct {p0}, LExtensions/kcclockCnds;->NewSecond()Z

    move-result p1

    return p1

    .line 64
    :pswitch_4
    invoke-direct {p0}, LExtensions/kcclockCnds;->NewSecond()Z

    move-result p1

    return p1

    .line 62
    :pswitch_5
    invoke-direct {p0}, LExtensions/kcclockCnds;->NewSecond()Z

    move-result p1

    return p1

    .line 60
    :pswitch_6
    invoke-direct {p0}, LExtensions/kcclockCnds;->NewSecond()Z

    move-result p1

    return p1

    .line 58
    :pswitch_7
    invoke-direct {p0}, LExtensions/kcclockCnds;->NewSecond()Z

    move-result p1

    return p1

    .line 56
    :pswitch_8
    invoke-direct {p0, p2}, LExtensions/kcclockCnds;->CmpChrono(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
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
