.class public LSprites/CPSCM;
.super Ljava/lang/Object;
.source "CPSCM.java"


# instance fields
.field public flags:I

.field public mask:LSprites/CMask;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, LSprites/CPSCM;->flags:I

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, LSprites/CPSCM;->mask:LSprites/CMask;

    return-void
.end method
