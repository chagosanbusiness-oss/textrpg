.class public LApplication/CJoystick;
.super Ljava/lang/Object;
.source "CJoystick.java"

# interfaces
.implements LRuntime/ITouchAware;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LApplication/CJoystick$CJoystickImage;,
        LApplication/CJoystick$LastJoystickPosition;
    }
.end annotation


# static fields
.field private static COMFORT_FACTOR:D = 0.0

.field private static COMFORT_FACTOR_DPAD:D = 1.15

.field private static COMFORT_FACTOR_JPAD:D = 1.0

.field private static final DEADZONE:F = 0.25f

.field public static final JFLAG_DPAD:I = 0x10

.field public static final JFLAG_FIRE1:I = 0x2

.field public static final JFLAG_FIRE2:I = 0x4

.field public static final JFLAG_JOYSTICK:I = 0x1

.field public static final JFLAG_LEFTHANDED:I = 0x8

.field private static final JOY_ANGLEGAP:I = 0x46

.field public static final JPOS_NOTDEFINED:I = -0x80000000

.field public static final KEY_FIRE1:I = 0x1

.field public static final KEY_FIRE2:I = 0x2

.field public static final KEY_JOYSTICK:I = 0x0

.field public static final KEY_NONE:I = -0x1

.field public static final MAX_TOUCHES:I = 0x3

.field private static nDensityAvg:I

.field private static nDensityDPI:I

.field private static nDensityProm:I


# instance fields
.field public app:LApplication/CRunApp;

.field public bLandScape:Z

.field public fire1D:LApplication/CJoystick$CJoystickImage;

.field public fire1D_height:I

.field public fire1D_width:I

.field public fire1U:LApplication/CJoystick$CJoystickImage;

.field public fire1U_height:I

.field public fire1U_width:I

.field public fire2D:LApplication/CJoystick$CJoystickImage;

.field public fire2D_height:I

.field public fire2D_width:I

.field public fire2U:LApplication/CJoystick$CJoystickImage;

.field public fire2U_height:I

.field public fire2U_width:I

.field public flags:I

.field public imagesX:[I

.field public imagesY:[I

.field public joyBack:LApplication/CJoystick$CJoystickImage;

.field public joyBack_height:I

.field public joyBack_width:I

.field public joyDown:LApplication/CJoystick$CJoystickImage;

.field public joyDownD:LApplication/CJoystick$CJoystickImage;

.field public joyDown_height:I

.field public joyDown_width:I

.field public joyFront:LApplication/CJoystick$CJoystickImage;

.field public joyFront_height:I

.field public joyFront_width:I

.field public joyLeft:LApplication/CJoystick$CJoystickImage;

.field public joyLeftD:LApplication/CJoystick$CJoystickImage;

.field public joyLeft_height:I

.field public joyLeft_width:I

.field public joyRight:LApplication/CJoystick$CJoystickImage;

.field public joyRightD:LApplication/CJoystick$CJoystickImage;

.field public joyRight_height:I

.field public joyRight_width:I

.field public joyUp:LApplication/CJoystick$CJoystickImage;

.field public joyUpD:LApplication/CJoystick$CJoystickImage;

.field public joyUp_height:I

.field public joyUp_width:I

.field private joyanglezone:D

.field private joydeadzone:D

.field private joyradsize:I

.field public joystick:I

.field public joystickX:I

.field public joystickY:I

.field private lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

.field private nScale:F

.field staticPosition:Z

.field public touches:[I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(LApplication/CRunApp;I)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "app",
            "flags"
        }
    .end annotation

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [I

    .line 116
    iput-object v1, p0, LApplication/CJoystick;->imagesX:[I

    new-array v1, v0, [I

    .line 117
    iput-object v1, p0, LApplication/CJoystick;->imagesY:[I

    const/4 v1, 0x0

    .line 125
    iput-boolean v1, p0, LApplication/CJoystick;->staticPosition:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 127
    iput v2, p0, LApplication/CJoystick;->nScale:F

    const-wide/16 v2, 0x0

    .line 132
    iput-wide v2, p0, LApplication/CJoystick;->joydeadzone:D

    .line 133
    iput-wide v2, p0, LApplication/CJoystick;->joyanglezone:D

    .line 134
    iput v1, p0, LApplication/CJoystick;->joyradsize:I

    new-array v2, v0, [I

    .line 138
    iput-object v2, p0, LApplication/CJoystick;->touches:[I

    .line 230
    invoke-static {}, LApplication/CJoystick;->deviceInch()D

    move-result-wide v2

    .line 232
    sget v4, LApplication/CJoystick;->nDensityAvg:I

    int-to-double v4, v4

    const-wide/high16 v6, 0x4054000000000000L    # 80.0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    const-wide/high16 v6, 0x4064000000000000L    # 160.0

    div-double/2addr v4, v6

    const-wide v6, 0x4014666666666666L    # 5.1

    cmpg-double v8, v2, v6

    if-gez v8, :cond_0

    const-wide v2, 0x3fe1eb851eb851ecL    # 0.56

    .line 235
    sget v6, LApplication/CJoystick;->nDensityDPI:I

    int-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v2

    div-double/2addr v6, v4

    double-to-float v2, v6

    iput v2, p0, LApplication/CJoystick;->nScale:F

    goto :goto_0

    :cond_0
    const-wide/high16 v6, 0x4022000000000000L    # 9.0

    cmpl-double v8, v2, v6

    if-lez v8, :cond_1

    const-wide v2, 0x3fe999999999999aL    # 0.8

    .line 239
    sget v6, LApplication/CJoystick;->nDensityDPI:I

    int-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v2

    div-double/2addr v6, v4

    double-to-float v2, v6

    iput v2, p0, LApplication/CJoystick;->nScale:F

    goto :goto_0

    :cond_1
    const-wide v2, 0x3fe3333333333333L    # 0.6

    .line 243
    sget v6, LApplication/CJoystick;->nDensityDPI:I

    int-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v2

    div-double/2addr v6, v4

    double-to-float v2, v6

    iput v2, p0, LApplication/CJoystick;->nScale:F

    .line 246
    :goto_0
    invoke-virtual {p0}, LApplication/CJoystick;->loadImages()V

    .line 247
    iget-object v2, p0, LApplication/CJoystick;->joyUp:LApplication/CJoystick$CJoystickImage;

    if-eqz v2, :cond_2

    and-int/lit8 p2, p2, -0x11

    .line 250
    :cond_2
    iput-object p1, p0, LApplication/CJoystick;->app:LApplication/CRunApp;

    .line 251
    iput p2, p0, LApplication/CJoystick;->flags:I

    .line 253
    iput v1, p0, LApplication/CJoystick;->joystickX:I

    .line 254
    iput v1, p0, LApplication/CJoystick;->joystickY:I

    .line 256
    iput v1, p0, LApplication/CJoystick;->joyradsize:I

    new-array p1, v0, [LApplication/CJoystick$LastJoystickPosition;

    .line 258
    iput-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    .line 260
    new-instance v0, LApplication/CJoystick$LastJoystickPosition;

    invoke-direct {v0, p0}, LApplication/CJoystick$LastJoystickPosition;-><init>(LApplication/CJoystick;)V

    aput-object v0, p1, v1

    .line 261
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    new-instance v0, LApplication/CJoystick$LastJoystickPosition;

    invoke-direct {v0, p0}, LApplication/CJoystick$LastJoystickPosition;-><init>(LApplication/CJoystick;)V

    const/4 v2, 0x1

    aput-object v0, p1, v2

    .line 262
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    new-instance v0, LApplication/CJoystick$LastJoystickPosition;

    invoke-direct {v0, p0}, LApplication/CJoystick$LastJoystickPosition;-><init>(LApplication/CJoystick;)V

    const/4 v3, 0x2

    aput-object v0, p1, v3

    .line 264
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v1

    iput v2, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 265
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v1

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    const/high16 v4, -0x80000000

    aput v4, v0, v1

    iput v4, p1, LApplication/CJoystick$LastJoystickPosition;->posX:I

    .line 266
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v1

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aput v4, v0, v1

    iput v4, p1, LApplication/CJoystick$LastJoystickPosition;->posY:I

    .line 268
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v2

    iput v3, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 269
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aput v4, v0, v2

    iput v4, p1, LApplication/CJoystick$LastJoystickPosition;->posX:I

    .line 270
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aput v4, v0, v2

    iput v4, p1, LApplication/CJoystick$LastJoystickPosition;->posY:I

    .line 272
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v3

    const/4 v0, 0x4

    iput v0, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 273
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v3

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aput v4, v0, v3

    iput v4, p1, LApplication/CJoystick$LastJoystickPosition;->posX:I

    .line 274
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v3

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aput v4, v0, v3

    iput v4, p1, LApplication/CJoystick$LastJoystickPosition;->posY:I

    and-int/lit8 p1, p2, 0x10

    if-eqz p1, :cond_3

    .line 279
    iget p1, p0, LApplication/CJoystick;->joyLeft_width:I

    mul-int p1, p1, p1

    iget p2, p0, LApplication/CJoystick;->joyUp_height:I

    mul-int p2, p2, p2

    add-int/2addr p1, p2

    int-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    iput p1, p0, LApplication/CJoystick;->joyradsize:I

    .line 280
    sget-wide p1, LApplication/CJoystick;->COMFORT_FACTOR_DPAD:D

    sput-wide p1, LApplication/CJoystick;->COMFORT_FACTOR:D

    goto :goto_1

    .line 284
    :cond_3
    iget p1, p0, LApplication/CJoystick;->joyBack_width:I

    div-int/lit8 p2, p1, 0x2

    mul-int p2, p2, p1

    div-int/2addr p2, v3

    iget p1, p0, LApplication/CJoystick;->joyBack_height:I

    div-int/lit8 v0, p1, 0x2

    mul-int v0, v0, p1

    div-int/2addr v0, v3

    add-int/2addr p2, v0

    int-to-double p1, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    iput p1, p0, LApplication/CJoystick;->joyradsize:I

    .line 285
    sget-wide p1, LApplication/CJoystick;->COMFORT_FACTOR_JPAD:D

    sput-wide p1, LApplication/CJoystick;->COMFORT_FACTOR:D

    :goto_1
    const/high16 p1, 0x3e800000    # 0.25f

    .line 287
    iget p2, p0, LApplication/CJoystick;->joyradsize:I

    int-to-float p2, p2

    mul-float p2, p2, p1

    float-to-double p1, p2

    iput-wide p1, p0, LApplication/CJoystick;->joydeadzone:D

    const-wide p1, 0x3ff38c35418a5bf6L    # 1.2217304763960306

    .line 290
    iput-wide p1, p0, LApplication/CJoystick;->joyanglezone:D

    .line 292
    iget-object p1, p0, LApplication/CJoystick;->touches:[I

    array-length p1, p1

    :goto_2
    if-ge v1, p1, :cond_4

    .line 294
    iget-object p2, p0, LApplication/CJoystick;->touches:[I

    const/4 v0, -0x1

    aput v0, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method

.method private InsideZone(DDD)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "angle",
            "angle_ref",
            "gap"
        }
    .end annotation

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    div-double/2addr p5, v0

    sub-double v0, p3, p5

    cmpl-double v2, p1, v0

    if-lez v2, :cond_0

    add-double/2addr p3, p5

    cmpg-double p5, p1, p3

    if-gez p5, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static deviceInch()D
    .locals 7

    .line 146
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 147
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 149
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 150
    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 152
    iget v3, v0, Landroid/util/DisplayMetrics;->xdpi:F

    .line 153
    iget v4, v0, Landroid/util/DisplayMetrics;->ydpi:F

    int-to-float v1, v1

    div-float/2addr v1, v3

    float-to-double v5, v1

    int-to-float v1, v2

    div-float/2addr v1, v4

    float-to-double v1, v1

    .line 158
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v5

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v1

    add-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    .line 160
    sput v3, LApplication/CJoystick;->nDensityProm:I

    .line 161
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    sput v0, LApplication/CJoystick;->nDensityDPI:I

    .line 162
    sget v3, LApplication/CJoystick;->nDensityProm:I

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, LApplication/CJoystick;->nDensityAvg:I

    return-wide v1
.end method

.method private moveJoystick(II)V
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    move-object v7, p0

    .line 704
    iget-object v0, v7, LApplication/CJoystick;->imagesX:[I

    const/4 v8, 0x0

    aget v0, v0, v8

    sub-int v0, p1, v0

    iput v0, v7, LApplication/CJoystick;->joystickX:I

    .line 705
    iget-object v1, v7, LApplication/CJoystick;->imagesY:[I

    aget v1, v1, v8

    sub-int v1, p2, v1

    iput v1, v7, LApplication/CJoystick;->joystickY:I

    .line 707
    iget v2, v7, LApplication/CJoystick;->flags:I

    and-int/lit8 v2, v2, 0x10

    const/4 v9, 0x4

    if-nez v2, :cond_3

    .line 709
    iget v2, v7, LApplication/CJoystick;->joyBack_width:I

    neg-int v3, v2

    div-int/2addr v3, v9

    if-ge v0, v3, :cond_0

    neg-int v0, v2

    .line 710
    div-int/2addr v0, v9

    iput v0, v7, LApplication/CJoystick;->joystickX:I

    .line 711
    :cond_0
    iget v0, v7, LApplication/CJoystick;->joystickX:I

    div-int/lit8 v3, v2, 0x4

    if-le v0, v3, :cond_1

    .line 712
    div-int/2addr v2, v9

    iput v2, v7, LApplication/CJoystick;->joystickX:I

    .line 713
    :cond_1
    iget v0, v7, LApplication/CJoystick;->joyBack_height:I

    neg-int v2, v0

    div-int/2addr v2, v9

    if-ge v1, v2, :cond_2

    neg-int v1, v0

    .line 714
    div-int/2addr v1, v9

    iput v1, v7, LApplication/CJoystick;->joystickY:I

    .line 715
    :cond_2
    iget v1, v7, LApplication/CJoystick;->joystickY:I

    div-int/lit8 v2, v0, 0x4

    if-le v1, v2, :cond_3

    .line 716
    div-int/2addr v0, v9

    iput v0, v7, LApplication/CJoystick;->joystickY:I

    .line 719
    :cond_3
    iget v0, v7, LApplication/CJoystick;->joystick:I

    and-int/lit16 v0, v0, 0xf0

    iput v0, v7, LApplication/CJoystick;->joystick:I

    .line 721
    iget v0, v7, LApplication/CJoystick;->joystickX:I

    mul-int v0, v0, v0

    iget v1, v7, LApplication/CJoystick;->joystickY:I

    mul-int v1, v1, v1

    add-int/2addr v0, v1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 724
    iget v2, v7, LApplication/CJoystick;->joystickY:I

    int-to-double v2, v2

    iget v4, v7, LApplication/CJoystick;->joystickX:I

    int-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    sub-double v2, v4, v2

    rem-double v10, v2, v4

    .line 727
    iget-wide v2, v7, LApplication/CJoystick;->joydeadzone:D

    cmpl-double v4, v0, v2

    if-lez v4, :cond_d

    iget v2, v7, LApplication/CJoystick;->joyradsize:I

    int-to-double v2, v2

    sget-wide v4, LApplication/CJoystick;->COMFORT_FACTOR:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    cmpg-double v4, v0, v2

    if-gtz v4, :cond_d

    .line 729
    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    iget v2, v7, LApplication/CJoystick;->joyradsize:I

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, v7, LApplication/CJoystick;->joystickX:I

    .line 730
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    iget v4, v7, LApplication/CJoystick;->joyradsize:I

    neg-int v4, v4

    int-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v4

    div-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, v7, LApplication/CJoystick;->joystickY:I

    const-wide/16 v0, 0x0

    cmpl-double v2, v10, v0

    if-ltz v2, :cond_c

    const-wide/16 v3, 0x0

    .line 739
    iget-wide v5, v7, LApplication/CJoystick;->joyanglezone:D

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-nez v0, :cond_b

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    iget-wide v5, v7, LApplication/CJoystick;->joyanglezone:D

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_0

    :cond_4
    const-wide v3, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 744
    iget-wide v5, v7, LApplication/CJoystick;->joyanglezone:D

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v8, 0x1

    goto/16 :goto_1

    :cond_5
    const-wide v3, 0x400921fb54442d18L    # Math.PI

    .line 749
    iget-wide v5, v7, LApplication/CJoystick;->joyanglezone:D

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v8, 0x4

    goto/16 :goto_1

    :cond_6
    const-wide v3, 0x4012d97c7f3321d2L    # 4.71238898038469

    .line 754
    iget-wide v5, v7, LApplication/CJoystick;->joyanglezone:D

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v8, 0x2

    goto :goto_1

    :cond_7
    const-wide v3, 0x3fe921fb54442d18L    # 0.7853981633974483

    .line 759
    iget-wide v0, v7, LApplication/CJoystick;->joyanglezone:D

    const-wide v12, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double v5, v12, v0

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v8, 0x9

    goto :goto_1

    :cond_8
    const-wide v3, 0x4002d97c7f3321d2L    # 2.356194490192345

    .line 764
    iget-wide v0, v7, LApplication/CJoystick;->joyanglezone:D

    sub-double v5, v12, v0

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v8, 0x5

    goto :goto_1

    :cond_9
    const-wide v3, 0x400f6a7a2955385eL    # 3.9269908169872414

    .line 769
    iget-wide v0, v7, LApplication/CJoystick;->joyanglezone:D

    sub-double v5, v12, v0

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v8, 0x6

    goto :goto_1

    :cond_a
    const-wide v3, 0x4015fdbbe9bba775L    # 5.497787143782138

    .line 774
    iget-wide v0, v7, LApplication/CJoystick;->joyanglezone:D

    sub-double v5, v12, v0

    move-object v0, p0

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, LApplication/CJoystick;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v8, 0xa

    goto :goto_1

    :cond_b
    :goto_0
    const/16 v8, 0x8

    .line 784
    :cond_c
    :goto_1
    iget v0, v7, LApplication/CJoystick;->joystick:I

    or-int/2addr v0, v8

    iput v0, v7, LApplication/CJoystick;->joystick:I

    :cond_d
    return-void
.end method


# virtual methods
.method public draw()V
    .locals 14

    .line 451
    sget-object v9, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    .line 453
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x1000

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v0, :cond_0

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    .line 455
    :goto_0
    invoke-virtual {v9}, LOpenGL/GLRenderer;->beginWholeScreenDraw()V

    .line 457
    iget v0, p0, LApplication/CJoystick;->flags:I

    and-int/lit8 v1, v0, 0x1

    const/4 v13, 0x2

    if-eqz v1, :cond_6

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_5

    .line 461
    iget v0, p0, LApplication/CJoystick;->joystick:I

    and-int/2addr v0, v10

    if-eqz v0, :cond_1

    .line 464
    iget-object v1, p0, LApplication/CJoystick;->joyUpD:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v11

    iget v5, p0, LApplication/CJoystick;->joyUp_width:I

    div-int/lit8 v2, v5, 0x2

    sub-int v3, v0, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v11

    iget v6, p0, LApplication/CJoystick;->joyUp_height:I

    sub-int v4, v0, v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    goto :goto_1

    .line 469
    :cond_1
    iget-object v1, p0, LApplication/CJoystick;->joyUp:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v11

    iget v5, p0, LApplication/CJoystick;->joyUp_width:I

    div-int/lit8 v2, v5, 0x2

    sub-int v3, v0, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v11

    iget v6, p0, LApplication/CJoystick;->joyUp_height:I

    sub-int v4, v0, v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    .line 471
    :goto_1
    iget v0, p0, LApplication/CJoystick;->joystick:I

    and-int/2addr v0, v13

    if-eqz v0, :cond_2

    .line 474
    iget-object v1, p0, LApplication/CJoystick;->joyDownD:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v11

    iget v5, p0, LApplication/CJoystick;->joyDown_width:I

    div-int/lit8 v2, v5, 0x2

    sub-int v3, v0, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v4, v0, v11

    iget v6, p0, LApplication/CJoystick;->joyDown_height:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    goto :goto_2

    .line 479
    :cond_2
    iget-object v1, p0, LApplication/CJoystick;->joyDown:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v11

    iget v5, p0, LApplication/CJoystick;->joyDown_width:I

    div-int/lit8 v2, v5, 0x2

    sub-int v3, v0, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v4, v0, v11

    iget v6, p0, LApplication/CJoystick;->joyDown_height:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    .line 481
    :goto_2
    iget v0, p0, LApplication/CJoystick;->joystick:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_3

    .line 484
    iget-object v1, p0, LApplication/CJoystick;->joyLeftD:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v11

    iget v5, p0, LApplication/CJoystick;->joyLeft_width:I

    sub-int v3, v0, v5

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v11

    iget v6, p0, LApplication/CJoystick;->joyLeft_height:I

    div-int/lit8 v2, v6, 0x2

    sub-int v4, v0, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    goto :goto_3

    .line 489
    :cond_3
    iget-object v1, p0, LApplication/CJoystick;->joyLeft:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v11

    iget v5, p0, LApplication/CJoystick;->joyLeft_width:I

    sub-int v3, v0, v5

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v11

    iget v6, p0, LApplication/CJoystick;->joyLeft_height:I

    div-int/lit8 v2, v6, 0x2

    sub-int v4, v0, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    .line 491
    :goto_3
    iget v0, p0, LApplication/CJoystick;->joystick:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_4

    .line 494
    iget-object v1, p0, LApplication/CJoystick;->joyRightD:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v3, v0, v11

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v11

    iget v2, p0, LApplication/CJoystick;->joyLeft_height:I

    div-int/2addr v2, v13

    sub-int v4, v0, v2

    iget v5, p0, LApplication/CJoystick;->joyRight_width:I

    iget v6, p0, LApplication/CJoystick;->joyRight_height:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    goto :goto_4

    .line 499
    :cond_4
    iget-object v1, p0, LApplication/CJoystick;->joyRight:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v3, v0, v11

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v11

    iget v2, p0, LApplication/CJoystick;->joyLeft_height:I

    div-int/2addr v2, v13

    sub-int v4, v0, v2

    iget v5, p0, LApplication/CJoystick;->joyRight_width:I

    iget v6, p0, LApplication/CJoystick;->joyRight_height:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    goto :goto_4

    .line 505
    :cond_5
    iget-object v1, p0, LApplication/CJoystick;->joyBack:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v11

    iget v5, p0, LApplication/CJoystick;->joyBack_width:I

    div-int/lit8 v2, v5, 0x2

    sub-int v3, v0, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v11

    iget v6, p0, LApplication/CJoystick;->joyBack_height:I

    div-int/lit8 v2, v6, 0x2

    sub-int v4, v0, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    .line 507
    iget-object v1, p0, LApplication/CJoystick;->joyFront:LApplication/CJoystick$CJoystickImage;

    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v11

    iget v2, p0, LApplication/CJoystick;->joystickX:I

    add-int/2addr v0, v2

    iget v5, p0, LApplication/CJoystick;->joyFront_width:I

    div-int/lit8 v2, v5, 0x2

    sub-int v3, v0, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v11

    iget v2, p0, LApplication/CJoystick;->joystickY:I

    add-int/2addr v0, v2

    iget v6, p0, LApplication/CJoystick;->joyFront_height:I

    div-int/lit8 v2, v6, 0x2

    sub-int v4, v0, v2

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    .line 510
    :cond_6
    :goto_4
    iget v0, p0, LApplication/CJoystick;->flags:I

    and-int/2addr v0, v13

    if-eqz v0, :cond_8

    .line 515
    iget v0, p0, LApplication/CJoystick;->joystick:I

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_7

    .line 517
    iget-object v0, p0, LApplication/CJoystick;->fire1U:LApplication/CJoystick$CJoystickImage;

    .line 519
    iget v1, p0, LApplication/CJoystick;->fire1U_width:I

    .line 520
    iget v2, p0, LApplication/CJoystick;->fire1U_height:I

    goto :goto_5

    .line 524
    :cond_7
    iget-object v0, p0, LApplication/CJoystick;->fire1D:LApplication/CJoystick$CJoystickImage;

    .line 526
    iget v1, p0, LApplication/CJoystick;->fire1D_width:I

    .line 527
    iget v2, p0, LApplication/CJoystick;->fire1D_height:I

    :goto_5
    move v5, v1

    move v6, v2

    move-object v1, v0

    .line 530
    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v10

    div-int/lit8 v2, v5, 0x2

    sub-int v3, v0, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v10

    div-int/lit8 v2, v6, 0x2

    sub-int v4, v0, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    .line 532
    :cond_8
    iget v0, p0, LApplication/CJoystick;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_a

    .line 537
    iget v0, p0, LApplication/CJoystick;->joystick:I

    and-int/lit8 v0, v0, 0x20

    if-nez v0, :cond_9

    .line 539
    iget-object v0, p0, LApplication/CJoystick;->fire2U:LApplication/CJoystick$CJoystickImage;

    .line 541
    iget v1, p0, LApplication/CJoystick;->fire2U_width:I

    .line 542
    iget v2, p0, LApplication/CJoystick;->fire2U_height:I

    goto :goto_6

    .line 546
    :cond_9
    iget-object v0, p0, LApplication/CJoystick;->fire2D:LApplication/CJoystick$CJoystickImage;

    .line 548
    iget v1, p0, LApplication/CJoystick;->fire2D_width:I

    .line 549
    iget v2, p0, LApplication/CJoystick;->fire2D_height:I

    :goto_6
    move v5, v1

    move v6, v2

    move-object v1, v0

    .line 553
    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v0, v0, v13

    div-int/lit8 v2, v5, 0x2

    sub-int v3, v0, v2

    iget-object v0, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, v0, v13

    div-int/lit8 v2, v6, 0x2

    sub-int v4, v0, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    move v2, v12

    invoke-virtual/range {v0 .. v8}, LOpenGL/GLRenderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    .line 556
    :cond_a
    invoke-virtual {v9}, LOpenGL/GLRenderer;->endWholeScreenDraw()V

    return-void
.end method

.method public endTouch(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_4

    .line 626
    iget-object v2, p0, LApplication/CJoystick;->touches:[I

    aget v3, v2, v1

    if-ne v3, p1, :cond_3

    const/4 p1, -0x1

    .line 628
    aput p1, v2, v1

    if-eqz v1, :cond_2

    const/4 p1, 0x1

    if-eq v1, p1, :cond_1

    const/4 p1, 0x2

    if-eq v1, p1, :cond_0

    goto :goto_1

    .line 640
    :cond_0
    iget p1, p0, LApplication/CJoystick;->joystick:I

    and-int/lit8 p1, p1, -0x21

    iput p1, p0, LApplication/CJoystick;->joystick:I

    goto :goto_1

    .line 637
    :cond_1
    iget p1, p0, LApplication/CJoystick;->joystick:I

    and-int/lit8 p1, p1, -0x11

    iput p1, p0, LApplication/CJoystick;->joystick:I

    goto :goto_1

    .line 632
    :cond_2
    iput v0, p0, LApplication/CJoystick;->joystickX:I

    .line 633
    iput v0, p0, LApplication/CJoystick;->joystickY:I

    .line 634
    iget p1, p0, LApplication/CJoystick;->joystick:I

    and-int/lit16 p1, p1, 0xf0

    iput p1, p0, LApplication/CJoystick;->joystick:I

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method public getKey(II)I
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    .line 650
    iget v0, p0, LApplication/CJoystick;->flags:I

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x2

    if-eqz v1, :cond_1

    and-int/lit8 v1, v0, 0x10

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 654
    iget-object v1, p0, LApplication/CJoystick;->imagesX:[I

    aget v4, v1, v3

    iget v5, p0, LApplication/CJoystick;->joyLeft_width:I

    sub-int/2addr v4, v5

    if-lt p1, v4, :cond_1

    aget v1, v1, v3

    iget v4, p0, LApplication/CJoystick;->joyRight_width:I

    add-int/2addr v1, v4

    if-ge p1, v1, :cond_1

    .line 656
    iget-object v1, p0, LApplication/CJoystick;->imagesY:[I

    aget v4, v1, v3

    iget v5, p0, LApplication/CJoystick;->joyUp_height:I

    sub-int/2addr v4, v5

    if-le p2, v4, :cond_1

    aget v1, v1, v3

    iget v4, p0, LApplication/CJoystick;->joyDown_height:I

    add-int/2addr v1, v4

    if-ge p2, v1, :cond_1

    return v3

    .line 664
    :cond_0
    iget-object v1, p0, LApplication/CJoystick;->imagesX:[I

    aget v4, v1, v3

    iget v5, p0, LApplication/CJoystick;->joyBack_width:I

    div-int/lit8 v6, v5, 0x2

    sub-int/2addr v4, v6

    if-lt p1, v4, :cond_1

    aget v1, v1, v3

    div-int/2addr v5, v2

    add-int/2addr v1, v5

    if-ge p1, v1, :cond_1

    .line 666
    iget-object v1, p0, LApplication/CJoystick;->imagesY:[I

    aget v4, v1, v3

    iget v5, p0, LApplication/CJoystick;->joyBack_height:I

    div-int/lit8 v6, v5, 0x2

    sub-int/2addr v4, v6

    if-le p2, v4, :cond_1

    aget v1, v1, v3

    div-int/2addr v5, v2

    add-int/2addr v1, v5

    if-ge p2, v1, :cond_1

    return v3

    :cond_1
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_2

    .line 675
    iget-object v1, p0, LApplication/CJoystick;->imagesX:[I

    const/4 v3, 0x1

    aget v4, v1, v3

    iget v5, p0, LApplication/CJoystick;->fire1U_width:I

    div-int/lit8 v6, v5, 0x2

    sub-int/2addr v4, v6

    if-lt p1, v4, :cond_2

    aget v1, v1, v3

    div-int/2addr v5, v2

    add-int/2addr v1, v5

    if-ge p1, v1, :cond_2

    .line 677
    iget-object v1, p0, LApplication/CJoystick;->imagesY:[I

    aget v4, v1, v3

    iget v5, p0, LApplication/CJoystick;->fire1U_height:I

    div-int/lit8 v6, v5, 0x2

    sub-int/2addr v4, v6

    if-le p2, v4, :cond_2

    aget v1, v1, v3

    div-int/2addr v5, v2

    add-int/2addr v1, v5

    if-ge p2, v1, :cond_2

    return v3

    :cond_2
    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_3

    .line 685
    iget-object v0, p0, LApplication/CJoystick;->imagesX:[I

    aget v1, v0, v2

    iget v3, p0, LApplication/CJoystick;->fire2U_width:I

    div-int/lit8 v4, v3, 0x2

    sub-int/2addr v1, v4

    if-lt p1, v1, :cond_3

    aget v0, v0, v2

    div-int/2addr v3, v2

    add-int/2addr v0, v3

    if-ge p1, v0, :cond_3

    .line 687
    iget-object p1, p0, LApplication/CJoystick;->imagesY:[I

    aget v0, p1, v2

    iget v1, p0, LApplication/CJoystick;->fire2U_height:I

    div-int/lit8 v3, v1, 0x2

    sub-int/2addr v0, v3

    if-le p2, v0, :cond_3

    aget p1, p1, v2

    div-int/2addr v1, v2

    add-int/2addr p1, v1

    if-ge p2, p1, :cond_3

    return v2

    :cond_3
    const/4 p1, -0x1

    return p1
.end method

.method public loadImages()V
    .locals 2

    .line 168
    iget-object v0, p0, LApplication/CJoystick;->joyBack:LApplication/CJoystick$CJoystickImage;

    if-eqz v0, :cond_0

    return-void

    .line 171
    :cond_0
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joyback"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyBack:LApplication/CJoystick$CJoystickImage;

    .line 172
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joyfront"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyFront:LApplication/CJoystick$CJoystickImage;

    .line 174
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "drawable/joyup"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 177
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyUp:LApplication/CJoystick$CJoystickImage;

    .line 178
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joyupd"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyUpD:LApplication/CJoystick$CJoystickImage;

    .line 179
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joydown"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyDown:LApplication/CJoystick$CJoystickImage;

    .line 180
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joydownd"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyDownD:LApplication/CJoystick$CJoystickImage;

    .line 181
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joyleft"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyLeft:LApplication/CJoystick$CJoystickImage;

    .line 182
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joyleftd"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyLeftD:LApplication/CJoystick$CJoystickImage;

    .line 183
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joyright"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyRight:LApplication/CJoystick$CJoystickImage;

    .line 184
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/joyrightd"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->joyRightD:LApplication/CJoystick$CJoystickImage;

    .line 186
    :cond_1
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/fire1u"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->fire1U:LApplication/CJoystick$CJoystickImage;

    .line 187
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/fire2u"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->fire2U:LApplication/CJoystick$CJoystickImage;

    .line 188
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/fire1d"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->fire1D:LApplication/CJoystick$CJoystickImage;

    .line 189
    new-instance v0, LApplication/CJoystick$CJoystickImage;

    const-string v1, "drawable/fire2d"

    invoke-direct {v0, p0, v1}, LApplication/CJoystick$CJoystickImage;-><init>(LApplication/CJoystick;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CJoystick;->fire2D:LApplication/CJoystick$CJoystickImage;

    .line 191
    iget-object v0, p0, LApplication/CJoystick;->joyBack:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyBack_width:I

    .line 192
    iget-object v0, p0, LApplication/CJoystick;->joyBack:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyBack_height:I

    .line 194
    iget-object v0, p0, LApplication/CJoystick;->joyFront:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyFront_width:I

    .line 195
    iget-object v0, p0, LApplication/CJoystick;->joyFront:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyFront_height:I

    .line 197
    iget-object v0, p0, LApplication/CJoystick;->joyUp:LApplication/CJoystick$CJoystickImage;

    if-eqz v0, :cond_2

    .line 199
    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyUp_width:I

    .line 200
    iget-object v0, p0, LApplication/CJoystick;->joyUp:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyUp_height:I

    .line 202
    iget-object v0, p0, LApplication/CJoystick;->joyDown:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyDown_width:I

    .line 203
    iget-object v0, p0, LApplication/CJoystick;->joyDown:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyDown_height:I

    .line 205
    iget-object v0, p0, LApplication/CJoystick;->joyLeft:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyLeft_width:I

    .line 206
    iget-object v0, p0, LApplication/CJoystick;->joyLeft:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyLeft_height:I

    .line 208
    iget-object v0, p0, LApplication/CJoystick;->joyRight:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyRight_width:I

    .line 209
    iget-object v0, p0, LApplication/CJoystick;->joyRight:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->joyRight_height:I

    .line 212
    :cond_2
    iget-object v0, p0, LApplication/CJoystick;->fire1U:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->fire1U_width:I

    .line 213
    iget-object v0, p0, LApplication/CJoystick;->fire1U:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->fire1U_height:I

    .line 215
    iget-object v0, p0, LApplication/CJoystick;->fire2U:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->fire2U_width:I

    .line 216
    iget-object v0, p0, LApplication/CJoystick;->fire2U:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->fire2U_height:I

    .line 218
    iget-object v0, p0, LApplication/CJoystick;->fire1D:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->fire1D_width:I

    .line 219
    iget-object v0, p0, LApplication/CJoystick;->fire1D:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->fire1D_height:I

    .line 221
    iget-object v0, p0, LApplication/CJoystick;->fire2D:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->fire2D_width:I

    .line 222
    iget-object v0, p0, LApplication/CJoystick;->fire2D:LApplication/CJoystick$CJoystickImage;

    invoke-virtual {v0}, LApplication/CJoystick$CJoystickImage;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, LApplication/CJoystick;->nScale:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, LApplication/CJoystick;->fire2D_height:I

    return-void
.end method

.method public newTouch(IFF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "_x",
            "_y"
        }
    .end annotation

    .line 562
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    mul-float p2, p2, v0

    .line 563
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    mul-float p3, p3, v0

    .line 565
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportX:I

    int-to-float v0, v0

    add-float/2addr p2, v0

    .line 566
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportY:I

    int-to-float v0, v0

    add-float/2addr p3, v0

    .line 568
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 569
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 571
    invoke-virtual {p0, p2, p3}, LApplication/CJoystick;->getKey(II)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 575
    iget-object v1, p0, LApplication/CJoystick;->touches:[I

    aput p1, v1, v0

    if-nez v0, :cond_0

    .line 578
    iget p1, p0, LApplication/CJoystick;->joystick:I

    and-int/lit16 p1, p1, 0xf0

    iput p1, p0, LApplication/CJoystick;->joystick:I

    .line 580
    iget p1, p0, LApplication/CJoystick;->flags:I

    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_2

    .line 582
    invoke-direct {p0, p2, p3}, LApplication/CJoystick;->moveJoystick(II)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne v0, p1, :cond_1

    .line 587
    iget p1, p0, LApplication/CJoystick;->joystick:I

    or-int/lit8 p1, p1, 0x10

    iput p1, p0, LApplication/CJoystick;->joystick:I

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    if-ne v0, p1, :cond_2

    .line 591
    iget p1, p0, LApplication/CJoystick;->joystick:I

    or-int/lit8 p1, p1, 0x20

    iput p1, p0, LApplication/CJoystick;->joystick:I

    :cond_2
    :goto_0
    return-void
.end method

.method public reset(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "f"
        }
    .end annotation

    .line 698
    iput p1, p0, LApplication/CJoystick;->flags:I

    .line 699
    invoke-virtual {p0}, LApplication/CJoystick;->setPositions()V

    return-void
.end method

.method public setPositions()V
    .locals 13

    .line 299
    iget v0, p0, LApplication/CJoystick;->nScale:F

    const/high16 v1, 0x42200000    # 40.0f

    mul-float v1, v1, v0

    float-to-int v1, v1

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float v0, v0, v2

    float-to-int v0, v0

    .line 302
    iget-boolean v2, p0, LApplication/CJoystick;->staticPosition:Z

    if-eqz v2, :cond_0

    return-void

    .line 306
    :cond_0
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->currentWidth:I

    .line 307
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->currentHeight:I

    .line 308
    iget v4, p0, LApplication/CJoystick;->flags:I

    and-int/lit8 v5, v4, 0x8

    const-wide/high16 v6, 0x3fe8000000000000L    # 0.75

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x2

    if-nez v5, :cond_5

    and-int/lit8 v5, v4, 0x1

    if-eqz v5, :cond_2

    and-int/lit8 v5, v4, 0x10

    if-eqz v5, :cond_1

    .line 314
    iget-object v5, p0, LApplication/CJoystick;->imagesX:[I

    iget v11, p0, LApplication/CJoystick;->joyLeft_width:I

    add-int/2addr v11, v0

    aput v11, v5, v8

    .line 315
    iget-object v5, p0, LApplication/CJoystick;->imagesY:[I

    sub-int v11, v3, v0

    iget v12, p0, LApplication/CJoystick;->joyDown_height:I

    sub-int/2addr v11, v12

    aput v11, v5, v8

    goto :goto_0

    .line 319
    :cond_1
    iget-object v5, p0, LApplication/CJoystick;->imagesX:[I

    iget v11, p0, LApplication/CJoystick;->joyBack_width:I

    div-int/2addr v11, v10

    add-int/2addr v11, v0

    aput v11, v5, v8

    .line 320
    iget-object v5, p0, LApplication/CJoystick;->imagesY:[I

    sub-int v11, v3, v0

    iget v12, p0, LApplication/CJoystick;->joyBack_height:I

    div-int/2addr v12, v10

    sub-int/2addr v11, v12

    aput v11, v5, v8

    :cond_2
    :goto_0
    and-int/lit8 v5, v4, 0x2

    if-eqz v5, :cond_3

    and-int/lit8 v5, v4, 0x4

    if-eqz v5, :cond_3

    .line 325
    iget-object v4, p0, LApplication/CJoystick;->imagesX:[I

    iget v5, p0, LApplication/CJoystick;->fire1U_width:I

    div-int/2addr v5, v10

    sub-int v5, v2, v5

    int-to-double v11, v1

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v11, v11, v6

    double-to-int v1, v11

    sub-int/2addr v5, v1

    aput v5, v4, v9

    .line 326
    iget-object v5, p0, LApplication/CJoystick;->imagesY:[I

    iget v8, p0, LApplication/CJoystick;->fire1U_height:I

    div-int/lit8 v11, v8, 0x2

    sub-int v11, v3, v11

    sub-int/2addr v11, v0

    aput v11, v5, v9

    .line 327
    iget v9, p0, LApplication/CJoystick;->fire2U_width:I

    div-int/2addr v9, v10

    sub-int/2addr v2, v9

    int-to-double v11, v0

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v11, v11, v6

    double-to-int v0, v11

    sub-int/2addr v2, v0

    aput v2, v4, v10

    .line 328
    iget v0, p0, LApplication/CJoystick;->fire2U_height:I

    div-int/2addr v0, v10

    sub-int/2addr v3, v0

    sub-int/2addr v3, v8

    sub-int/2addr v3, v1

    aput v3, v5, v10

    goto/16 :goto_2

    :cond_3
    and-int/lit8 v1, v4, 0x2

    if-eqz v1, :cond_4

    .line 332
    iget-object v1, p0, LApplication/CJoystick;->imagesX:[I

    iget v4, p0, LApplication/CJoystick;->fire1U_width:I

    div-int/2addr v4, v10

    sub-int/2addr v2, v4

    int-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-int v4, v4

    sub-int/2addr v2, v4

    aput v2, v1, v9

    .line 333
    iget-object v1, p0, LApplication/CJoystick;->imagesY:[I

    iget v2, p0, LApplication/CJoystick;->fire1U_height:I

    div-int/2addr v2, v10

    sub-int/2addr v3, v2

    sub-int/2addr v3, v0

    aput v3, v1, v9

    goto/16 :goto_2

    :cond_4
    and-int/lit8 v1, v4, 0x4

    if-eqz v1, :cond_a

    .line 337
    iget-object v1, p0, LApplication/CJoystick;->imagesX:[I

    iget v4, p0, LApplication/CJoystick;->fire2U_width:I

    div-int/2addr v4, v10

    sub-int/2addr v2, v4

    int-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-int v4, v4

    sub-int/2addr v2, v4

    aput v2, v1, v10

    .line 338
    iget-object v1, p0, LApplication/CJoystick;->imagesY:[I

    iget v2, p0, LApplication/CJoystick;->fire2U_height:I

    div-int/2addr v2, v10

    sub-int/2addr v3, v2

    sub-int/2addr v3, v0

    aput v3, v1, v10

    goto/16 :goto_2

    :cond_5
    and-int/lit8 v5, v4, 0x1

    if-eqz v5, :cond_7

    and-int/lit8 v5, v4, 0x10

    if-eqz v5, :cond_6

    .line 347
    iget-object v5, p0, LApplication/CJoystick;->imagesX:[I

    sub-int/2addr v2, v0

    iget v11, p0, LApplication/CJoystick;->joyLeft_width:I

    sub-int/2addr v2, v11

    aput v2, v5, v8

    .line 348
    iget-object v2, p0, LApplication/CJoystick;->imagesY:[I

    sub-int v5, v3, v0

    iget v11, p0, LApplication/CJoystick;->joyDown_height:I

    sub-int/2addr v5, v11

    aput v5, v2, v8

    goto :goto_1

    .line 352
    :cond_6
    iget-object v5, p0, LApplication/CJoystick;->imagesX:[I

    sub-int/2addr v2, v0

    iget v11, p0, LApplication/CJoystick;->joyBack_width:I

    div-int/2addr v11, v10

    sub-int/2addr v2, v11

    aput v2, v5, v8

    .line 353
    iget-object v2, p0, LApplication/CJoystick;->imagesY:[I

    sub-int v5, v3, v0

    iget v11, p0, LApplication/CJoystick;->joyBack_height:I

    div-int/2addr v11, v10

    sub-int/2addr v5, v11

    aput v5, v2, v8

    :cond_7
    :goto_1
    and-int/lit8 v2, v4, 0x2

    if-eqz v2, :cond_8

    and-int/lit8 v2, v4, 0x4

    if-eqz v2, :cond_8

    .line 358
    iget-object v2, p0, LApplication/CJoystick;->imagesX:[I

    iget v4, p0, LApplication/CJoystick;->fire1U_width:I

    div-int/2addr v4, v10

    add-int/2addr v4, v0

    iget v5, p0, LApplication/CJoystick;->fire2U_width:I

    mul-int/lit8 v8, v5, 0x2

    div-int/lit8 v8, v8, 0x3

    add-int/2addr v4, v8

    aput v4, v2, v9

    .line 359
    iget-object v4, p0, LApplication/CJoystick;->imagesY:[I

    iget v8, p0, LApplication/CJoystick;->fire1U_height:I

    div-int/lit8 v11, v8, 0x2

    sub-int v11, v3, v11

    sub-int/2addr v11, v0

    aput v11, v4, v9

    .line 360
    div-int/2addr v5, v10

    add-int/2addr v5, v0

    aput v5, v2, v10

    .line 361
    iget v0, p0, LApplication/CJoystick;->fire2U_height:I

    div-int/2addr v0, v10

    sub-int/2addr v3, v0

    sub-int/2addr v3, v8

    int-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v6

    double-to-int v0, v0

    sub-int/2addr v3, v0

    aput v3, v4, v10

    goto :goto_2

    :cond_8
    and-int/lit8 v1, v4, 0x2

    if-eqz v1, :cond_9

    .line 365
    iget-object v1, p0, LApplication/CJoystick;->imagesX:[I

    iget v2, p0, LApplication/CJoystick;->fire1U_width:I

    div-int/2addr v2, v10

    add-int/2addr v2, v0

    aput v2, v1, v9

    .line 366
    iget-object v1, p0, LApplication/CJoystick;->imagesY:[I

    iget v2, p0, LApplication/CJoystick;->fire1U_height:I

    div-int/2addr v2, v10

    sub-int/2addr v3, v2

    sub-int/2addr v3, v0

    aput v3, v1, v9

    goto :goto_2

    :cond_9
    and-int/lit8 v1, v4, 0x4

    if-eqz v1, :cond_a

    .line 370
    iget-object v1, p0, LApplication/CJoystick;->imagesX:[I

    iget v2, p0, LApplication/CJoystick;->fire2U_width:I

    div-int/2addr v2, v10

    add-int/2addr v2, v0

    aput v2, v1, v10

    .line 371
    iget-object v1, p0, LApplication/CJoystick;->imagesY:[I

    iget v2, p0, LApplication/CJoystick;->fire2U_height:I

    div-int/2addr v2, v10

    sub-int/2addr v3, v2

    sub-int/2addr v3, v0

    aput v3, v1, v10

    :cond_a
    :goto_2
    return-void
.end method

.method public setXPosition(II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "f",
            "p"
        }
    .end annotation

    const/4 v0, 0x1

    .line 379
    iput-boolean v0, p0, LApplication/CJoystick;->staticPosition:Z

    int-to-float v1, p2

    .line 383
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleX:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 384
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->viewportX:I

    add-int/2addr v1, v2

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_0

    .line 388
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    const/4 v2, 0x0

    aget-object p1, p1, v2

    iput v0, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 389
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v2

    iput p2, p1, LApplication/CJoystick$LastJoystickPosition;->posX:I

    .line 390
    iget-object p1, p0, LApplication/CJoystick;->imagesX:[I

    aput v1, p1, v2

    goto :goto_0

    :cond_0
    and-int/lit8 v2, p1, 0x2

    const/4 v3, 0x2

    if-eqz v2, :cond_1

    .line 394
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v0

    iput v3, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 395
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v0

    iput p2, p1, LApplication/CJoystick$LastJoystickPosition;->posX:I

    .line 396
    iget-object p1, p0, LApplication/CJoystick;->imagesX:[I

    aput v1, p1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x4

    and-int/2addr p1, v0

    if-eqz p1, :cond_2

    .line 400
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v3

    iput v0, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 401
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v3

    iput p2, p1, LApplication/CJoystick$LastJoystickPosition;->posX:I

    .line 402
    iget-object p1, p0, LApplication/CJoystick;->imagesX:[I

    aput v1, p1, v3

    :cond_2
    :goto_0
    return-void
.end method

.method public setYPosition(II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "f",
            "p"
        }
    .end annotation

    const/4 v0, 0x1

    .line 408
    iput-boolean v0, p0, LApplication/CJoystick;->staticPosition:Z

    int-to-float v1, p2

    .line 412
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleY:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 413
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->viewportY:I

    add-int/2addr v1, v2

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_0

    .line 417
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    const/4 v2, 0x0

    aget-object p1, p1, v2

    iput v0, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 418
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v2

    iput p2, p1, LApplication/CJoystick$LastJoystickPosition;->posY:I

    .line 419
    iget-object p1, p0, LApplication/CJoystick;->imagesY:[I

    aput v1, p1, v2

    goto :goto_0

    :cond_0
    and-int/lit8 v2, p1, 0x2

    const/4 v3, 0x2

    if-eqz v2, :cond_1

    .line 423
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v0

    iput v3, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 424
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v0

    iput p2, p1, LApplication/CJoystick$LastJoystickPosition;->posY:I

    .line 425
    iget-object p1, p0, LApplication/CJoystick;->imagesY:[I

    aput v1, p1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x4

    and-int/2addr p1, v0

    if-eqz p1, :cond_2

    .line 429
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v3

    iput v0, p1, LApplication/CJoystick$LastJoystickPosition;->flag:I

    .line 430
    iget-object p1, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    aget-object p1, p1, v3

    iput p2, p1, LApplication/CJoystick$LastJoystickPosition;->posY:I

    .line 431
    iget-object p1, p0, LApplication/CJoystick;->imagesY:[I

    aput v1, p1, v3

    :cond_2
    :goto_0
    return-void
.end method

.method public touchMoved(IFF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "_x",
            "_y"
        }
    .end annotation

    .line 599
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    mul-float p2, p2, v0

    .line 600
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    mul-float p3, p3, v0

    .line 602
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportX:I

    int-to-float v0, v0

    add-float/2addr p2, v0

    .line 603
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportY:I

    int-to-float v0, v0

    add-float/2addr p3, v0

    .line 605
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 606
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 608
    invoke-virtual {p0, p2, p3}, LApplication/CJoystick;->getKey(II)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 612
    iget-object v0, p0, LApplication/CJoystick;->touches:[I

    aput p1, v0, v1

    .line 614
    :cond_0
    iget-object v0, p0, LApplication/CJoystick;->touches:[I

    aget v0, v0, v1

    if-ne p1, v0, :cond_1

    .line 616
    invoke-direct {p0, p2, p3}, LApplication/CJoystick;->moveJoystick(II)V

    :cond_1
    return-void
.end method

.method public updatePosition()V
    .locals 6

    .line 437
    invoke-virtual {p0}, LApplication/CJoystick;->setPositions()V

    .line 439
    iget-boolean v0, p0, LApplication/CJoystick;->staticPosition:Z

    if-nez v0, :cond_0

    return-void

    .line 442
    :cond_0
    iget-object v0, p0, LApplication/CJoystick;->lastJoyPos:[LApplication/CJoystick$LastJoystickPosition;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 444
    iget v4, v3, LApplication/CJoystick$LastJoystickPosition;->flag:I

    iget v5, v3, LApplication/CJoystick$LastJoystickPosition;->posX:I

    invoke-virtual {p0, v4, v5}, LApplication/CJoystick;->setXPosition(II)V

    .line 445
    iget v4, v3, LApplication/CJoystick$LastJoystickPosition;->flag:I

    iget v3, v3, LApplication/CJoystick$LastJoystickPosition;->posY:I

    invoke-virtual {p0, v4, v3}, LApplication/CJoystick;->setYPosition(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
