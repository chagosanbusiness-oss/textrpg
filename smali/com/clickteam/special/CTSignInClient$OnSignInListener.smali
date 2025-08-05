.class public interface abstract Lcom/clickteam/special/CTSignInClient$OnSignInListener;
.super Ljava/lang/Object;
.source "CTSignInClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/clickteam/special/CTSignInClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSignInListener"
.end annotation


# virtual methods
.method public abstract onSignDisconnected()V
.end method

.method public abstract onSignError(Ljava/lang/String;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "s",
            "mode"
        }
    .end annotation
.end method

.method public abstract onSignInComplete(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "account",
            "mode"
        }
    .end annotation
.end method

.method public abstract onSignOutComplete(Ljava/lang/Void;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation
.end method

.method public abstract onSignPending(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "status"
        }
    .end annotation
.end method
