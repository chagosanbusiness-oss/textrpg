.class public interface abstract LRuntime/ITouchAware;
.super Ljava/lang/Object;
.source "ITouchAware.java"


# virtual methods
.method public abstract endTouch(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation
.end method

.method public abstract newTouch(IFF)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "x",
            "y"
        }
    .end annotation
.end method

.method public abstract touchMoved(IFF)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "x",
            "y"
        }
    .end annotation
.end method
