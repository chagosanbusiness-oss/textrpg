.class LApplication/CJoystick$LastJoystickPosition;
.super Ljava/lang/Object;
.source "CJoystick.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LApplication/CJoystick;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LastJoystickPosition"
.end annotation


# instance fields
.field public flag:I

.field public posX:I

.field public posY:I

.field final synthetic this$0:LApplication/CJoystick;


# direct methods
.method constructor <init>(LApplication/CJoystick;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 51
    iput-object p1, p0, LApplication/CJoystick$LastJoystickPosition;->this$0:LApplication/CJoystick;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 52
    iput p1, p0, LApplication/CJoystick$LastJoystickPosition;->posY:I

    iput p1, p0, LApplication/CJoystick$LastJoystickPosition;->posX:I

    iput p1, p0, LApplication/CJoystick$LastJoystickPosition;->flag:I

    return-void
.end method
