.class public interface abstract Lcom/badlogic/gdx/physics/box2d/ContactListener;
.super Ljava/lang/Object;
.source "ContactListener.java"


# virtual methods
.method public abstract beginContact(Lcom/badlogic/gdx/physics/box2d/Contact;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contact"
        }
    .end annotation
.end method

.method public abstract endContact(Lcom/badlogic/gdx/physics/box2d/Contact;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contact"
        }
    .end annotation
.end method

.method public abstract postSolve(Lcom/badlogic/gdx/physics/box2d/Contact;Lcom/badlogic/gdx/physics/box2d/ContactImpulse;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "contact",
            "impulse"
        }
    .end annotation
.end method

.method public abstract preSolve(Lcom/badlogic/gdx/physics/box2d/Contact;Lcom/badlogic/gdx/physics/box2d/Manifold;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "contact",
            "oldManifold"
        }
    .end annotation
.end method
