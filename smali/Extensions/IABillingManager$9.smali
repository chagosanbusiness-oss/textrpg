.class LExtensions/IABillingManager$9;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->consumeAsync(Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;

.field final synthetic val$onConsumeListener:Lcom/android/billingclient/api/ConsumeResponseListener;

.field final synthetic val$purchaseToken:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;Ljava/lang/String;Lcom/android/billingclient/api/ConsumeResponseListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$purchaseToken",
            "val$onConsumeListener"
        }
    .end annotation

    .line 572
    iput-object p1, p0, LExtensions/IABillingManager$9;->this$0:LExtensions/IABillingManager;

    iput-object p2, p0, LExtensions/IABillingManager$9;->val$purchaseToken:Ljava/lang/String;

    iput-object p3, p0, LExtensions/IABillingManager$9;->val$onConsumeListener:Lcom/android/billingclient/api/ConsumeResponseListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 576
    invoke-static {}, Lcom/android/billingclient/api/ConsumeParams;->newBuilder()Lcom/android/billingclient/api/ConsumeParams$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$9;->val$purchaseToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/ConsumeParams$Builder;->setPurchaseToken(Ljava/lang/String;)Lcom/android/billingclient/api/ConsumeParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/billingclient/api/ConsumeParams$Builder;->build()Lcom/android/billingclient/api/ConsumeParams;

    move-result-object v0

    .line 577
    iget-object v1, p0, LExtensions/IABillingManager$9;->this$0:LExtensions/IABillingManager;

    invoke-static {v1}, LExtensions/IABillingManager;->access$500(LExtensions/IABillingManager;)Lcom/android/billingclient/api/BillingClient;

    move-result-object v1

    iget-object v2, p0, LExtensions/IABillingManager$9;->val$onConsumeListener:Lcom/android/billingclient/api/ConsumeResponseListener;

    invoke-virtual {v1, v0, v2}, Lcom/android/billingclient/api/BillingClient;->consumeAsync(Lcom/android/billingclient/api/ConsumeParams;Lcom/android/billingclient/api/ConsumeResponseListener;)V

    return-void
.end method
