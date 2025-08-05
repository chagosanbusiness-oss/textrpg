.class public LActions/CLoop;
.super Ljava/lang/Object;
.source "CLoop.java"


# static fields
.field public static final FLFLAG_STOP:S = 0x1s


# instance fields
.field public flags:S

.field public index:I

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-short v0, p0, LActions/CLoop;->flags:S

    return-void
.end method
