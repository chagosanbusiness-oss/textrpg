.class public interface abstract LExtensions/IABillingManager$BillingUpdatesListener;
.super Ljava/lang/Object;
.source "IABillingManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/IABillingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BillingUpdatesListener"
.end annotation


# virtual methods
.method public abstract OnAcknowledgeFinished(Ljava/lang/String;ILjava/lang/String;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "purchaseToken",
            "result",
            "SkuType",
            "lastID"
        }
    .end annotation
.end method

.method public abstract OnBillingError(ILjava/lang/String;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "responseCode",
            "error",
            "lastID"
        }
    .end annotation
.end method

.method public abstract OnClientSetupFinished(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation
.end method

.method public abstract OnConsumeFinished(Ljava/lang/String;ILjava/lang/String;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "token",
            "result",
            "SkuType",
            "lastID"
        }
    .end annotation
.end method

.method public abstract OnProductUpdates(Ljava/util/List;ILjava/lang/String;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "purchases",
            "result",
            "SkuType",
            "lastID"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;I",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation
.end method

.method public abstract OnPurchaseUpdateFinished(Ljava/util/List;ILjava/lang/String;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "purchases",
            "result",
            "SkuType",
            "lastID"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;I",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation
.end method

.method public abstract OnQueryHistoryFinished(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation
.end method

.method public abstract OnQueryPurchasesFinished(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation
.end method

.method public abstract OnQuerySkuDetailsFinished(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation
.end method

.method public abstract OnSubsPriceChangeFinished(II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "result",
            "lastID"
        }
    .end annotation
.end method
