.class LExtensions/IABillingManager$14;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Lcom/android/billingclient/api/PriceChangeConfirmationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->initiateUpdatePrice(Landroid/app/Activity;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;

.field final synthetic val$ID:I


# direct methods
.method constructor <init>(LExtensions/IABillingManager;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$ID"
        }
    .end annotation

    .line 725
    iput-object p1, p0, LExtensions/IABillingManager$14;->this$0:LExtensions/IABillingManager;

    iput p2, p0, LExtensions/IABillingManager$14;->val$ID:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPriceChangeConfirmationResult(Lcom/android/billingclient/api/BillingResult;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "billingResult"
        }
    .end annotation

    .line 728
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 730
    :cond_0
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    .line 734
    :goto_0
    iget-object v0, p0, LExtensions/IABillingManager$14;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$000(LExtensions/IABillingManager;)LExtensions/IABillingManager$BillingUpdatesListener;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    iget v1, p0, LExtensions/IABillingManager$14;->val$ID:I

    invoke-interface {v0, p1, v1}, LExtensions/IABillingManager$BillingUpdatesListener;->OnSubsPriceChangeFinished(II)V

    return-void
.end method
