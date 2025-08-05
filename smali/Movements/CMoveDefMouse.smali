.class public LMovements/CMoveDefMouse;
.super LMovements/CMoveDef;
.source "CMoveDefMouse.java"


# instance fields
.field public mmDx:I

.field public mmDy:I

.field public mmFlags:I

.field public mmFx:I

.field public mmFy:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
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

    .line 20
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput p2, p0, LMovements/CMoveDefMouse;->mmDx:I

    .line 21
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput p2, p0, LMovements/CMoveDefMouse;->mmFx:I

    .line 22
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput p2, p0, LMovements/CMoveDefMouse;->mmDy:I

    .line 23
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput p2, p0, LMovements/CMoveDefMouse;->mmFy:I

    .line 24
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput p1, p0, LMovements/CMoveDefMouse;->mmFlags:I

    return-void
.end method
