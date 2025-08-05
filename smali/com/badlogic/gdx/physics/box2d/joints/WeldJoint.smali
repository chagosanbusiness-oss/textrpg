.class public Lcom/badlogic/gdx/physics/box2d/joints/WeldJoint;
.super Lcom/badlogic/gdx/physics/box2d/Joint;
.source "WeldJoint.java"


# direct methods
.method public constructor <init>(Lcom/badlogic/gdx/physics/box2d/World;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "world",
            "addr"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/badlogic/gdx/physics/box2d/Joint;-><init>(Lcom/badlogic/gdx/physics/box2d/World;J)V

    return-void
.end method

.method private native jniGetReferenceAngle(J)F
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "addr"
        }
    .end annotation
.end method


# virtual methods
.method public getReferenceAngle()F
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/badlogic/gdx/physics/box2d/joints/WeldJoint;->addr:J

    invoke-direct {p0, v0, v1}, Lcom/badlogic/gdx/physics/box2d/joints/WeldJoint;->jniGetReferenceAngle(J)F

    move-result v0

    return v0
.end method
