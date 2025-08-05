.class LExtensions/IABillingManager$3;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->queryPurchaseDetails()V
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

    .line 374
    iput-object p1, p0, LExtensions/IABillingManager$3;->this$0:LExtensions/IABillingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 377
    iget-object v0, p0, LExtensions/IABillingManager$3;->this$0:LExtensions/IABillingManager;

    const-string v1, "inapp"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, LExtensions/IABillingManager;->access$600(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
