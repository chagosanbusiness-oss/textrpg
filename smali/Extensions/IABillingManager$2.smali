.class LExtensions/IABillingManager$2;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->initiatePurchaseFlow(Landroid/app/Activity;Lcom/android/billingclient/api/SkuDetails;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$details:Lcom/android/billingclient/api/SkuDetails;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;Lcom/android/billingclient/api/SkuDetails;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$details",
            "val$activity"
        }
    .end annotation

    .line 290
    iput-object p1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    iput-object p2, p0, LExtensions/IABillingManager$2;->val$details:Lcom/android/billingclient/api/SkuDetails;

    iput-object p3, p0, LExtensions/IABillingManager$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "BillingManager"

    const-string v1, "Launching in-app purchase flow."

    .line 293
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    iget-object v0, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    iget-object v1, p0, LExtensions/IABillingManager$2;->val$details:Lcom/android/billingclient/api/SkuDetails;

    invoke-virtual {v1}, Lcom/android/billingclient/api/SkuDetails;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LExtensions/IABillingManager;->access$202(LExtensions/IABillingManager;Ljava/lang/String;)Ljava/lang/String;

    .line 295
    iget-object v0, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$300(LExtensions/IABillingManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$400(LExtensions/IABillingManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 297
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$2;->val$details:Lcom/android/billingclient/api/SkuDetails;

    .line 298
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setSkuDetails(Lcom/android/billingclient/api/SkuDetails;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    .line 299
    invoke-static {v1}, LExtensions/IABillingManager;->access$400(LExtensions/IABillingManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setObfuscatedProfileId(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    .line 300
    invoke-static {v1}, LExtensions/IABillingManager;->access$300(LExtensions/IABillingManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setObfuscatedAccountId(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    .line 301
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object v0

    .line 302
    iget-object v1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    invoke-static {v1}, LExtensions/IABillingManager;->access$500(LExtensions/IABillingManager;)Lcom/android/billingclient/api/BillingClient;

    move-result-object v1

    iget-object v2, p0, LExtensions/IABillingManager$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1, v2, v0}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;

    goto :goto_0

    .line 304
    :cond_0
    iget-object v0, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$300(LExtensions/IABillingManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 307
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$2;->val$details:Lcom/android/billingclient/api/SkuDetails;

    .line 308
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setSkuDetails(Lcom/android/billingclient/api/SkuDetails;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    .line 309
    invoke-static {v1}, LExtensions/IABillingManager;->access$300(LExtensions/IABillingManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setObfuscatedAccountId(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    .line 310
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object v0

    .line 311
    iget-object v1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    invoke-static {v1}, LExtensions/IABillingManager;->access$500(LExtensions/IABillingManager;)Lcom/android/billingclient/api/BillingClient;

    move-result-object v1

    iget-object v2, p0, LExtensions/IABillingManager$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1, v2, v0}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;

    goto :goto_0

    .line 314
    :cond_1
    iget-object v0, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$300(LExtensions/IABillingManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 317
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$2;->val$details:Lcom/android/billingclient/api/SkuDetails;

    .line 318
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setSkuDetails(Lcom/android/billingclient/api/SkuDetails;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    .line 319
    invoke-static {v1}, LExtensions/IABillingManager;->access$400(LExtensions/IABillingManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setObfuscatedProfileId(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    .line 320
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object v0

    .line 321
    iget-object v1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    invoke-static {v1}, LExtensions/IABillingManager;->access$500(LExtensions/IABillingManager;)Lcom/android/billingclient/api/BillingClient;

    move-result-object v1

    iget-object v2, p0, LExtensions/IABillingManager$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1, v2, v0}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;

    goto :goto_0

    .line 326
    :cond_2
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$2;->val$details:Lcom/android/billingclient/api/SkuDetails;

    .line 327
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setSkuDetails(Lcom/android/billingclient/api/SkuDetails;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    .line 328
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object v0

    .line 329
    iget-object v1, p0, LExtensions/IABillingManager$2;->this$0:LExtensions/IABillingManager;

    invoke-static {v1}, LExtensions/IABillingManager;->access$500(LExtensions/IABillingManager;)Lcom/android/billingclient/api/BillingClient;

    move-result-object v1

    iget-object v2, p0, LExtensions/IABillingManager$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1, v2, v0}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;

    :goto_0
    return-void
.end method
