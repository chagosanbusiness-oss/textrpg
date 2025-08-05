.class public abstract LMovements/CMoveDef;
.super Ljava/lang/Object;
.source "CMoveDef.java"


# static fields
.field public static final MVTYPE_APPEAR:S = 0xcs

.field public static final MVTYPE_BALL:S = 0x4s

.field public static final MVTYPE_BULLET:S = 0xds

.field public static final MVTYPE_DISAPPEAR:S = 0xbs

.field public static final MVTYPE_EXT:S = 0xes

.field public static final MVTYPE_GENERIC:S = 0x3s

.field public static final MVTYPE_MOUSE:S = 0x1s

.field public static final MVTYPE_PLATFORM:S = 0x9s

.field public static final MVTYPE_RACE:S = 0x2s

.field public static final MVTYPE_STATIC:S = 0x0s

.field public static final MVTYPE_TAPED:S = 0x5s


# instance fields
.field public mvControl:S

.field public mvDirAtStart:I

.field public mvMoveAtStart:B

.field public mvOpt:B

.field public mvType:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract load(LServices/CFile;I)V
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
.end method

.method public setData(SSBIB)V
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
            "t",
            "c",
            "m",
            "d",
            "mo"
        }
    .end annotation

    .line 58
    iput-short p1, p0, LMovements/CMoveDef;->mvType:S

    .line 59
    iput-short p2, p0, LMovements/CMoveDef;->mvControl:S

    .line 60
    iput-byte p3, p0, LMovements/CMoveDef;->mvMoveAtStart:B

    .line 61
    iput p4, p0, LMovements/CMoveDef;->mvDirAtStart:I

    .line 62
    iput-byte p5, p0, LMovements/CMoveDef;->mvOpt:B

    return-void
.end method
