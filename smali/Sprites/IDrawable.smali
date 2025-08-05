.class public interface abstract LSprites/IDrawable;
.super Ljava/lang/Object;
.source "IDrawable.java"


# virtual methods
.method public abstract spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "spr",
            "bank",
            "x",
            "y"
        }
    .end annotation
.end method

.method public abstract spriteGetMask()LSprites/CMask;
.end method

.method public abstract spriteKill(LSprites/CSprite;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "spr"
        }
    .end annotation
.end method
