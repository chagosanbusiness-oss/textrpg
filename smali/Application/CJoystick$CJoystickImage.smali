.class LApplication/CJoystick$CJoystickImage;
.super LBanks/CImage;
.source "CJoystick.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LApplication/CJoystick;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CJoystickImage"
.end annotation


# instance fields
.field final synthetic this$0:LApplication/CJoystick;


# direct methods
.method constructor <init>(LApplication/CJoystick;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "name"
        }
    .end annotation

    .line 63
    iput-object p1, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    const/4 p1, 0x1

    .line 64
    invoke-direct {p0, p2, p1}, LBanks/CImage;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 2

    .line 70
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    const/4 v1, 0x0

    iput-object v1, v0, LApplication/CJoystick;->joyBack:LApplication/CJoystick$CJoystickImage;

    .line 71
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyFront:LApplication/CJoystick$CJoystickImage;

    .line 72
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyUp:LApplication/CJoystick$CJoystickImage;

    .line 73
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyUpD:LApplication/CJoystick$CJoystickImage;

    .line 74
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyDown:LApplication/CJoystick$CJoystickImage;

    .line 75
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyDownD:LApplication/CJoystick$CJoystickImage;

    .line 76
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyLeft:LApplication/CJoystick$CJoystickImage;

    .line 77
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyLeftD:LApplication/CJoystick$CJoystickImage;

    .line 78
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyRight:LApplication/CJoystick$CJoystickImage;

    .line 79
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->joyRightD:LApplication/CJoystick$CJoystickImage;

    .line 80
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->fire1U:LApplication/CJoystick$CJoystickImage;

    .line 81
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->fire2U:LApplication/CJoystick$CJoystickImage;

    .line 82
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->fire1D:LApplication/CJoystick$CJoystickImage;

    .line 83
    iget-object v0, p0, LApplication/CJoystick$CJoystickImage;->this$0:LApplication/CJoystick;

    iput-object v1, v0, LApplication/CJoystick;->fire2D:LApplication/CJoystick$CJoystickImage;

    return-void
.end method
