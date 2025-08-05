.class public LRunLoop/CBkd2;
.super Ljava/lang/Object;
.source "CBkd2.java"


# instance fields
.field public antialias:Z

.field public bkdEffect:LObjects/CEffectEx;

.field public bkdEffectShader:I

.field public body:Lcom/badlogic/gdx/physics/box2d/Body;

.field public colMode:S

.field public height:I

.field public img:S

.field public inkEffect:I

.field public inkEffectParam:I

.field public loHnd:S

.field public nLayer:S

.field public obstacleType:S

.field public oiHnd:S

.field public pSpr:[LSprites/CSprite;

.field public spriteFlag:I

.field public width:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [LSprites/CSprite;

    .line 45
    iput-object v0, p0, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    const/4 v0, -0x1

    .line 48
    iput v0, p0, LRunLoop/CBkd2;->bkdEffectShader:I

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, LRunLoop/CBkd2;->body:Lcom/badlogic/gdx/physics/box2d/Body;

    return-void
.end method


# virtual methods
.method public checkOrCreateEffectIfNeeded(LApplication/CRunApp;LOI/COI;)I
    .locals 2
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

    .line 59
    iget-object v0, p0, LRunLoop/CBkd2;->bkdEffect:LObjects/CEffectEx;

    if-nez v0, :cond_1

    .line 61
    new-instance v0, LObjects/CEffectEx;

    invoke-direct {v0, p1}, LObjects/CEffectEx;-><init>(LApplication/CRunApp;)V

    iput-object v0, p0, LRunLoop/CBkd2;->bkdEffect:LObjects/CEffectEx;

    .line 62
    iget p1, p2, LOI/COI;->oiIndexEffect:I

    iget v1, p2, LOI/COI;->oiInkEffectParam:I

    invoke-virtual {v0, p1, v1}, LObjects/CEffectEx;->initialize(II)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 64
    invoke-virtual {p0, p2}, LRunLoop/CBkd2;->fillEffectData(LOI/COI;)V

    .line 65
    iget-object p1, p0, LRunLoop/CBkd2;->bkdEffect:LObjects/CEffectEx;

    invoke-virtual {p1}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1

    .line 72
    :cond_1
    invoke-virtual {v0}, LObjects/CEffectEx;->getIndexShader()I

    move-result p1

    return p1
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

    .line 77
    iget v0, p1, LOI/COI;->oiEffectOffset:I

    if-eqz v0, :cond_0

    iget-object v0, p0, LRunLoop/CBkd2;->bkdEffect:LObjects/CEffectEx;

    if-eqz v0, :cond_0

    iget-object v0, p1, LOI/COI;->oiEffectData:[I

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, LRunLoop/CBkd2;->bkdEffect:LObjects/CEffectEx;

    iget-object p1, p1, LOI/COI;->oiEffectData:[I

    invoke-virtual {v0, p1}, LObjects/CEffectEx;->setEffectData([I)V

    :cond_0
    return-void
.end method
