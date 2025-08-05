.class public LEvents/SaveSelection;
.super Ljava/lang/Object;
.source "SaveSelection.java"


# instance fields
.field public poil:LRunLoop/CObjInfo;

.field public selectedInstances:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(LRunLoop/CObjInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "_poil"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    .line 35
    iput-object p1, p0, LEvents/SaveSelection;->poil:LRunLoop/CObjInfo;

    return-void
.end method
