.class public LMovements/CMoveDefBall;
.super LMovements/CMoveDef;
.source "CMoveDefBall.java"


# instance fields
.field public mbAngles:S

.field public mbBounce:S

.field public mbDecelerate:S

.field public mbSecurity:S

.field public mbSpeed:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, LMovements/CMoveDef;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LServices/CFile;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "file",
            "length"
        }
    .end annotation

    .line 42
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefBall;->mbSpeed:S

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefBall;->mbBounce:S

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefBall;->mbAngles:S

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefBall;->mbSecurity:S

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LMovements/CMoveDefBall;->mbDecelerate:S

    return-void
.end method
