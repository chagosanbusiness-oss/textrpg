.class public LBanks/MediaPoolSound;
.super Ljava/lang/Object;
.source "MediaPoolSound.java"


# instance fields
.field private mHandleToMediaSound:Landroid/util/SparseArray;

.field private mMediaSound:LBanks/MediaSound;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, LBanks/MediaPoolSound;->mHandleToMediaSound:Landroid/util/SparseArray;

    return-void
.end method
