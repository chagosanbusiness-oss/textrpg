.class public LExtensions/CRunkcclock;
.super LExtensions/CRunExtension;
.source "CRunkcclock.java"


# static fields
.field public static final ANALOG_CLOCK:I = 0x0

.field public static final CALENDAR:I = 0x3

.field public static final CLOCK:I = 0x0

.field public static final COUNTDOWN:I = 0x2

.field public static final DIGITAL_CLOCK:I = 0x1

.field public static final FIXEDDATE:I = 0x2

.field public static final INVISIBLE:I = 0x2

.field public static final LONGDATE:I = 0x1

.field public static final SHORTDATE:I = 0x0

.field public static final STOPWATCH:I = 0x1


# instance fields
.field ADJ:I

.field FORMAT:[Ljava/lang/String;

.field actions:LExtensions/kcclockActs;

.field conditions:LExtensions/kcclockCnds;

.field crAnalogClockHours:I

.field crAnalogClockMinutes:I

.field crAnalogClockSeconds:I

.field crFont:I

.field currentTime:Ljava/util/Calendar;

.field dChronoCounter:D

.field dChronoStart:D

.field expressions:LExtensions/kcclockExpr;

.field initialTime:Ljava/util/Calendar;

.field lChrono:I

.field lCountdownStart:I

.field lastRecordedTime:Ljava/util/Calendar;

.field months:[D

.field sAnalogClockHours:Z

.field sAnalogClockLines:Z

.field sAnalogClockMarkerType:S

.field sAnalogClockMinutes:Z

.field sAnalogClockSeconds:Z

.field sCalendarFormat:S

.field sCalendarType:S

.field sCenterX:S

.field sCenterY:S

.field sClockBorder:Z

.field sClockMode:S

.field sDigitalClockType:S

.field sDisplay:Z

.field sEventCount:S

.field sFont:LServices/CFontInfo;

.field sHourX:S

.field sHourY:S

.field sMinHeight:S

.field sMinWidth:S

.field sMinuteX:S

.field sMinuteY:S

.field sSecondX:S

.field sSecondY:S

.field sType:S

.field sUpdateCounter:S

.field sVisible:Z

.field startTimer:Ljava/util/Calendar;

.field szRoman:[Ljava/lang/String;

.field public tempValue:LExpressions/CValue;

.field textHeight:I

.field textSurface:LOpenGL/CTextSurface;

.field textWidth:I

.field public updateAnalog:Z


# direct methods
.method public constructor <init>()V
    .locals 13

    .line 259
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/16 v0, 0xc

    new-array v0, v0, [D

    .line 170
    fill-array-data v0, :array_0

    iput-object v0, p0, LExtensions/CRunkcclock;->months:[D

    const-string v1, "I"

    const-string v2, "II"

    const-string v3, "III"

    const-string v4, "IV"

    const-string v5, "V"

    const-string v6, "VI"

    const-string v7, "VII"

    const-string v8, "VIII"

    const-string v9, "IX"

    const-string v10, "X"

    const-string v11, "XI"

    const-string v12, "XII"

    .line 185
    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunkcclock;->szRoman:[Ljava/lang/String;

    const-string v1, "dd/MM/yy"

    const-string v2, "d MMMM yyyy"

    const-string v3, "d MMMM, yyyy"

    const-string v4, "MMMM d, yyyy"

    const-string v5, "dd-MMM-yy"

    const-string v6, "MMMM, yy"

    const-string v7, "MMM-yy"

    .line 200
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunkcclock;->FORMAT:[Ljava/lang/String;

    const/4 v0, 0x3

    .line 210
    iput v0, p0, LExtensions/CRunkcclock;->ADJ:I

    .line 260
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LExtensions/CRunkcclock;->tempValue:LExpressions/CValue;

    return-void

    nop

    :array_0
    .array-data 8
        0x0
        0x41afedd400000000L    # 2.6784E8
        0x41be625200000000L    # 5.0976E8
        0x41c72c9e00000000L    # 7.776E8
        0x41d0bcab00000000L    # 1.1232E9
        0x41d370ce80000000L    # 1.30464E9
        0x41d74d9380000000L    # 1.56384E9
        0x41db4b4e00000000L    # 1.83168E9
        0x41df490880000000L    # 2.09952E9
        0x41e192e6c0000000L    # 2.35872E9
        0x41e391c400000000L    # 2.62656E9
        0x41e5802680000000L    # 2.88576E9
    .end array-data
.end method

.method private ComputeDate(SSSSLjava/text/DateFormat;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "sYear",
            "sMonth",
            "sDayOfMonth",
            "sDayOfWeek",
            "df"
        }
    .end annotation

    .line 1121
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p4

    add-int/lit8 p2, p2, -0x1

    .line 1122
    invoke-virtual {p4, p1, p2, p3}, Ljava/util/Calendar;->set(III)V

    .line 1123
    invoke-virtual {p4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p5, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private RunDisplayAnalogTime(IIILServices/CRect;LServices/CRect;)V
    .locals 28
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "sHour",
            "sMinutes",
            "sSeconds",
            "rc",
            "bRect"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p4

    .line 853
    sget-object v9, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const/4 v3, 0x3

    new-array v10, v3, [Landroid/graphics/Point;

    .line 855
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    const/4 v11, 0x0

    aput-object v3, v10, v11

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    const/4 v12, 0x1

    aput-object v3, v10, v12

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    const/4 v13, 0x2

    aput-object v3, v10, v13

    .line 882
    sget-short v14, LServices/CServices;->DT_CENTER:S

    .line 885
    iget v3, v2, LServices/CRect;->right:I

    iget v4, v2, LServices/CRect;->left:I

    sub-int/2addr v3, v4

    iget v4, v2, LServices/CRect;->bottom:I

    iget v5, v2, LServices/CRect;->top:I

    sub-int/2addr v4, v5

    if-le v3, v4, :cond_0

    .line 887
    iget v3, v2, LServices/CRect;->bottom:I

    iget v4, v2, LServices/CRect;->top:I

    sub-int/2addr v3, v4

    div-int/2addr v3, v13

    goto :goto_0

    .line 891
    :cond_0
    iget v3, v2, LServices/CRect;->right:I

    iget v4, v2, LServices/CRect;->left:I

    sub-int/2addr v3, v4

    div-int/2addr v3, v13

    :goto_0
    const/4 v15, -0x1

    add-int/lit8 v8, v3, -0x1

    .line 895
    iget-boolean v3, v0, LExtensions/CRunkcclock;->updateAnalog:Z

    if-eqz v3, :cond_1

    .line 896
    iget-object v3, v0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget-object v3, v3, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    iget-object v4, v0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    invoke-virtual {v4}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-direct {v0, v3, v4}, LExtensions/CRunkcclock;->getAnalogTextHeight(Landroid/graphics/Paint;Landroid/graphics/Typeface;)I

    move-result v3

    iput v3, v0, LExtensions/CRunkcclock;->textHeight:I

    .line 897
    iget-object v3, v0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget-object v3, v3, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    iget-object v4, v0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    invoke-virtual {v4}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    move-result-object v4

    const-string v5, "WW1"

    invoke-direct {v0, v3, v4, v5}, LExtensions/CRunkcclock;->getAnalogTextWidth(Landroid/graphics/Paint;Landroid/graphics/Typeface;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, LExtensions/CRunkcclock;->textWidth:I

    .line 901
    :cond_1
    aget-object v3, v10, v11

    iget v4, v2, LServices/CRect;->bottom:I

    iget v5, v2, LServices/CRect;->top:I

    sub-int/2addr v4, v5

    div-int/2addr v4, v13

    iget v5, v0, LExtensions/CRunkcclock;->textHeight:I

    add-int/2addr v4, v5

    iget v5, v0, LExtensions/CRunkcclock;->ADJ:I

    add-int/2addr v4, v5

    iput v4, v3, Landroid/graphics/Point;->y:I

    .line 902
    aget-object v3, v10, v11

    iget v4, v2, LServices/CRect;->right:I

    iget v2, v2, LServices/CRect;->left:I

    sub-int/2addr v4, v2

    div-int/2addr v4, v13

    iget v2, v0, LExtensions/CRunkcclock;->textWidth:I

    mul-int/lit8 v2, v2, 0x2

    div-int/lit8 v2, v2, 0x4

    add-int/2addr v4, v2

    iput v4, v3, Landroid/graphics/Point;->x:I

    .line 903
    aget-object v2, v10, v11

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-short v2, v2

    iput-short v2, v0, LExtensions/CRunkcclock;->sCenterX:S

    .line 904
    aget-object v2, v10, v11

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-short v2, v2

    iput-short v2, v0, LExtensions/CRunkcclock;->sCenterY:S

    .line 907
    iget-boolean v2, v0, LExtensions/CRunkcclock;->sAnalogClockHours:Z

    const-wide v16, 0x3fe0bc6a7ef9db23L    # 0.523

    const-wide v18, 0x3ff91eb851eb851fL    # 1.57

    if-ne v12, v2, :cond_2

    .line 909
    aget-object v2, v10, v12

    aget-object v3, v10, v11

    iget v3, v3, Landroid/graphics/Point;->x:I

    move/from16 v4, p1

    int-to-double v4, v4

    int-to-double v6, v1

    const-wide/high16 v20, 0x404e000000000000L    # 60.0

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double v6, v6, v20

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    mul-double v4, v4, v16

    sub-double v4, v4, v18

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    move/from16 v20, v14

    int-to-double v13, v8

    const-wide/high16 v21, 0x3ff8000000000000L    # 1.5

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    div-double v13, v13, v21

    mul-double v6, v6, v13

    double-to-int v6, v6

    add-int/2addr v3, v6

    iput v3, v2, Landroid/graphics/Point;->x:I

    .line 910
    aget-object v2, v10, v12

    aget-object v3, v10, v11

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double v4, v4, v13

    double-to-int v4, v4

    add-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Point;->y:I

    .line 911
    aget-object v2, v10, v12

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-short v2, v2

    iput-short v2, v0, LExtensions/CRunkcclock;->sHourX:S

    .line 912
    aget-object v2, v10, v12

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-short v2, v2

    iput-short v2, v0, LExtensions/CRunkcclock;->sHourY:S

    .line 914
    aget-object v2, v10, v11

    iget v3, v2, Landroid/graphics/Point;->x:I

    aget-object v2, v10, v11

    iget v4, v2, Landroid/graphics/Point;->y:I

    aget-object v2, v10, v12

    iget v5, v2, Landroid/graphics/Point;->x:I

    aget-object v2, v10, v12

    iget v6, v2, Landroid/graphics/Point;->y:I

    iget v7, v0, LExtensions/CRunkcclock;->crAnalogClockHours:I

    const/4 v13, 0x2

    move-object v2, v9

    move v14, v8

    move v8, v13

    invoke-virtual/range {v2 .. v8}, LOpenGL/GLRenderer;->renderLine(IIIIII)V

    goto :goto_1

    :cond_2
    move/from16 v20, v14

    move v14, v8

    .line 917
    :goto_1
    iget-boolean v2, v0, LExtensions/CRunkcclock;->sAnalogClockMinutes:Z

    const-wide v21, 0x3fba9fbe76c8b439L    # 0.104

    if-ne v12, v2, :cond_3

    .line 919
    aget-object v2, v10, v12

    aget-object v3, v10, v11

    iget v3, v3, Landroid/graphics/Point;->x:I

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v21

    sub-double v4, v4, v18

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    int-to-double v11, v14

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v11

    double-to-int v1, v6

    add-int/2addr v3, v1

    iput v3, v2, Landroid/graphics/Point;->x:I

    const/4 v1, 0x1

    .line 920
    aget-object v2, v10, v1

    const/4 v3, 0x0

    aget-object v6, v10, v3

    iget v3, v6, Landroid/graphics/Point;->y:I

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v11

    double-to-int v4, v4

    add-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Point;->y:I

    .line 921
    aget-object v2, v10, v1

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-short v2, v2

    iput-short v2, v0, LExtensions/CRunkcclock;->sMinuteX:S

    .line 922
    aget-object v2, v10, v1

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-short v2, v2

    iput-short v2, v0, LExtensions/CRunkcclock;->sMinuteY:S

    const/4 v2, 0x0

    .line 924
    aget-object v3, v10, v2

    iget v3, v3, Landroid/graphics/Point;->x:I

    aget-object v4, v10, v2

    iget v4, v4, Landroid/graphics/Point;->y:I

    aget-object v2, v10, v1

    iget v5, v2, Landroid/graphics/Point;->x:I

    aget-object v2, v10, v1

    iget v6, v2, Landroid/graphics/Point;->y:I

    iget v7, v0, LExtensions/CRunkcclock;->crAnalogClockMinutes:I

    const/4 v11, 0x2

    move-object v1, v9

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v11

    invoke-virtual/range {v1 .. v7}, LOpenGL/GLRenderer;->renderLine(IIIIII)V

    .line 928
    :cond_3
    iget-boolean v1, v0, LExtensions/CRunkcclock;->sAnalogClockSeconds:Z

    const/4 v2, 0x1

    if-ne v2, v1, :cond_4

    .line 930
    aget-object v1, v10, v2

    const/4 v2, 0x0

    aget-object v3, v10, v2

    iget v2, v3, Landroid/graphics/Point;->x:I

    move/from16 v3, p3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v21

    sub-double v3, v3, v18

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    int-to-double v11, v14

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v11

    double-to-int v5, v5

    add-int/2addr v2, v5

    iput v2, v1, Landroid/graphics/Point;->x:I

    const/4 v1, 0x1

    .line 931
    aget-object v2, v10, v1

    const/4 v5, 0x0

    aget-object v6, v10, v5

    iget v5, v6, Landroid/graphics/Point;->y:I

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v11

    double-to-int v3, v3

    add-int/2addr v5, v3

    iput v5, v2, Landroid/graphics/Point;->y:I

    .line 932
    aget-object v2, v10, v1

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-short v2, v2

    iput-short v2, v0, LExtensions/CRunkcclock;->sSecondX:S

    .line 933
    aget-object v2, v10, v1

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-short v2, v2

    iput-short v2, v0, LExtensions/CRunkcclock;->sSecondY:S

    const/4 v2, 0x0

    .line 935
    aget-object v3, v10, v2

    iget v3, v3, Landroid/graphics/Point;->x:I

    aget-object v4, v10, v2

    iget v4, v4, Landroid/graphics/Point;->y:I

    aget-object v2, v10, v1

    iget v5, v2, Landroid/graphics/Point;->x:I

    aget-object v2, v10, v1

    iget v6, v2, Landroid/graphics/Point;->y:I

    iget v7, v0, LExtensions/CRunkcclock;->crAnalogClockSeconds:I

    const/4 v11, 0x2

    move-object v1, v9

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v11

    invoke-virtual/range {v1 .. v7}, LOpenGL/GLRenderer;->renderLine(IIIIII)V

    .line 939
    :cond_4
    iget-boolean v1, v0, LExtensions/CRunkcclock;->sAnalogClockLines:Z

    const/16 v11, 0xd

    const/4 v13, 0x1

    if-ne v13, v1, :cond_5

    const/4 v12, 0x1

    :goto_2
    if-ge v12, v11, :cond_5

    .line 944
    aget-object v1, v10, v13

    const/4 v2, 0x0

    aget-object v3, v10, v2

    iget v2, v3, Landroid/graphics/Point;->x:I

    int-to-double v3, v12

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v16

    sub-double v3, v3, v18

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    move/from16 v21, v12

    int-to-double v11, v14

    const-wide v22, 0x3feccccccccccccdL    # 0.9

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v22, v22, v11

    mul-double v5, v5, v22

    double-to-int v5, v5

    add-int/2addr v2, v5

    iput v2, v1, Landroid/graphics/Point;->x:I

    const/4 v1, 0x1

    .line 945
    aget-object v2, v10, v1

    const/4 v1, 0x0

    aget-object v5, v10, v1

    iget v5, v5, Landroid/graphics/Point;->y:I

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double v6, v6, v22

    double-to-int v6, v6

    add-int/2addr v5, v6

    iput v5, v2, Landroid/graphics/Point;->y:I

    const/4 v2, 0x2

    .line 946
    aget-object v5, v10, v2

    aget-object v6, v10, v1

    iget v6, v6, Landroid/graphics/Point;->x:I

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v11, v11, v22

    mul-double v7, v7, v11

    double-to-int v7, v7

    add-int/2addr v6, v7

    iput v6, v5, Landroid/graphics/Point;->x:I

    .line 947
    aget-object v5, v10, v2

    aget-object v2, v10, v1

    iget v1, v2, Landroid/graphics/Point;->y:I

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double v2, v2, v11

    double-to-int v2, v2

    add-int/2addr v1, v2

    iput v1, v5, Landroid/graphics/Point;->y:I

    const/4 v11, 0x1

    .line 949
    aget-object v1, v10, v11

    iget v2, v1, Landroid/graphics/Point;->x:I

    aget-object v1, v10, v11

    iget v3, v1, Landroid/graphics/Point;->y:I

    const/4 v1, 0x2

    aget-object v4, v10, v1

    iget v4, v4, Landroid/graphics/Point;->x:I

    aget-object v5, v10, v1

    iget v5, v5, Landroid/graphics/Point;->y:I

    iget v6, v0, LExtensions/CRunkcclock;->crFont:I

    const/4 v7, 0x2

    move-object v1, v9

    invoke-virtual/range {v1 .. v7}, LOpenGL/GLRenderer;->renderLine(IIIIII)V

    add-int/lit8 v12, v21, 0x1

    const/16 v11, 0xd

    const/4 v13, 0x1

    goto/16 :goto_2

    :cond_5
    const/4 v11, 0x1

    .line 954
    iget-boolean v1, v0, LExtensions/CRunkcclock;->updateAnalog:Z

    if-nez v1, :cond_6

    iget-short v1, v0, LExtensions/CRunkcclock;->sAnalogClockMarkerType:S

    const/4 v2, 0x2

    if-eq v1, v2, :cond_7

    .line 956
    iget-object v1, v0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v3, v15}, LOpenGL/CTextSurface;->draw(IIII)V

    goto/16 :goto_7

    :cond_6
    const/4 v2, 0x2

    :cond_7
    const/4 v3, 0x0

    .line 958
    iget-short v1, v0, LExtensions/CRunkcclock;->sAnalogClockMarkerType:S

    if-eq v1, v2, :cond_b

    .line 960
    iput-boolean v3, v0, LExtensions/CRunkcclock;->updateAnalog:Z

    .line 962
    new-instance v1, LServices/CRect;

    invoke-direct {v1}, LServices/CRect;-><init>()V

    .line 965
    iget-object v2, v0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    if-nez v2, :cond_8

    return-void

    .line 969
    :cond_8
    invoke-virtual {v2}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    .line 971
    iget-object v2, v0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget v3, v0, LExtensions/CRunkcclock;->crFont:I

    invoke-virtual {v2, v3}, LOpenGL/CTextSurface;->manualClear(I)V

    const/16 v2, 0xd

    const/4 v12, 0x1

    :goto_3
    if-ge v12, v2, :cond_a

    .line 986
    iget-short v3, v0, LExtensions/CRunkcclock;->sAnalogClockMarkerType:S

    if-nez v3, :cond_9

    .line 988
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    .line 992
    :cond_9
    iget-object v3, v0, LExtensions/CRunkcclock;->szRoman:[Ljava/lang/String;

    add-int/lit8 v4, v12, -0x1

    aget-object v3, v3, v4

    :goto_4
    move-object/from16 v22, v3

    const/4 v3, 0x0

    .line 997
    aget-object v4, v10, v3

    iget v3, v4, Landroid/graphics/Point;->x:I

    int-to-double v4, v12

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v16

    sub-double v4, v4, v18

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    int-to-double v8, v14

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v8

    double-to-int v6, v6

    add-int/2addr v3, v6

    const/4 v6, 0x0

    .line 998
    aget-object v7, v10, v6

    iget v7, v7, Landroid/graphics/Point;->y:I

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v8

    double-to-int v4, v4

    add-int/2addr v7, v4

    iget v4, v0, LExtensions/CRunkcclock;->ADJ:I

    sub-int/2addr v7, v4

    packed-switch v12, :pswitch_data_0

    goto/16 :goto_6

    .line 1062
    :pswitch_0
    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    const/4 v5, 0x2

    div-int/2addr v4, v5

    sub-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->left:I

    add-int/lit8 v7, v7, -0x1

    .line 1063
    iput v7, v1, LServices/CRect;->bottom:I

    .line 1064
    iget v3, v1, LServices/CRect;->left:I

    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->right:I

    .line 1065
    iget v3, v1, LServices/CRect;->bottom:I

    iget v4, v0, LExtensions/CRunkcclock;->textHeight:I

    sub-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->top:I

    .line 1066
    sget-short v3, LServices/CServices;->DT_CENTER:S

    goto/16 :goto_5

    .line 1054
    :pswitch_1
    iput v3, v1, LServices/CRect;->right:I

    .line 1055
    iput v7, v1, LServices/CRect;->bottom:I

    .line 1056
    iget v3, v1, LServices/CRect;->right:I

    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    sub-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->left:I

    .line 1057
    iget v3, v1, LServices/CRect;->bottom:I

    iget v4, v0, LExtensions/CRunkcclock;->textHeight:I

    sub-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->top:I

    .line 1058
    sget-short v3, LServices/CServices;->DT_CENTER:S

    goto/16 :goto_5

    :pswitch_2
    add-int/lit8 v3, v3, -0x2

    .line 1045
    iput v3, v1, LServices/CRect;->right:I

    .line 1046
    iget v3, v0, LExtensions/CRunkcclock;->textHeight:I

    const/4 v4, 0x2

    div-int/2addr v3, v4

    sub-int/2addr v7, v3

    iput v7, v1, LServices/CRect;->top:I

    .line 1047
    iget v3, v1, LServices/CRect;->right:I

    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    sub-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->left:I

    .line 1048
    iget v3, v1, LServices/CRect;->top:I

    iget v4, v0, LExtensions/CRunkcclock;->textHeight:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->bottom:I

    .line 1049
    sget-short v3, LServices/CServices;->DT_CENTER:S

    goto/16 :goto_5

    :pswitch_3
    add-int/lit8 v3, v3, -0x1

    .line 1037
    iput v3, v1, LServices/CRect;->right:I

    add-int/lit8 v7, v7, -0x1

    .line 1038
    iput v7, v1, LServices/CRect;->top:I

    .line 1039
    iget v3, v1, LServices/CRect;->right:I

    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    sub-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->left:I

    .line 1040
    iget v3, v1, LServices/CRect;->top:I

    iget v4, v0, LExtensions/CRunkcclock;->textHeight:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->bottom:I

    .line 1041
    sget-short v3, LServices/CServices;->DT_CENTER:S

    goto :goto_5

    .line 1028
    :pswitch_4
    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    const/4 v5, 0x2

    div-int/2addr v4, v5

    sub-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->left:I

    add-int/lit8 v7, v7, 0x1

    .line 1029
    iput v7, v1, LServices/CRect;->top:I

    .line 1030
    iget v3, v1, LServices/CRect;->left:I

    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->right:I

    .line 1031
    iget v3, v1, LServices/CRect;->top:I

    iget v4, v0, LExtensions/CRunkcclock;->textHeight:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->bottom:I

    .line 1032
    sget-short v3, LServices/CServices;->DT_CENTER:S

    goto :goto_5

    .line 1020
    :pswitch_5
    iput v3, v1, LServices/CRect;->left:I

    .line 1021
    iput v7, v1, LServices/CRect;->top:I

    .line 1022
    iget v3, v1, LServices/CRect;->left:I

    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->right:I

    .line 1023
    iget v3, v1, LServices/CRect;->top:I

    iget v4, v0, LExtensions/CRunkcclock;->textHeight:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->bottom:I

    .line 1024
    sget-short v3, LServices/CServices;->DT_LEFT:S

    goto :goto_5

    :pswitch_6
    add-int/lit8 v3, v3, 0x2

    .line 1011
    iput v3, v1, LServices/CRect;->left:I

    .line 1012
    iget v3, v0, LExtensions/CRunkcclock;->textHeight:I

    const/4 v4, 0x2

    div-int/2addr v3, v4

    sub-int/2addr v7, v3

    iput v7, v1, LServices/CRect;->top:I

    .line 1013
    iget v3, v1, LServices/CRect;->left:I

    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->right:I

    .line 1014
    iget v3, v1, LServices/CRect;->top:I

    iget v4, v0, LExtensions/CRunkcclock;->textHeight:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->bottom:I

    .line 1015
    sget-short v3, LServices/CServices;->DT_LEFT:S

    goto :goto_5

    :pswitch_7
    add-int/lit8 v3, v3, 0x1

    .line 1003
    iput v3, v1, LServices/CRect;->left:I

    add-int/lit8 v7, v7, 0x1

    .line 1004
    iput v7, v1, LServices/CRect;->bottom:I

    .line 1005
    iget v3, v1, LServices/CRect;->left:I

    iget v4, v0, LExtensions/CRunkcclock;->textWidth:I

    add-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->right:I

    .line 1006
    iget v3, v1, LServices/CRect;->bottom:I

    iget v4, v0, LExtensions/CRunkcclock;->textHeight:I

    sub-int/2addr v3, v4

    iput v3, v1, LServices/CRect;->top:I

    .line 1007
    sget-short v3, LServices/CServices;->DT_LEFT:S

    :goto_5
    move/from16 v20, v3

    .line 1070
    :goto_6
    new-instance v3, LServices/CRect;

    invoke-direct {v3}, LServices/CRect;-><init>()V

    .line 1072
    iget v4, v1, LServices/CRect;->left:I

    iget v5, v1, LServices/CRect;->right:I

    iget v7, v1, LServices/CRect;->left:I

    sub-int/2addr v5, v7

    const/4 v7, 0x2

    div-int/2addr v5, v7

    add-int/2addr v4, v5

    iget v5, v0, LExtensions/CRunkcclock;->textWidth:I

    div-int/lit8 v5, v5, 0x4

    sub-int/2addr v4, v5

    iput v4, v3, LServices/CRect;->left:I

    .line 1073
    iget v4, v1, LServices/CRect;->top:I

    iget v5, v1, LServices/CRect;->bottom:I

    iget v8, v1, LServices/CRect;->top:I

    sub-int/2addr v5, v8

    div-int/2addr v5, v7

    add-int/2addr v4, v5

    iget v5, v0, LExtensions/CRunkcclock;->textHeight:I

    div-int/2addr v5, v7

    sub-int/2addr v4, v5

    iput v4, v3, LServices/CRect;->top:I

    .line 1074
    iget v4, v3, LServices/CRect;->left:I

    iget v5, v0, LExtensions/CRunkcclock;->textWidth:I

    add-int/2addr v4, v5

    iput v4, v3, LServices/CRect;->right:I

    .line 1075
    iget v4, v3, LServices/CRect;->top:I

    iget v5, v0, LExtensions/CRunkcclock;->textHeight:I

    add-int/2addr v4, v5

    iget v5, v0, LExtensions/CRunkcclock;->ADJ:I

    add-int/2addr v4, v5

    iput v4, v3, LServices/CRect;->bottom:I

    .line 1079
    iget-object v4, v0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    sget-short v5, LServices/CServices;->DT_VCENTER:S

    or-int v5, v20, v5

    sget-short v8, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v5, v8

    int-to-short v5, v5

    iget v8, v0, LExtensions/CRunkcclock;->crFont:I

    iget-object v9, v0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    const/16 v27, 0x0

    move-object/from16 v21, v4

    move/from16 v23, v5

    move-object/from16 v24, v3

    move/from16 v25, v8

    move-object/from16 v26, v9

    invoke-virtual/range {v21 .. v27}, LOpenGL/CTextSurface;->manualDrawText(Ljava/lang/String;SLServices/CRect;ILServices/CFontInfo;Z)V

    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_3

    .line 1087
    :cond_a
    iget-object v1, v0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {v1}, LOpenGL/CTextSurface;->updateTexture()V

    .line 1088
    iget-object v1, v0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, v15}, LOpenGL/CTextSurface;->draw(IIII)V

    :cond_b
    :goto_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private RunDisplayCalendar(Ljava/lang/String;LServices/CRect;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "szDate",
            "rc"
        }
    .end annotation

    .line 1143
    iget-object p2, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget-object v0, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgWidth:I

    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgHeight:I

    invoke-virtual {p2, v0, v1}, LOpenGL/CTextSurface;->setDimension(II)V

    .line 1144
    iget-object p2, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget-object v0, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgWidth:I

    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgHeight:I

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, v2}, LOpenGL/CTextSurface;->resize(IIZ)V

    .line 1145
    iget-object v3, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    sget-short p2, LServices/CServices;->DT_CENTER:S

    sget-short v0, LServices/CServices;->DT_VCENTER:S

    or-int/2addr p2, v0

    int-to-short v5, p2

    iget v6, p0, LExtensions/CRunkcclock;->crFont:I

    iget-object v7, p0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    const/4 v8, 0x0

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, LOpenGL/CTextSurface;->setText(Ljava/lang/String;SILServices/CFontInfo;Z)Z

    .line 1147
    iget-object p1, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    const/4 p2, -0x1

    invoke-virtual {p1, v2, v2, v2, p2}, LOpenGL/CTextSurface;->draw(IIII)V

    return-void
.end method

.method private RunDisplayDigitalTime(Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "szTime"
        }
    .end annotation

    .line 1108
    iget-object v0, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgWidth:I

    iget-object v2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v2, v2, LObjects/CExtension;->hoImgHeight:I

    invoke-virtual {v0, v1, v2}, LOpenGL/CTextSurface;->setDimension(II)V

    .line 1109
    iget-object v0, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgWidth:I

    iget-object v2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v2, v2, LObjects/CExtension;->hoImgHeight:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, LOpenGL/CTextSurface;->resize(IIZ)V

    .line 1110
    iget-object v4, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    sget-short v0, LServices/CServices;->DT_CENTER:S

    sget-short v1, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v0, v1

    int-to-short v6, v0

    iget v7, p0, LExtensions/CRunkcclock;->crFont:I

    iget-object v8, p0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    const/4 v9, 0x0

    move-object v5, p1

    invoke-virtual/range {v4 .. v9}, LOpenGL/CTextSurface;->setText(Ljava/lang/String;SILServices/CFontInfo;Z)Z

    .line 1111
    iget-object p1, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    const/4 v0, -0x1

    invoke-virtual {p1, v3, v3, v3, v0}, LOpenGL/CTextSurface;->draw(IIII)V

    .line 1115
    iget-boolean p1, p0, LExtensions/CRunkcclock;->sClockBorder:Z

    if-eqz p1, :cond_0

    .line 1116
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget p1, p1, LObjects/CExtension;->hoImgWidth:I

    add-int/lit8 v3, p1, -0x2

    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget p1, p1, LObjects/CExtension;->hoImgHeight:I

    add-int/lit8 v4, p1, -0x2

    iget v5, p0, LExtensions/CRunkcclock;->crFont:I

    const/4 v6, 0x2

    invoke-virtual/range {v0 .. v6}, LOpenGL/GLRenderer;->renderRect(IIIIII)V

    :cond_0
    return-void
.end method

.method private getAnalogTextHeight(Landroid/graphics/Paint;Landroid/graphics/Typeface;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "p",
            "t"
        }
    .end annotation

    .line 1216
    iget-object p1, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget-object p1, p1, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    .line 1217
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1218
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1219
    iget p2, p0, LExtensions/CRunkcclock;->crFont:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1220
    invoke-static {p1}, LServices/CServices;->paintTextHeight(Landroid/graphics/Paint;)I

    move-result p1

    return p1
.end method

.method private getAnalogTextWidth(Landroid/graphics/Paint;Landroid/graphics/Typeface;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "p",
            "t",
            "s"
        }
    .end annotation

    .line 1224
    iget-object p1, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    iget-object p1, p1, LOpenGL/CTextSurface;->textPaint:Landroid/text/TextPaint;

    .line 1225
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1226
    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1227
    iget p2, p0, LExtensions/CRunkcclock;->crFont:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1228
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    return p1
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

    .line 1204
    iget-object v0, p0, LExtensions/CRunkcclock;->actions:LExtensions/kcclockActs;

    invoke-virtual {v0, p1, p2}, LExtensions/kcclockActs;->action(ILActions/CActExtension;)V

    return-void
.end method

.method public changeTime(Ljava/util/Date;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "date"
        }
    .end annotation

    .line 376
    iget-object v0, p0, LExtensions/CRunkcclock;->initialTime:Ljava/util/Calendar;

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 377
    iget-object v0, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 378
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunkcclock;->startTimer:Ljava/util/Calendar;

    return-void
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 1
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

    .line 1198
    iget-object v0, p0, LExtensions/CRunkcclock;->conditions:LExtensions/kcclockCnds;

    invoke-virtual {v0, p1, p2}, LExtensions/kcclockCnds;->get(ILConditions/CCndExtension;)Z

    move-result p1

    return p1
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    .line 272
    new-instance p3, LExtensions/kcclockActs;

    invoke-direct {p3, p0}, LExtensions/kcclockActs;-><init>(LExtensions/CRunkcclock;)V

    iput-object p3, p0, LExtensions/CRunkcclock;->actions:LExtensions/kcclockActs;

    .line 273
    new-instance p3, LExtensions/kcclockCnds;

    invoke-direct {p3, p0}, LExtensions/kcclockCnds;-><init>(LExtensions/CRunkcclock;)V

    iput-object p3, p0, LExtensions/CRunkcclock;->conditions:LExtensions/kcclockCnds;

    .line 274
    new-instance p3, LExtensions/kcclockExpr;

    invoke-direct {p3, p0}, LExtensions/kcclockExpr;-><init>(LExtensions/CRunkcclock;)V

    iput-object p3, p0, LExtensions/CRunkcclock;->expressions:LExtensions/kcclockExpr;

    .line 276
    iget-object p3, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v0, p2, LRunLoop/CCreateObjectInfo;->cobX:I

    invoke-virtual {p3, v0}, LObjects/CExtension;->setX(I)V

    .line 277
    iget-object p3, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget p2, p2, LRunLoop/CCreateObjectInfo;->cobY:I

    invoke-virtual {p3, p2}, LObjects/CExtension;->setY(I)V

    .line 278
    iget-object p2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    const/4 p3, 0x0

    iput p3, p2, LObjects/CExtension;->hoImgXSpot:I

    .line 279
    iget-object p2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iput p3, p2, LObjects/CExtension;->hoImgYSpot:I

    .line 280
    iget-object p2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v0

    invoke-virtual {p2, v0}, LObjects/CExtension;->setWidth(I)V

    .line 281
    iget-object p2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v0

    invoke-virtual {p2, v0}, LObjects/CExtension;->setHeight(I)V

    const/16 p2, 0x40

    .line 282
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->skipBytes(I)V

    .line 283
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput-short p2, p0, LExtensions/CRunkcclock;->sType:S

    .line 284
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput-short p2, p0, LExtensions/CRunkcclock;->sClockMode:S

    .line 285
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    const/4 v0, 0x1

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    :goto_0
    iput-boolean p2, p0, LExtensions/CRunkcclock;->sClockBorder:Z

    .line 286
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    const/4 p2, 0x1

    :goto_1
    iput-boolean p2, p0, LExtensions/CRunkcclock;->sAnalogClockLines:Z

    .line 287
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput-short p2, p0, LExtensions/CRunkcclock;->sAnalogClockMarkerType:S

    .line 288
    invoke-virtual {p1}, LServices/CBinaryFile;->readLogFont()LServices/CFontInfo;

    move-result-object p2

    .line 289
    iget v1, p2, LServices/CFontInfo;->lfHeight:I

    const/16 v2, 0x8

    if-ne v1, v2, :cond_2

    iget-object v1, p2, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "SYSTEM"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0xd

    .line 291
    iput v1, p2, LServices/CFontInfo;->lfHeight:I

    const/16 v1, 0x2bc

    .line 292
    iput v1, p2, LServices/CFontInfo;->lfWeight:I

    .line 294
    :cond_2
    iput-object p2, p0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    .line 295
    invoke-virtual {p1}, LServices/CBinaryFile;->readColor()I

    move-result v1

    iput v1, p0, LExtensions/CRunkcclock;->crFont:I

    const/16 v1, 0x28

    .line 296
    invoke-virtual {p1, v1}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    .line 297
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v2

    if-nez v2, :cond_3

    const/4 v2, 0x0

    goto :goto_2

    :cond_3
    const/4 v2, 0x1

    :goto_2
    iput-boolean v2, p0, LExtensions/CRunkcclock;->sAnalogClockSeconds:Z

    .line 298
    invoke-virtual {p1}, LServices/CBinaryFile;->readColor()I

    move-result v2

    iput v2, p0, LExtensions/CRunkcclock;->crAnalogClockSeconds:I

    .line 299
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v2

    if-nez v2, :cond_4

    const/4 v2, 0x0

    goto :goto_3

    :cond_4
    const/4 v2, 0x1

    :goto_3
    iput-boolean v2, p0, LExtensions/CRunkcclock;->sAnalogClockMinutes:Z

    .line 300
    invoke-virtual {p1}, LServices/CBinaryFile;->readColor()I

    move-result v2

    iput v2, p0, LExtensions/CRunkcclock;->crAnalogClockMinutes:I

    .line 301
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v2

    if-nez v2, :cond_5

    const/4 v2, 0x0

    goto :goto_4

    :cond_5
    const/4 v2, 0x1

    :goto_4
    iput-boolean v2, p0, LExtensions/CRunkcclock;->sAnalogClockHours:Z

    .line 302
    invoke-virtual {p1}, LServices/CBinaryFile;->readColor()I

    move-result v2

    iput v2, p0, LExtensions/CRunkcclock;->crAnalogClockHours:I

    .line 303
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v2

    iput-short v2, p0, LExtensions/CRunkcclock;->sDigitalClockType:S

    .line 304
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v2

    iput-short v2, p0, LExtensions/CRunkcclock;->sCalendarType:S

    .line 305
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v2

    iput-short v2, p0, LExtensions/CRunkcclock;->sCalendarFormat:S

    .line 306
    invoke-virtual {p1, v1}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    .line 307
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v1

    .line 308
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v2

    .line 309
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v3

    const v4, 0x57e40

    mul-int v1, v1, v4

    mul-int/lit16 v2, v2, 0x1770

    add-int/2addr v1, v2

    mul-int/lit8 v3, v3, 0x64

    add-int/2addr v1, v3

    .line 310
    iput v1, p0, LExtensions/CRunkcclock;->lCountdownStart:I

    .line 311
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v1

    iput-short v1, p0, LExtensions/CRunkcclock;->sMinWidth:S

    .line 312
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p1

    iput-short p1, p0, LExtensions/CRunkcclock;->sMinHeight:S

    .line 313
    iget-short p1, p0, LExtensions/CRunkcclock;->sType:S

    if-eqz p1, :cond_6

    if-eq p1, v0, :cond_6

    const/4 v1, 0x3

    if-eq p1, v1, :cond_6

    goto :goto_5

    .line 319
    :cond_6
    iput-object p2, p0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    .line 325
    :goto_5
    iput-boolean v0, p0, LExtensions/CRunkcclock;->sVisible:Z

    .line 327
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunkcclock;->initialTime:Ljava/util/Calendar;

    .line 328
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunkcclock;->startTimer:Ljava/util/Calendar;

    .line 329
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    .line 330
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunkcclock;->currentTime:Ljava/util/Calendar;

    const-wide/16 p1, 0x0

    .line 337
    iput-wide p1, p0, LExtensions/CRunkcclock;->dChronoStart:D

    .line 338
    iput p3, p0, LExtensions/CRunkcclock;->lChrono:I

    .line 339
    iput-boolean v0, p0, LExtensions/CRunkcclock;->sDisplay:Z

    .line 341
    new-instance p1, LOpenGL/CTextSurface;

    iget-object p2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-object p2, p2, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p3, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget p3, p3, LObjects/CExtension;->hoImgWidth:I

    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgHeight:I

    invoke-direct {p1, p2, p3, v1}, LOpenGL/CTextSurface;-><init>(LApplication/CRunApp;II)V

    iput-object p1, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    .line 342
    iput-boolean v0, p0, LExtensions/CRunkcclock;->updateAnalog:Z

    return v0
.end method

.method public destroyRunObject(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 350
    iget-boolean p1, p0, LExtensions/CRunkcclock;->sVisible:Z

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 352
    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->redisplay()V

    .line 355
    :cond_0
    iget-object p1, p0, LExtensions/CRunkcclock;->textSurface:LOpenGL/CTextSurface;

    if-eqz p1, :cond_1

    .line 356
    invoke-virtual {p1}, LOpenGL/CTextSurface;->recycle()V

    :cond_1
    return-void
.end method

.method public displayRunObject()V
    .locals 29

    move-object/from16 v6, p0

    .line 460
    sget-object v7, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    .line 462
    iget-object v0, v6, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    .line 463
    new-instance v8, LServices/CRect;

    invoke-direct {v8}, LServices/CRect;-><init>()V

    .line 464
    iget-boolean v1, v6, LExtensions/CRunkcclock;->sVisible:Z

    if-eqz v1, :cond_28

    .line 467
    iget-object v1, v6, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoX:I

    iget v2, v0, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v1, v2

    iput v1, v8, LServices/CRect;->left:I

    .line 468
    iget v1, v8, LServices/CRect;->left:I

    iget-object v2, v6, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v2, v2, LObjects/CExtension;->hoImgWidth:I

    add-int/2addr v1, v2

    iput v1, v8, LServices/CRect;->right:I

    .line 469
    iget-object v1, v6, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoY:I

    iget v0, v0, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v1, v0

    iput v1, v8, LServices/CRect;->top:I

    .line 470
    iget v0, v8, LServices/CRect;->top:I

    iget-object v1, v6, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgHeight:I

    add-int/2addr v0, v1

    iput v0, v8, LServices/CRect;->bottom:I

    .line 472
    iget v0, v8, LServices/CRect;->left:I

    iget v1, v8, LServices/CRect;->top:I

    iget v2, v8, LServices/CRect;->right:I

    iget v3, v8, LServices/CRect;->left:I

    sub-int/2addr v2, v3

    iget v3, v8, LServices/CRect;->bottom:I

    iget v4, v8, LServices/CRect;->top:I

    sub-int/2addr v3, v4

    invoke-virtual {v7, v0, v1, v2, v3}, LOpenGL/GLRenderer;->pushBase(IIII)V

    .line 474
    iget-object v0, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 475
    iget-object v1, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    int-to-short v1, v1

    .line 476
    iget-object v3, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/16 v4, 0xe

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    div-int/lit8 v3, v3, 0xa

    int-to-short v3, v3

    .line 477
    iget-object v4, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/16 v5, 0xc

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    int-to-short v4, v4

    .line 478
    iget-object v9, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/16 v10, 0xd

    invoke-virtual {v9, v10}, Ljava/util/Calendar;->get(I)I

    move-result v9

    int-to-short v9, v9

    .line 479
    iget-object v10, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/4 v11, 0x5

    invoke-virtual {v10, v11}, Ljava/util/Calendar;->get(I)I

    move-result v10

    int-to-short v10, v10

    .line 480
    iget-object v11, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Ljava/util/Calendar;->get(I)I

    move-result v11

    int-to-short v11, v11

    .line 481
    iget-object v13, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/4 v14, 0x2

    invoke-virtual {v13, v14}, Ljava/util/Calendar;->get(I)I

    move-result v13

    add-int/2addr v13, v12

    int-to-short v13, v13

    .line 482
    iget-object v15, v6, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    const/4 v2, 0x7

    invoke-virtual {v15, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    sub-int/2addr v2, v12

    int-to-short v15, v2

    if-nez v1, :cond_0

    .line 484
    iget-short v2, v6, LExtensions/CRunkcclock;->sDigitalClockType:S

    if-ge v2, v14, :cond_0

    const/16 v1, 0xc

    .line 486
    :cond_0
    iget-short v2, v6, LExtensions/CRunkcclock;->sType:S

    const-wide/16 v17, 0x64

    const v19, 0x57e40

    const v20, 0x83d600

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x1770

    const-wide/32 v25, 0x57e40

    const/16 v27, 0x0

    if-eqz v2, :cond_1f

    const/4 v5, 0x3

    if-eq v2, v12, :cond_5

    if-eq v2, v5, :cond_1

    :goto_0
    move-object/from16 v28, v7

    goto/16 :goto_9

    .line 815
    :cond_1
    iget-short v0, v6, LExtensions/CRunkcclock;->sCalendarType:S

    if-eqz v0, :cond_4

    if-eq v0, v12, :cond_3

    if-eq v0, v14, :cond_2

    goto :goto_0

    .line 832
    :cond_2
    new-instance v5, Ljava/text/SimpleDateFormat;

    iget-object v0, v6, LExtensions/CRunkcclock;->FORMAT:[Ljava/lang/String;

    iget-short v1, v6, LExtensions/CRunkcclock;->sCalendarFormat:S

    aget-object v0, v0, v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {v5, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object/from16 v0, p0

    move v1, v11

    move v2, v13

    move v3, v10

    move v4, v15

    .line 833
    invoke-direct/range {v0 .. v5}, LExtensions/CRunkcclock;->ComputeDate(SSSSLjava/text/DateFormat;)Ljava/lang/String;

    move-result-object v0

    .line 836
    invoke-direct {v6, v0, v8}, LExtensions/CRunkcclock;->RunDisplayCalendar(Ljava/lang/String;LServices/CRect;)V

    goto :goto_0

    .line 825
    :cond_3
    invoke-static/range {v27 .. v27}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object v5

    move-object/from16 v0, p0

    move v1, v11

    move v2, v13

    move v3, v10

    move v4, v15

    invoke-direct/range {v0 .. v5}, LExtensions/CRunkcclock;->ComputeDate(SSSSLjava/text/DateFormat;)Ljava/lang/String;

    move-result-object v0

    .line 828
    invoke-direct {v6, v0, v8}, LExtensions/CRunkcclock;->RunDisplayCalendar(Ljava/lang/String;LServices/CRect;)V

    goto :goto_0

    .line 818
    :cond_4
    invoke-static {v5}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object v5

    move-object/from16 v0, p0

    move v1, v11

    move v2, v13

    move v3, v10

    move v4, v15

    invoke-direct/range {v0 .. v5}, LExtensions/CRunkcclock;->ComputeDate(SSSSLjava/text/DateFormat;)Ljava/lang/String;

    move-result-object v0

    .line 821
    invoke-direct {v6, v0, v8}, LExtensions/CRunkcclock;->RunDisplayCalendar(Ljava/lang/String;LServices/CRect;)V

    goto :goto_0

    .line 565
    :cond_5
    iget-short v2, v6, LExtensions/CRunkcclock;->sDigitalClockType:S

    const-string v8, "p.m. "

    const-string v11, "a.m. "

    const-string v15, "%02d:%02d"

    if-eqz v2, :cond_18

    const-string v5, "%02d:%02d:%02d"

    if-eq v2, v12, :cond_10

    if-eq v2, v14, :cond_b

    const/4 v8, 0x3

    if-eq v2, v8, :cond_6

    goto :goto_0

    .line 747
    :cond_6
    iget-short v2, v6, LExtensions/CRunkcclock;->sClockMode:S

    if-nez v2, :cond_8

    if-eqz v0, :cond_7

    const/16 v0, 0xc

    if-ge v1, v0, :cond_7

    add-int/lit8 v1, v1, 0xc

    int-to-short v1, v1

    :cond_7
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 761
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v0, v27

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v0, v12

    invoke-static {v9}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v0, v14

    invoke-static {v5, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 762
    invoke-direct {v6, v0}, LExtensions/CRunkcclock;->RunDisplayDigitalTime(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 769
    :cond_8
    iget-wide v14, v6, LExtensions/CRunkcclock;->dChronoStart:D

    cmpl-double v0, v14, v21

    if-eqz v0, :cond_9

    .line 771
    iget-object v0, v6, LExtensions/CRunkcclock;->months:[D

    sub-int/2addr v13, v12

    aget-wide v21, v0, v13

    mul-int v10, v10, v20

    int-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    add-double v21, v21, v10

    mul-int v1, v1, v19

    int-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v21, v21, v0

    mul-int/lit16 v4, v4, 0x1770

    int-to-double v0, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v21, v21, v0

    mul-int/lit8 v9, v9, 0x64

    int-to-double v0, v9

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v21, v21, v0

    int-to-double v0, v3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v21, v21, v0

    .line 772
    iget v0, v6, LExtensions/CRunkcclock;->lChrono:I

    sub-double v3, v21, v14

    double-to-int v1, v3

    add-int/2addr v0, v1

    goto :goto_1

    .line 776
    :cond_9
    iget v0, v6, LExtensions/CRunkcclock;->lChrono:I

    :goto_1
    const/4 v1, 0x2

    if-ne v1, v2, :cond_a

    .line 782
    iget v1, v6, LExtensions/CRunkcclock;->lCountdownStart:I

    sub-int v0, v1, v0

    if-gez v0, :cond_a

    const/4 v0, 0x0

    :cond_a
    int-to-long v0, v0

    .line 790
    div-long v2, v0, v25

    long-to-int v3, v2

    int-to-long v8, v3

    mul-long v8, v8, v25

    sub-long/2addr v0, v8

    .line 791
    div-long v8, v0, v23

    long-to-int v2, v8

    int-to-long v8, v2

    mul-long v8, v8, v23

    sub-long/2addr v0, v8

    .line 792
    div-long v0, v0, v17

    long-to-int v1, v0

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 802
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v27

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v5, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 803
    invoke-direct {v6, v0}, LExtensions/CRunkcclock;->RunDisplayDigitalTime(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 690
    :cond_b
    iget-short v2, v6, LExtensions/CRunkcclock;->sClockMode:S

    if-nez v2, :cond_d

    if-eqz v0, :cond_c

    const/16 v0, 0xc

    if-ge v1, v0, :cond_c

    add-int/lit8 v1, v1, 0xc

    int-to-short v1, v1

    :cond_c
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 702
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v0, v27

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v0, v12

    invoke-static {v15, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 703
    invoke-direct {v6, v0}, LExtensions/CRunkcclock;->RunDisplayDigitalTime(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_d
    move v14, v13

    .line 711
    iget-wide v12, v6, LExtensions/CRunkcclock;->dChronoStart:D

    cmpl-double v0, v12, v21

    if-eqz v0, :cond_e

    .line 713
    iget-object v0, v6, LExtensions/CRunkcclock;->months:[D

    const/4 v5, 0x1

    add-int/lit8 v8, v14, -0x1

    aget-wide v16, v0, v8

    mul-int v10, v10, v20

    int-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    add-double v16, v16, v10

    mul-int v1, v1, v19

    int-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v16, v16, v0

    mul-int/lit16 v4, v4, 0x1770

    int-to-double v0, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v16, v16, v0

    mul-int/lit8 v9, v9, 0x64

    int-to-double v0, v9

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v16, v16, v0

    int-to-double v0, v3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v16, v16, v0

    .line 714
    iget v0, v6, LExtensions/CRunkcclock;->lChrono:I

    sub-double v3, v16, v12

    double-to-int v1, v3

    add-int/2addr v0, v1

    goto :goto_2

    .line 718
    :cond_e
    iget v0, v6, LExtensions/CRunkcclock;->lChrono:I

    :goto_2
    const/4 v1, 0x2

    if-ne v1, v2, :cond_f

    .line 724
    iget v1, v6, LExtensions/CRunkcclock;->lCountdownStart:I

    sub-int v0, v1, v0

    if-gez v0, :cond_f

    const/4 v0, 0x0

    :cond_f
    int-to-long v0, v0

    .line 732
    div-long v2, v0, v25

    long-to-int v3, v2

    int-to-long v4, v3

    mul-long v4, v4, v25

    sub-long/2addr v0, v4

    .line 733
    div-long v0, v0, v23

    long-to-int v1, v0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 741
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v27

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v15, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 742
    invoke-direct {v6, v0}, LExtensions/CRunkcclock;->RunDisplayDigitalTime(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_10
    move v14, v13

    .line 624
    iget-short v2, v6, LExtensions/CRunkcclock;->sClockMode:S

    if-nez v2, :cond_13

    const/16 v12, 0xc

    if-le v1, v12, :cond_11

    add-int/lit8 v1, v1, -0xc

    int-to-short v1, v1

    :cond_11
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    .line 637
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v2, v27

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v2, v3

    invoke-static {v9}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v2, v3

    if-eqz v0, :cond_12

    goto :goto_3

    :cond_12
    move-object v8, v11

    :goto_3
    const/4 v0, 0x3

    aput-object v8, v2, v0

    const-string v0, "%02d:%02d:%02d %s"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 638
    invoke-direct {v6, v0}, LExtensions/CRunkcclock;->RunDisplayDigitalTime(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 645
    :cond_13
    iget-wide v11, v6, LExtensions/CRunkcclock;->dChronoStart:D

    cmpl-double v0, v11, v21

    if-eqz v0, :cond_14

    .line 647
    iget-object v0, v6, LExtensions/CRunkcclock;->months:[D

    const/4 v8, 0x1

    add-int/lit8 v13, v14, -0x1

    aget-wide v13, v0, v13

    mul-int v10, v10, v20

    move-object/from16 v28, v7

    int-to-double v7, v10

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v7

    mul-int v1, v1, v19

    int-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v0

    mul-int/lit16 v4, v4, 0x1770

    int-to-double v0, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v0

    mul-int/lit8 v9, v9, 0x64

    int-to-double v0, v9

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v0

    int-to-double v0, v3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v0

    .line 648
    iget v0, v6, LExtensions/CRunkcclock;->lChrono:I

    sub-double/2addr v13, v11

    double-to-int v1, v13

    add-int/2addr v0, v1

    goto :goto_4

    :cond_14
    move-object/from16 v28, v7

    .line 652
    iget v0, v6, LExtensions/CRunkcclock;->lChrono:I

    :goto_4
    const/4 v1, 0x2

    if-ne v1, v2, :cond_15

    .line 657
    iget v1, v6, LExtensions/CRunkcclock;->lCountdownStart:I

    sub-int v0, v1, v0

    if-gez v0, :cond_15

    const/4 v0, 0x0

    :cond_15
    int-to-long v0, v0

    .line 664
    div-long v2, v0, v25

    long-to-int v3, v2

    const/16 v2, 0xb

    if-le v3, v2, :cond_16

    add-int/lit8 v3, v3, -0xc

    :cond_16
    int-to-long v7, v3

    mul-long v7, v7, v25

    sub-long/2addr v0, v7

    .line 669
    div-long v7, v0, v23

    long-to-int v2, v7

    int-to-long v7, v2

    mul-long v7, v7, v23

    sub-long/2addr v0, v7

    .line 670
    div-long v0, v0, v17

    long-to-int v1, v0

    const/16 v0, 0xb

    if-le v3, v0, :cond_17

    add-int/lit8 v3, v3, -0xc

    :cond_17
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 684
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v27

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v5, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 685
    invoke-direct {v6, v0}, LExtensions/CRunkcclock;->RunDisplayDigitalTime(Ljava/lang/String;)V

    goto/16 :goto_9

    :cond_18
    move-object/from16 v28, v7

    move v14, v13

    .line 568
    iget-short v2, v6, LExtensions/CRunkcclock;->sClockMode:S

    if-nez v2, :cond_1b

    const/16 v5, 0xc

    if-le v1, v5, :cond_19

    add-int/lit8 v1, v1, -0xc

    int-to-short v1, v1

    :cond_19
    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    .line 579
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v2, v27

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v2, v3

    if-eqz v0, :cond_1a

    goto :goto_5

    :cond_1a
    move-object v8, v11

    :goto_5
    const/4 v0, 0x2

    aput-object v8, v2, v0

    const-string v0, "%02d:%02d %s"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 580
    invoke-direct {v6, v0}, LExtensions/CRunkcclock;->RunDisplayDigitalTime(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 587
    :cond_1b
    iget-wide v7, v6, LExtensions/CRunkcclock;->dChronoStart:D

    cmpl-double v0, v7, v21

    if-eqz v0, :cond_1c

    .line 589
    iget-object v0, v6, LExtensions/CRunkcclock;->months:[D

    const/4 v5, 0x1

    add-int/lit8 v13, v14, -0x1

    aget-wide v11, v0, v13

    mul-int v10, v10, v20

    int-to-double v13, v10

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v11, v13

    mul-int v1, v1, v19

    int-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v11, v0

    mul-int/lit16 v4, v4, 0x1770

    int-to-double v0, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v11, v0

    mul-int/lit8 v9, v9, 0x64

    int-to-double v0, v9

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v11, v0

    int-to-double v0, v3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v11, v0

    .line 590
    iget v0, v6, LExtensions/CRunkcclock;->lChrono:I

    sub-double/2addr v11, v7

    double-to-int v1, v11

    add-int/2addr v0, v1

    goto :goto_6

    .line 594
    :cond_1c
    iget v0, v6, LExtensions/CRunkcclock;->lChrono:I

    :goto_6
    const/4 v1, 0x2

    if-ne v1, v2, :cond_1d

    .line 599
    iget v1, v6, LExtensions/CRunkcclock;->lCountdownStart:I

    sub-int v0, v1, v0

    if-gez v0, :cond_1d

    const/4 v0, 0x0

    :cond_1d
    int-to-long v0, v0

    .line 606
    div-long v2, v0, v25

    long-to-int v3, v2

    const/16 v2, 0xb

    if-le v3, v2, :cond_1e

    add-int/lit8 v3, v3, -0xc

    :cond_1e
    int-to-long v4, v3

    mul-long v4, v4, v25

    sub-long/2addr v0, v4

    .line 611
    div-long v0, v0, v23

    long-to-int v1, v0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 618
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v27

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v15, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 619
    invoke-direct {v6, v0}, LExtensions/CRunkcclock;->RunDisplayDigitalTime(Ljava/lang/String;)V

    goto/16 :goto_9

    :cond_1f
    move-object/from16 v28, v7

    move v14, v13

    .line 489
    iget-short v0, v6, LExtensions/CRunkcclock;->sClockMode:S

    if-nez v0, :cond_22

    const/16 v2, 0xb

    if-le v1, v2, :cond_20

    add-int/lit8 v1, v1, -0xc

    int-to-short v0, v1

    move v1, v0

    .line 495
    :cond_20
    iget-short v0, v6, LExtensions/CRunkcclock;->sAnalogClockMarkerType:S

    const/4 v2, 0x2

    if-eq v0, v2, :cond_21

    .line 497
    new-instance v5, LServices/CRect;

    invoke-direct {v5}, LServices/CRect;-><init>()V

    .line 498
    iget-short v0, v6, LExtensions/CRunkcclock;->sMinWidth:S

    div-int/2addr v0, v2

    iput v0, v5, LServices/CRect;->left:I

    .line 499
    iget v0, v8, LServices/CRect;->right:I

    iget v3, v8, LServices/CRect;->left:I

    sub-int/2addr v0, v3

    iget-short v3, v6, LExtensions/CRunkcclock;->sMinWidth:S

    div-int/2addr v3, v2

    sub-int/2addr v0, v3

    iput v0, v5, LServices/CRect;->right:I

    .line 500
    iget-short v0, v6, LExtensions/CRunkcclock;->sMinHeight:S

    div-int/2addr v0, v2

    iput v0, v5, LServices/CRect;->top:I

    .line 501
    iget v0, v8, LServices/CRect;->bottom:I

    iget v3, v8, LServices/CRect;->top:I

    sub-int/2addr v0, v3

    iget-short v3, v6, LExtensions/CRunkcclock;->sMinHeight:S

    div-int/2addr v3, v2

    sub-int/2addr v0, v3

    iput v0, v5, LServices/CRect;->bottom:I

    move-object/from16 v0, p0

    move v2, v4

    move v3, v9

    move-object v4, v5

    move-object v5, v8

    .line 502
    invoke-direct/range {v0 .. v5}, LExtensions/CRunkcclock;->RunDisplayAnalogTime(IIILServices/CRect;LServices/CRect;)V

    goto/16 :goto_9

    :cond_21
    move-object/from16 v0, p0

    move v2, v4

    move v3, v9

    move-object v4, v8

    move-object v5, v8

    .line 506
    invoke-direct/range {v0 .. v5}, LExtensions/CRunkcclock;->RunDisplayAnalogTime(IIILServices/CRect;LServices/CRect;)V

    goto/16 :goto_9

    .line 515
    :cond_22
    iget-wide v11, v6, LExtensions/CRunkcclock;->dChronoStart:D

    cmpl-double v2, v11, v21

    if-eqz v2, :cond_23

    .line 517
    iget-object v2, v6, LExtensions/CRunkcclock;->months:[D

    const/4 v5, 0x1

    add-int/lit8 v13, v14, -0x1

    aget-wide v13, v2, v13

    mul-int v10, v10, v20

    move-object v5, v8

    int-to-double v7, v10

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v7

    mul-int v1, v1, v19

    int-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v1

    mul-int/lit16 v4, v4, 0x1770

    int-to-double v1, v4

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v1

    mul-int/lit8 v9, v9, 0x64

    int-to-double v1, v9

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v1

    int-to-double v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v13, v1

    .line 518
    iget v1, v6, LExtensions/CRunkcclock;->lChrono:I

    sub-double/2addr v13, v11

    double-to-int v2, v13

    add-int/2addr v1, v2

    goto :goto_7

    :cond_23
    move-object v5, v8

    .line 522
    iget v1, v6, LExtensions/CRunkcclock;->lChrono:I

    :goto_7
    const/4 v2, 0x2

    if-ne v2, v0, :cond_24

    .line 528
    iget v0, v6, LExtensions/CRunkcclock;->lCountdownStart:I

    sub-int/2addr v0, v1

    if-gez v0, :cond_25

    const/4 v0, 0x0

    goto :goto_8

    :cond_24
    move v0, v1

    :cond_25
    :goto_8
    int-to-long v0, v0

    .line 536
    div-long v2, v0, v25

    long-to-int v3, v2

    const/16 v2, 0xb

    if-le v3, v2, :cond_26

    add-int/lit8 v3, v3, -0xc

    :cond_26
    int-to-long v7, v3

    mul-long v7, v7, v25

    sub-long/2addr v0, v7

    .line 541
    div-long v7, v0, v23

    long-to-int v2, v7

    int-to-long v7, v2

    mul-long v7, v7, v23

    sub-long/2addr v0, v7

    .line 542
    div-long v0, v0, v17

    long-to-int v4, v0

    .line 545
    iget-short v0, v6, LExtensions/CRunkcclock;->sAnalogClockMarkerType:S

    const/4 v1, 0x2

    if-eq v0, v1, :cond_27

    .line 547
    new-instance v7, LServices/CRect;

    invoke-direct {v7}, LServices/CRect;-><init>()V

    .line 548
    iget-short v0, v6, LExtensions/CRunkcclock;->sMinWidth:S

    div-int/2addr v0, v1

    iput v0, v7, LServices/CRect;->left:I

    .line 549
    iget v0, v5, LServices/CRect;->right:I

    iget v8, v5, LServices/CRect;->left:I

    sub-int/2addr v0, v8

    iget-short v8, v6, LExtensions/CRunkcclock;->sMinWidth:S

    div-int/2addr v8, v1

    sub-int/2addr v0, v8

    iput v0, v7, LServices/CRect;->right:I

    .line 550
    iget-short v0, v6, LExtensions/CRunkcclock;->sMinHeight:S

    div-int/2addr v0, v1

    iput v0, v7, LServices/CRect;->top:I

    .line 551
    iget v0, v5, LServices/CRect;->bottom:I

    iget v8, v5, LServices/CRect;->top:I

    sub-int/2addr v0, v8

    iget-short v8, v6, LExtensions/CRunkcclock;->sMinHeight:S

    div-int/2addr v8, v1

    sub-int/2addr v0, v8

    iput v0, v7, LServices/CRect;->bottom:I

    move-object/from16 v0, p0

    move v1, v3

    move v3, v4

    move-object v4, v7

    .line 552
    invoke-direct/range {v0 .. v5}, LExtensions/CRunkcclock;->RunDisplayAnalogTime(IIILServices/CRect;LServices/CRect;)V

    goto :goto_9

    :cond_27
    move-object/from16 v0, p0

    move v1, v3

    move v3, v4

    move-object v4, v5

    .line 556
    invoke-direct/range {v0 .. v5}, LExtensions/CRunkcclock;->RunDisplayAnalogTime(IIILServices/CRect;LServices/CRect;)V

    .line 847
    :goto_9
    invoke-virtual/range {v28 .. v28}, LOpenGL/GLRenderer;->popBase()V

    :cond_28
    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 1210
    iget-object v0, p0, LExtensions/CRunkcclock;->expressions:LExtensions/kcclockExpr;

    invoke-virtual {v0, p1}, LExtensions/kcclockExpr;->get(I)LExpressions/CValue;

    move-result-object p1

    return-object p1
.end method

.method public getCurrentTime()Ljava/util/Calendar;
    .locals 5

    .line 367
    iget-object v0, p0, LExtensions/CRunkcclock;->currentTime:Ljava/util/Calendar;

    iget-object v1, p0, LExtensions/CRunkcclock;->initialTime:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    add-long/2addr v1, v3

    iget-object v3, p0, LExtensions/CRunkcclock;->startTimer:Ljava/util/Calendar;

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 368
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 369
    iget-object v1, p0, LExtensions/CRunkcclock;->currentTime:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    return-object v0
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/16 v0, 0x9

    return v0
.end method

.method public getRunObjectFont()LServices/CFontInfo;
    .locals 1

    .line 1155
    iget-object v0, p0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    return-object v0
.end method

.method public getRunObjectTextColor()I
    .locals 1

    .line 1182
    iget v0, p0, LExtensions/CRunkcclock;->crFont:I

    return v0
.end method

.method public handleRunObject()I
    .locals 14

    const/4 v0, 0x0

    .line 386
    iput-short v0, p0, LExtensions/CRunkcclock;->sUpdateCounter:S

    .line 388
    invoke-virtual {p0}, LExtensions/CRunkcclock;->getCurrentTime()Ljava/util/Calendar;

    move-result-object v0

    .line 390
    iget-object v1, p0, LExtensions/CRunkcclock;->months:[D

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    aget-wide v3, v1, v3

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v5

    int-to-double v5, v5

    const-wide v7, 0x41607ac000000000L    # 8640000.0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    add-double/2addr v3, v5

    const/16 v5, 0xb

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    int-to-double v5, v5

    const-wide v7, 0x4115f90000000000L    # 360000.0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    add-double/2addr v3, v5

    const/16 v5, 0xc

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v6

    int-to-double v6, v6

    const-wide v8, 0x40b7700000000000L    # 6000.0

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v8

    add-double/2addr v3, v6

    const/16 v6, 0xd

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v7

    int-to-double v7, v7

    const-wide/high16 v9, 0x4059000000000000L    # 100.0

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    add-double/2addr v3, v7

    const/16 v7, 0xe

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x41200000    # 10.0f

    div-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v7

    .line 391
    iget-wide v7, p0, LExtensions/CRunkcclock;->dChronoCounter:D

    const-wide/16 v9, 0x0

    cmpg-double v11, v3, v7

    if-ltz v11, :cond_0

    const-wide/high16 v11, 0x4069000000000000L    # 200.0

    add-double/2addr v11, v7

    cmpl-double v13, v3, v11

    if-lez v13, :cond_1

    cmpl-double v11, v7, v9

    if-eqz v11, :cond_1

    .line 394
    :cond_0
    iget-wide v11, p0, LExtensions/CRunkcclock;->dChronoStart:D

    cmpl-double v13, v11, v9

    if-eqz v13, :cond_1

    .line 397
    iget v9, p0, LExtensions/CRunkcclock;->lChrono:I

    int-to-long v9, v9

    sub-double/2addr v7, v11

    double-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v9, v7

    long-to-int v7, v9

    iput v7, p0, LExtensions/CRunkcclock;->lChrono:I

    .line 398
    iput-wide v3, p0, LExtensions/CRunkcclock;->dChronoStart:D

    .line 401
    :cond_1
    iput-wide v3, p0, LExtensions/CRunkcclock;->dChronoCounter:D

    .line 402
    iget-short v3, p0, LExtensions/CRunkcclock;->sType:S

    const/4 v4, 0x3

    const/4 v7, 0x1

    const/16 v8, 0xa

    if-eqz v3, :cond_3

    if-eq v3, v7, :cond_3

    if-eq v3, v2, :cond_3

    if-eq v3, v4, :cond_2

    goto/16 :goto_0

    .line 427
    :cond_2
    iget-object v3, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v3, v8}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_4

    .line 429
    iget-object v3, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v8, v4}, Ljava/util/Calendar;->set(II)V

    .line 430
    iget-object v3, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_4

    .line 432
    iget-object v3, p0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rh4EventCount:I

    int-to-short v3, v3

    iput-short v3, p0, LExtensions/CRunkcclock;->sEventCount:S

    .line 433
    iget-object v3, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v1, v4}, Ljava/util/Calendar;->set(II)V

    .line 434
    iget-object v3, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    const/4 v4, 0x4

    iget-object v5, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v5}, LObjects/CExtension;->getEventParam()I

    move-result v5

    invoke-virtual {v3, v4, v5}, LObjects/CExtension;->pushEvent(II)V

    .line 435
    iget-object v3, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_4

    .line 437
    iget-object v3, p0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rh4EventCount:I

    int-to-short v3, v3

    iput-short v3, p0, LExtensions/CRunkcclock;->sEventCount:S

    .line 438
    iget-object v3, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v2, v4}, Ljava/util/Calendar;->set(II)V

    .line 439
    iget-object v2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-object v3, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v3}, LObjects/CExtension;->getEventParam()I

    move-result v3

    invoke-virtual {v2, v1, v3}, LObjects/CExtension;->pushEvent(II)V

    .line 440
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v1, v7}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-eq v1, v2, :cond_4

    .line 442
    iget-object v1, p0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rh4EventCount:I

    int-to-short v1, v1

    iput-short v1, p0, LExtensions/CRunkcclock;->sEventCount:S

    .line 443
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v7, v2}, Ljava/util/Calendar;->set(II)V

    .line 444
    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    const/4 v2, 0x6

    iget-object v3, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v3}, LObjects/CExtension;->getEventParam()I

    move-result v3

    invoke-virtual {v1, v2, v3}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 407
    :cond_3
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-eq v1, v3, :cond_4

    .line 409
    iget-object v1, p0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rh4EventCount:I

    int-to-short v1, v1

    iput-short v1, p0, LExtensions/CRunkcclock;->sEventCount:S

    .line 410
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v1, v6, v3}, Ljava/util/Calendar;->set(II)V

    .line 411
    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-object v3, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v3}, LObjects/CExtension;->getEventParam()I

    move-result v3

    invoke-virtual {v1, v7, v3}, LObjects/CExtension;->pushEvent(II)V

    .line 412
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-eq v1, v3, :cond_4

    .line 414
    iget-object v1, p0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rh4EventCount:I

    int-to-short v1, v1

    iput-short v1, p0, LExtensions/CRunkcclock;->sEventCount:S

    .line 415
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v1, v5, v3}, Ljava/util/Calendar;->set(II)V

    .line 416
    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-object v3, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v3}, LObjects/CExtension;->getEventParam()I

    move-result v3

    invoke-virtual {v1, v2, v3}, LObjects/CExtension;->pushEvent(II)V

    .line 417
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v1, v8}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-eq v1, v2, :cond_4

    .line 419
    iget-object v1, p0, LExtensions/CRunkcclock;->rh:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rh4EventCount:I

    int-to-short v1, v1

    iput-short v1, p0, LExtensions/CRunkcclock;->sEventCount:S

    .line 420
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v8, v2}, Ljava/util/Calendar;->set(II)V

    .line 421
    iget-object v1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-object v2, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {v2}, LObjects/CExtension;->getEventParam()I

    move-result v2

    invoke-virtual {v1, v4, v2}, LObjects/CExtension;->pushEvent(II)V

    .line 453
    :cond_4
    :goto_0
    iget-object v1, p0, LExtensions/CRunkcclock;->lastRecordedTime:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    return v7
.end method

.method pad(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "what",
            "l"
        }
    .end annotation

    .line 55
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 56
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    .line 58
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr p2, v2

    const-string v2, "0000000"

    invoke-virtual {v2, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setRunObjectFont(LServices/CFontInfo;LServices/CRect;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "info",
            "pRc"
        }
    .end annotation

    .line 1163
    iget-short v0, p0, LExtensions/CRunkcclock;->sType:S

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    .line 1166
    :cond_0
    iput-object p1, p0, LExtensions/CRunkcclock;->sFont:LServices/CFontInfo;

    if-eqz p2, :cond_1

    .line 1169
    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v0, p2, LServices/CRect;->right:I

    iget v2, p2, LServices/CRect;->left:I

    sub-int/2addr v0, v2

    iput v0, p1, LObjects/CExtension;->hoImgWidth:I

    .line 1170
    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget v0, p2, LServices/CRect;->bottom:I

    iget p2, p2, LServices/CRect;->top:I

    sub-int/2addr v0, p2

    iput v0, p1, LObjects/CExtension;->hoImgHeight:I

    .line 1172
    :cond_1
    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->modif()V

    .line 1173
    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-object p1, p1, LObjects/CExtension;->roc:LObjects/CRCom;

    iput-boolean v1, p1, LObjects/CRCom;->rcChanged:Z

    :cond_2
    return-void
.end method

.method public setRunObjectTextColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    .line 1190
    iput p1, p0, LExtensions/CRunkcclock;->crFont:I

    .line 1191
    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->modif()V

    .line 1192
    iget-object p1, p0, LExtensions/CRunkcclock;->ho:LObjects/CExtension;

    iget-object p1, p1, LObjects/CExtension;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method
