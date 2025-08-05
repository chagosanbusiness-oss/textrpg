.class public LApplication/CJoystickAcc;
.super Ljava/lang/Object;
.source "CJoystickAcc.java"


# static fields
.field private static DEADRANGE:D = 0.1


# instance fields
.field private accelerometerListener:Landroid/hardware/SensorEventListener;

.field public app:LApplication/CRunApp;

.field private direct:[D

.field private filtered:[D

.field private instant:[D

.field public joystick:I

.field private manager:Landroid/hardware/SensorManager;

.field private nominalG:F

.field private x_axis:D

.field private y_axis:D


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(LApplication/CRunApp;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 32
    iput p1, p0, LApplication/CJoystickAcc;->joystick:I

    const/4 p1, 0x0

    .line 34
    iput-object p1, p0, LApplication/CJoystickAcc;->manager:Landroid/hardware/SensorManager;

    const/4 p1, 0x3

    new-array v0, p1, [D

    .line 35
    iput-object v0, p0, LApplication/CJoystickAcc;->direct:[D

    new-array v0, p1, [D

    .line 36
    iput-object v0, p0, LApplication/CJoystickAcc;->filtered:[D

    new-array p1, p1, [D

    .line 37
    iput-object p1, p0, LApplication/CJoystickAcc;->instant:[D

    const p1, 0x411ccccd    # 9.8f

    .line 43
    iput p1, p0, LApplication/CJoystickAcc;->nominalG:F

    .line 45
    new-instance p1, LApplication/CJoystickAcc$1;

    invoke-direct {p1, p0}, LApplication/CJoystickAcc$1;-><init>(LApplication/CJoystickAcc;)V

    iput-object p1, p0, LApplication/CJoystickAcc;->accelerometerListener:Landroid/hardware/SensorEventListener;

    .line 78
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v0, "sensor"

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, LApplication/CJoystickAcc;->manager:Landroid/hardware/SensorManager;

    if-eqz p1, :cond_0

    .line 80
    iget-object v0, p0, LApplication/CJoystickAcc;->accelerometerListener:Landroid/hardware/SensorEventListener;

    const/4 v1, 0x1

    .line 81
    invoke-virtual {p1, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    .line 80
    invoke-virtual {p1, v0, v2, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_0
    return-void
.end method

.method static synthetic access$000(LApplication/CJoystickAcc;)[D
    .locals 0

    .line 28
    iget-object p0, p0, LApplication/CJoystickAcc;->direct:[D

    return-object p0
.end method

.method static synthetic access$100(LApplication/CJoystickAcc;)[D
    .locals 0

    .line 28
    iget-object p0, p0, LApplication/CJoystickAcc;->filtered:[D

    return-object p0
.end method

.method static synthetic access$200(LApplication/CJoystickAcc;)[D
    .locals 0

    .line 28
    iget-object p0, p0, LApplication/CJoystickAcc;->instant:[D

    return-object p0
.end method

.method static synthetic access$300(LApplication/CJoystickAcc;)F
    .locals 0

    .line 28
    iget p0, p0, LApplication/CJoystickAcc;->nominalG:F

    return p0
.end method

.method static synthetic access$400(LApplication/CJoystickAcc;)D
    .locals 2

    .line 28
    iget-wide v0, p0, LApplication/CJoystickAcc;->x_axis:D

    return-wide v0
.end method

.method static synthetic access$402(LApplication/CJoystickAcc;D)D
    .locals 0

    .line 28
    iput-wide p1, p0, LApplication/CJoystickAcc;->x_axis:D

    return-wide p1
.end method

.method static synthetic access$500(LApplication/CJoystickAcc;)D
    .locals 2

    .line 28
    iget-wide v0, p0, LApplication/CJoystickAcc;->y_axis:D

    return-wide v0
.end method

.method static synthetic access$502(LApplication/CJoystickAcc;D)D
    .locals 0

    .line 28
    iput-wide p1, p0, LApplication/CJoystickAcc;->y_axis:D

    return-wide p1
.end method

.method static synthetic access$600()D
    .locals 2

    .line 28
    sget-wide v0, LApplication/CJoystickAcc;->DEADRANGE:D

    return-wide v0
.end method


# virtual methods
.method public deactivate()V
    .locals 2

    .line 89
    iget-object v0, p0, LApplication/CJoystickAcc;->accelerometerListener:Landroid/hardware/SensorEventListener;

    if-nez v0, :cond_0

    return-void

    .line 92
    :cond_0
    iget-object v1, p0, LApplication/CJoystickAcc;->manager:Landroid/hardware/SensorManager;

    invoke-virtual {v1, v0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, LApplication/CJoystickAcc;->accelerometerListener:Landroid/hardware/SensorEventListener;

    return-void
.end method
