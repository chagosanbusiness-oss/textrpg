.class public abstract LOI/COC;
.super Ljava/lang/Object;
.source "COC.java"

# interfaces
.implements LSprites/IDrawable;


# static fields
.field public static final OBSTACLE_LADDER:S = 0x3s

.field public static final OBSTACLE_NONE:S = 0x0s

.field public static final OBSTACLE_PLATFORM:S = 0x2s

.field public static final OBSTACLE_SOLID:S = 0x1s

.field public static final OBSTACLE_TRANSPARENT:S = 0x4s


# instance fields
.field public ocColMode:S

.field public ocCx:I

.field public ocCy:I

.field public ocEffect:LObjects/CEffectEx;

.field public ocEffectShader:I

.field public ocObstacleType:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkOrCreateEffectIfNeeded(LApplication/CRunApp;LOI/COI;)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "app",
            "oi"
        }
    .end annotation

    .line 66
    iget-object v0, p1, LApplication/CRunApp;->effectBank:LBanks/CEffectBank;

    invoke-virtual {v0}, LBanks/CEffectBank;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_2

    .line 67
    iget-object v0, p0, LOI/COC;->ocEffect:LObjects/CEffectEx;

    if-nez v0, :cond_1

    .line 68
    new-instance v0, LObjects/CEffectEx;

    invoke-direct {v0, p1}, LObjects/CEffectEx;-><init>(LApplication/CRunApp;)V

    iput-object v0, p0, LOI/COC;->ocEffect:LObjects/CEffectEx;

    .line 69
    iget p1, p2, LOI/COI;->oiIndexEffect:I

    iget v2, p2, LOI/COI;->oiInkEffectParam:I

    invoke-virtual {v0, p1, v2}, LObjects/CEffectEx;->initialize(II)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 71
    invoke-virtual {p0, p2}, LOI/COC;->fillEffectData(LOI/COI;)V

    .line 72
    iget-object p1, p0, LOI/COC;->ocEffect:LObjects/CEffectEx;

    invoke-virtual {p1}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1

    :cond_0
    return v1

    .line 76
    :cond_1
    invoke-virtual {v0}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1

    :cond_2
    return v1
.end method

.method abstract enumElements(LBanks/IEnum;LBanks/IEnum;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "enumImages",
            "enumFonts"
        }
    .end annotation
.end method

.method public fillEffectData(LOI/COI;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "oiPtr"
        }
    .end annotation

    .line 84
    iget v0, p1, LOI/COI;->oiEffectOffset:I

    if-eqz v0, :cond_0

    iget-object v0, p0, LOI/COC;->ocEffect:LObjects/CEffectEx;

    if-eqz v0, :cond_0

    iget-object v0, p1, LOI/COI;->oiEffectData:[I

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, LOI/COC;->ocEffect:LObjects/CEffectEx;

    iget-object p1, p1, LOI/COI;->oiEffectData:[I

    invoke-virtual {v0, p1}, LObjects/CEffectEx;->setEffectData([I)V

    :cond_0
    return-void
.end method

.method abstract load(LServices/CFile;SLOI/COI;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "type",
            "pOi"
        }
    .end annotation
.end method

.method public spriteKill(LSprites/CSprite;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "spr"
        }
    .end annotation

    return-void
.end method
