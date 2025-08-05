.class LExtensions/IABillingManager$10;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->queryHistoryPurchases()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 591
    iput-object p1, p0, LExtensions/IABillingManager$10;->this$0:LExtensions/IABillingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 594
    iget-object v0, p0, LExtensions/IABillingManager$10;->this$0:LExtensions/IABillingManager;

    invoke-virtual {v0}, LExtensions/IABillingManager;->areSubscriptionsSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 595
    iget-object v0, p0, LExtensions/IABillingManager$10;->this$0:LExtensions/IABillingManager;

    const/4 v1, 0x0

    const-string v2, "subs"

    invoke-static {v0, v2, v1}, LExtensions/IABillingManager;->access$1400(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
