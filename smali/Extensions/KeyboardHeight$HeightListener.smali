.class public interface abstract LExtensions/KeyboardHeight$HeightListener;
.super Ljava/lang/Object;
.source "KeyboardHeight.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/KeyboardHeight;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HeightListener"
.end annotation


# virtual methods
.method public abstract onHeightChanged(III)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "height",
            "heightScaled",
            "orientation"
        }
    .end annotation
.end method
