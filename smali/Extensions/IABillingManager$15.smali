.class LExtensions/IABillingManager$15;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->initiateUpDowngradeFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/android/billingclient/api/SkuDetails;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$details:Lcom/android/billingclient/api/SkuDetails;

.field final synthetic val$proration:I

.field final synthetic val$purchaseToken:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;Ljava/lang/String;ILcom/android/billingclient/api/SkuDetails;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$purchaseToken",
            "val$proration",
            "val$details",
            "val$activity"
        }
    .end annotation

    .line 781
    iput-object p1, p0, LExtensions/IABillingManager$15;->this$0:LExtensions/IABillingManager;

    iput-object p2, p0, LExtensions/IABillingManager$15;->val$purchaseToken:Ljava/lang/String;

    iput p3, p0, LExtensions/IABillingManager$15;->val$proration:I

    iput-object p4, p0, LExtensions/IABillingManager$15;->val$details:Lcom/android/billingclient/api/SkuDetails;

    iput-object p5, p0, LExtensions/IABillingManager$15;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "BillingManager"

    const-string v1, "Launching in-app purchase flow."

    .line 784
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$15;->val$purchaseToken:Ljava/lang/String;

    .line 786
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;->setOldSkuPurchaseToken(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;

    move-result-object v0

    iget v1, p0, LExtensions/IABillingManager$15;->val$proration:I

    .line 787
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;->setReplaceSkusProrationMode(I)Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;

    move-result-object v0

    .line 788
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams;

    move-result-object v0

    .line 790
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v1

    .line 791
    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setSubscriptionUpdateParams(Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$15;->val$details:Lcom/android/billingclient/api/SkuDetails;

    .line 792
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setSkuDetails(Lcom/android/billingclient/api/SkuDetails;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    .line 793
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object v0

    .line 794
    iget-object v1, p0, LExtensions/IABillingManager$15;->this$0:LExtensions/IABillingManager;

    invoke-static {v1}, LExtensions/IABillingManager;->access$500(LExtensions/IABillingManager;)Lcom/android/billingclient/api/BillingClient;

    move-result-object v1

    iget-object v2, p0, LExtensions/IABillingManager$15;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1, v2, v0}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;

    return-void
.end method
