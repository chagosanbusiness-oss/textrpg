.class LApplication/CJoystickAcc$1;
.super Ljava/lang/Object;
.source "CJoystickAcc.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LApplication/CJoystickAcc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LApplication/CJoystickAcc;


# direct methods
.method constructor <init>(LApplication/CJoystickAcc;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 46
    iput-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sensor",
            "accuracy"
        }
    .end annotation

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "e"
        }
    .end annotation

    .line 50
    iget-object v0, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {v0}, LApplication/CJoystickAcc;->access$000(LApplication/CJoystickAcc;)[D

    move-result-object v0

    iget-object v1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {v1}, LApplication/CJoystickAcc;->access$100(LApplication/CJoystickAcc;)[D

    move-result-object v1

    iget-object v2, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {v2}, LApplication/CJoystickAcc;->access$200(LApplication/CJoystickAcc;)[D

    move-result-object v2

    iget-object v3, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {v3}, LApplication/CJoystickAcc;->access$300(LApplication/CJoystickAcc;)F

    move-result v3

    invoke-static {p1, v0, v1, v2, v3}, LServices/CServices;->filterAccelerometer(Landroid/hardware/SensorEvent;[D[D[DF)V

    .line 52
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {p1}, LApplication/CJoystickAcc;->access$100(LApplication/CJoystickAcc;)[D

    move-result-object v0

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    invoke-static {p1, v2, v3}, LApplication/CJoystickAcc;->access$402(LApplication/CJoystickAcc;D)D

    .line 53
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {p1}, LApplication/CJoystickAcc;->access$100(LApplication/CJoystickAcc;)[D

    move-result-object v0

    const/4 v2, 0x1

    aget-wide v3, v0, v2

    invoke-static {p1, v3, v4}, LApplication/CJoystickAcc;->access$502(LApplication/CJoystickAcc;D)D

    .line 55
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    iput v1, p1, LApplication/CJoystickAcc;->joystick:I

    .line 57
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {p1}, LApplication/CJoystickAcc;->access$400(LApplication/CJoystickAcc;)D

    move-result-wide v0

    invoke-static {}, LApplication/CJoystickAcc;->access$600()D

    move-result-wide v3

    neg-double v3, v3

    cmpg-double p1, v0, v3

    if-gez p1, :cond_0

    .line 58
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    iget v0, p1, LApplication/CJoystickAcc;->joystick:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p1, LApplication/CJoystickAcc;->joystick:I

    .line 60
    :cond_0
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {p1}, LApplication/CJoystickAcc;->access$400(LApplication/CJoystickAcc;)D

    move-result-wide v0

    invoke-static {}, LApplication/CJoystickAcc;->access$600()D

    move-result-wide v3

    cmpl-double p1, v0, v3

    if-lez p1, :cond_1

    .line 61
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    iget v0, p1, LApplication/CJoystickAcc;->joystick:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p1, LApplication/CJoystickAcc;->joystick:I

    .line 63
    :cond_1
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {p1}, LApplication/CJoystickAcc;->access$500(LApplication/CJoystickAcc;)D

    move-result-wide v0

    invoke-static {}, LApplication/CJoystickAcc;->access$600()D

    move-result-wide v3

    neg-double v3, v3

    cmpg-double p1, v0, v3

    if-gez p1, :cond_2

    .line 64
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    iget v0, p1, LApplication/CJoystickAcc;->joystick:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p1, LApplication/CJoystickAcc;->joystick:I

    .line 66
    :cond_2
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    invoke-static {p1}, LApplication/CJoystickAcc;->access$500(LApplication/CJoystickAcc;)D

    move-result-wide v0

    invoke-static {}, LApplication/CJoystickAcc;->access$600()D

    move-result-wide v3

    cmpl-double p1, v0, v3

    if-lez p1, :cond_3

    .line 67
    iget-object p1, p0, LApplication/CJoystickAcc$1;->this$0:LApplication/CJoystickAcc;

    iget v0, p1, LApplication/CJoystickAcc;->joystick:I

    or-int/2addr v0, v2

    iput v0, p1, LApplication/CJoystickAcc;->joystick:I

    :cond_3
    return-void
.end method
