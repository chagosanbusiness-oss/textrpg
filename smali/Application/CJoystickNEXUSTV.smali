.class public LApplication/CJoystickNEXUSTV;
.super Ljava/lang/Object;
.source "CJoystickNEXUSTV.java"


# static fields
.field public static rhPlayer:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 24
    sput-object v0, LApplication/CJoystickNEXUSTV;->rhPlayer:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    sget-object v0, LApplication/CJoystickNEXUSTV;->rhPlayer:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    return-void
.end method
