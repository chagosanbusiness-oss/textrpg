.class public LRunLoop/CSaveGlobal;
.super Ljava/lang/Object;
.source "CSaveGlobal.java"


# instance fields
.field public name:Ljava/lang/String;

.field public objects:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, LRunLoop/CSaveGlobal;->name:Ljava/lang/String;

    .line 30
    iput-object v0, p0, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    return-void
.end method
