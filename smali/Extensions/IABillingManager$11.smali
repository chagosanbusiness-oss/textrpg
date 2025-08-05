.class LExtensions/IABillingManager$11;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->queryPurchaseHistoryAsync(Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;

.field final synthetic val$executeWhenFinished:Ljava/lang/Runnable;

.field final synthetic val$skuType:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$skuType",
            "val$executeWhenFinished"
        }
    .end annotation

    .line 610
    iput-object p1, p0, LExtensions/IABillingManager$11;->this$0:LExtensions/IABillingManager;

    iput-object p2, p0, LExtensions/IABillingManager$11;->val$skuType:Ljava/lang/String;

    iput-object p3, p0, LExtensions/IABillingManager$11;->val$executeWhenFinished:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 613
    iget-object v0, p0, LExtensions/IABillingManager$11;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$500(LExtensions/IABillingManager;)Lcom/android/billingclient/api/BillingClient;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$11;->val$skuType:Ljava/lang/String;

    new-instance v2, LExtensions/IABillingManager$11$1;

    invoke-direct {v2, p0}, LExtensions/IABillingManager$11$1;-><init>(LExtensions/IABillingManager$11;)V

    invoke-virtual {v0, v1, v2}, Lcom/android/billingclient/api/BillingClient;->queryPurchaseHistoryAsync(Ljava/lang/String;Lcom/android/billingclient/api/PurchaseHistoryResponseListener;)V

    return-void
.end method
