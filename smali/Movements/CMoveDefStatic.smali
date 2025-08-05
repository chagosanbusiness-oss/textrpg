.class public LMovements/CMoveDefStatic;
.super LMovements/CMoveDef;
.source "CMoveDefStatic.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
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

    return-void
.end method
