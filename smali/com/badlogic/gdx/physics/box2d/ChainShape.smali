.class public Lcom/badlogic/gdx/physics/box2d/ChainShape;
.super Lcom/badlogic/gdx/physics/box2d/Shape;
.source "ChainShape.java"


# instance fields
.field isLooped:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Lcom/badlogic/gdx/physics/box2d/Shape;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->isLooped:Z

    .line 29
    invoke-direct {p0}, Lcom/badlogic/gdx/physics/box2d/ChainShape;->newChainShape()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->addr:J

    return-void
.end method

.method constructor <init>(J)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "addr"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Lcom/badlogic/gdx/physics/box2d/Shape;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->isLooped:Z

    .line 37
    iput-wide p1, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->addr:J

    return-void
.end method

.method private native jniCreateChain(J[FI)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "addr",
            "verts",
            "numVertices"
        }
    .end annotation
.end method

.method private native jniCreateLoop(J[FI)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "addr",
            "verts",
            "numVertices"
        }
    .end annotation
.end method

.method private native jniSetNextVertex(JFF)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "addr",
            "x",
            "y"
        }
    .end annotation
.end method

.method private native jniSetPrevVertex(JFF)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "addr",
            "x",
            "y"
        }
    .end annotation
.end method

.method private native newChainShape()J
.end method


# virtual methods
.method public createChain([F)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vertices"
        }
    .end annotation

    .line 69
    iget-wide v0, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->addr:J

    array-length v2, p1

    div-int/lit8 v2, v2, 0x2

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/badlogic/gdx/physics/box2d/ChainShape;->jniCreateChain(J[FI)V

    const/4 p1, 0x0

    .line 70
    iput-boolean p1, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->isLooped:Z

    return-void
.end method

.method public createChain([Lcom/badlogic/gdx/math/Vector2;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vertices"
        }
    .end annotation

    .line 76
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 77
    :goto_0
    array-length v3, p1

    mul-int/lit8 v3, v3, 0x2

    if-ge v1, v3, :cond_0

    .line 78
    aget-object v3, p1, v2

    iget v3, v3, Lcom/badlogic/gdx/math/Vector2;->x:F

    aput v3, v0, v1

    add-int/lit8 v3, v1, 0x1

    .line 79
    aget-object v4, p1, v2

    iget v4, v4, Lcom/badlogic/gdx/math/Vector2;->y:F

    aput v4, v0, v3

    add-int/lit8 v1, v1, 0x2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {p0, v0}, Lcom/badlogic/gdx/physics/box2d/ChainShape;->createChain([F)V

    return-void
.end method

.method public createLoop([Lcom/badlogic/gdx/math/Vector2;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vertices"
        }
    .end annotation

    .line 48
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    new-array v1, v0, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 49
    :goto_0
    array-length v4, p1

    mul-int/lit8 v4, v4, 0x2

    const/4 v5, 0x1

    if-ge v2, v4, :cond_0

    .line 50
    aget-object v4, p1, v3

    iget v4, v4, Lcom/badlogic/gdx/math/Vector2;->x:F

    aput v4, v1, v2

    add-int/lit8 v4, v2, 0x1

    .line 51
    aget-object v6, p1, v3

    iget v6, v6, Lcom/badlogic/gdx/math/Vector2;->y:F

    aput v6, v1, v4

    add-int/lit8 v2, v2, 0x2

    add-int/2addr v3, v5

    goto :goto_0

    .line 53
    :cond_0
    iget-wide v2, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->addr:J

    div-int/lit8 v0, v0, 0x2

    invoke-direct {p0, v2, v3, v1, v0}, Lcom/badlogic/gdx/physics/box2d/ChainShape;->jniCreateLoop(J[FI)V

    .line 54
    iput-boolean v5, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->isLooped:Z

    return-void
.end method

.method public getType()Lcom/badlogic/gdx/physics/box2d/Shape$Type;
    .locals 1

    .line 42
    sget-object v0, Lcom/badlogic/gdx/physics/box2d/Shape$Type;->Chain:Lcom/badlogic/gdx/physics/box2d/Shape$Type;

    return-object v0
.end method

.method public isLooped()Z
    .locals 1

    .line 124
    iget-boolean v0, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->isLooped:Z

    return v0
.end method

.method public setNextVertex(FF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "nextVertexX",
            "nextVertexY"
        }
    .end annotation

    .line 115
    iget-wide v0, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->addr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/badlogic/gdx/physics/box2d/ChainShape;->jniSetNextVertex(JFF)V

    return-void
.end method

.method public setNextVertex(Lcom/badlogic/gdx/math/Vector2;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "nextVertex"
        }
    .end annotation

    .line 110
    iget v0, p1, Lcom/badlogic/gdx/math/Vector2;->x:F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector2;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/badlogic/gdx/physics/box2d/ChainShape;->setNextVertex(FF)V

    return-void
.end method

.method public setPrevVertex(FF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "prevVertexX",
            "prevVertexY"
        }
    .end annotation

    .line 100
    iget-wide v0, p0, Lcom/badlogic/gdx/physics/box2d/ChainShape;->addr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/badlogic/gdx/physics/box2d/ChainShape;->jniSetPrevVertex(JFF)V

    return-void
.end method

.method public setPrevVertex(Lcom/badlogic/gdx/math/Vector2;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "prevVertex"
        }
    .end annotation

    .line 95
    iget v0, p1, Lcom/badlogic/gdx/math/Vector2;->x:F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector2;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/badlogic/gdx/physics/box2d/ChainShape;->setPrevVertex(FF)V

    return-void
.end method
