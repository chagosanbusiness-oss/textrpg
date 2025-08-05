.class public LParams/CPositionInfo;
.super Ljava/lang/Object;
.source "CPositionInfo.java"


# instance fields
.field public bRepeat:Z

.field public dir:I

.field public layer:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, LParams/CPositionInfo;->bRepeat:Z

    return-void
.end method
