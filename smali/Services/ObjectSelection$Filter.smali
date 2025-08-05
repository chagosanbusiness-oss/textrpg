.class public abstract LServices/ObjectSelection$Filter;
.super Ljava/lang/Object;
.source "ObjectSelection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/ObjectSelection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Filter"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract filter(Ljava/lang/Object;LObjects/CObject;)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rdPtr",
            "pObject"
        }
    .end annotation
.end method
