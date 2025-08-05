.class LExtensions/CRunInAppAndroid$1;
.super Ljava/lang/Object;
.source "CRunInAppAndroid.java"

# interfaces
.implements LExtensions/IABillingManager$BillingUpdatesListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunInAppAndroid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunInAppAndroid;


# direct methods
.method constructor <init>(LExtensions/CRunInAppAndroid;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 196
    iput-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnAcknowledgeFinished(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 1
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

    .line 265
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Acknowledge finished: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", iD: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 266
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/4 v0, 0x0

    invoke-static {p1, v0}, LExtensions/CRunInAppAndroid;->access$702(LExtensions/CRunInAppAndroid;Z)Z

    if-nez p2, :cond_2

    if-eqz p3, :cond_1

    const-string p1, "inapp"

    .line 269
    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 270
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0x11

    invoke-virtual {p1, p2, p4}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 272
    :cond_0
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0x12

    invoke-virtual {p1, p2, p4}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 275
    :cond_1
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/16 p2, 0x406

    invoke-static {p1, p2}, LExtensions/CRunInAppAndroid;->access$202(LExtensions/CRunInAppAndroid;I)I

    .line 276
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const-string p2, "Ack. missing Type"

    invoke-static {p1, p2}, LExtensions/CRunInAppAndroid;->access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    .line 277
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0xb

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method public OnBillingError(ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "responseCode",
            "error",
            "ID"
        }
    .end annotation

    .line 386
    iget-object p3, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {p3, p1}, LExtensions/CRunInAppAndroid;->access$202(LExtensions/CRunInAppAndroid;I)I

    .line 387
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {p1, p2}, LExtensions/CRunInAppAndroid;->access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    .line 388
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/4 p2, 0x0

    invoke-static {p1, p2}, LExtensions/CRunInAppAndroid;->access$702(LExtensions/CRunInAppAndroid;Z)Z

    .line 389
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    iget-object p1, p1, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget p1, p1, LRunLoop/CRun;->rh2PauseCompteur:I

    const/16 p3, 0xb

    if-eqz p1, :cond_0

    .line 390
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1, p3, p2}, LObjects/CExtension;->activityEvent(II)V

    goto :goto_0

    .line 392
    :cond_0
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1, p3, p2}, LObjects/CExtension;->pushEvent(II)V

    .line 393
    :goto_0
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {p1}, LExtensions/CRunInAppAndroid;->access$1000(LExtensions/CRunInAppAndroid;)V

    return-void
.end method

.method public OnClientSetupFinished(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    .line 200
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/4 v0, 0x1

    invoke-static {p1, v0}, LExtensions/CRunInAppAndroid;->access$002(LExtensions/CRunInAppAndroid;Z)Z

    return-void
.end method

.method public OnConsumeFinished(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 1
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

    .line 284
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Consume finished: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", iD: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 285
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/4 v0, 0x0

    invoke-static {p1, v0}, LExtensions/CRunInAppAndroid;->access$702(LExtensions/CRunInAppAndroid;Z)Z

    if-nez p2, :cond_2

    if-eqz p3, :cond_1

    const-string p1, "inapp"

    .line 289
    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 290
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/4 p2, 0x5

    invoke-virtual {p1, p2, p4}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 292
    :cond_0
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/4 p2, 0x6

    invoke-virtual {p1, p2, p4}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 297
    :cond_1
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/16 p2, 0x406

    invoke-static {p1, p2}, LExtensions/CRunInAppAndroid;->access$202(LExtensions/CRunInAppAndroid;I)I

    .line 298
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const-string p2, "Consume miissing Type"

    invoke-static {p1, p2}, LExtensions/CRunInAppAndroid;->access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    .line 299
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0xb

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method public OnProductUpdates(Ljava/util/List;ILjava/lang/String;I)V
    .locals 0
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

    const-string p1, "No implemented ..."

    .line 381
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public OnPurchaseUpdateFinished(Ljava/util/List;ILjava/lang/String;I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x10,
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

    .line 306
    iget-object p4, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/4 v0, 0x0

    invoke-static {p4, v0}, LExtensions/CRunInAppAndroid;->access$702(LExtensions/CRunInAppAndroid;Z)Z

    .line 307
    iget-object p4, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {p4, p2}, LExtensions/CRunInAppAndroid;->access$202(LExtensions/CRunInAppAndroid;I)I

    .line 308
    iget-object p4, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const-string v1, ""

    invoke-static {p4, v1}, LExtensions/CRunInAppAndroid;->access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    if-nez p2, :cond_2

    if-eqz p1, :cond_5

    .line 313
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/android/billingclient/api/Purchase;

    .line 315
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Checking a purchase with ID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 317
    invoke-virtual {p4}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 318
    iget-object v1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v1}, LExtensions/CRunInAppAndroid;->access$800(LExtensions/CRunInAppAndroid;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 319
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p4}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 321
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 322
    iget-object v3, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v3, p2}, LExtensions/CRunInAppAndroid;->access$402(LExtensions/CRunInAppAndroid;I)I

    .line 323
    iget-object v3, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const-string v4, "Purchase end OK"

    invoke-static {v3, v4}, LExtensions/CRunInAppAndroid;->access$902(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    .line 324
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v4, LExtensions/CRunInAppAndroid$1$1;

    invoke-direct {v4, p0, p3, v2}, LExtensions/CRunInAppAndroid$1$1;-><init>(LExtensions/CRunInAppAndroid$1;Ljava/lang/String;I)V

    invoke-virtual {v3, v4}, LRuntime/MMFRuntime;->runOnRuntimeThread(Ljava/lang/Runnable;)V

    .line 337
    iget-object v3, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v3}, LExtensions/CRunInAppAndroid;->access$800(LExtensions/CRunInAppAndroid;)Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_5

    .line 348
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/android/billingclient/api/Purchase;

    .line 349
    iget-object v1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v1}, LExtensions/CRunInAppAndroid;->access$800(LExtensions/CRunInAppAndroid;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 350
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p4}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 352
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 353
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v4, LExtensions/CRunInAppAndroid$1$2;

    invoke-direct {v4, p0, p3, v2, p2}, LExtensions/CRunInAppAndroid$1$2;-><init>(LExtensions/CRunInAppAndroid$1;Ljava/lang/String;II)V

    invoke-virtual {v3, v4}, LRuntime/MMFRuntime;->runOnRuntimeThread(Ljava/lang/Runnable;)V

    .line 370
    iget-object v3, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v3}, LExtensions/CRunInAppAndroid;->access$800(LExtensions/CRunInAppAndroid;)Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 376
    :cond_5
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {p1}, LExtensions/CRunInAppAndroid;->access$1000(LExtensions/CRunInAppAndroid;)V

    return-void
.end method

.method public OnQueryHistoryFinished(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 206
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0x14

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_0
    return-void
.end method

.method public OnQueryPurchasesFinished(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    .line 229
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LExtensions/CRunInAppAndroid;->access$602(LExtensions/CRunInAppAndroid;I)I

    .line 230
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v0, v1}, LExtensions/CRunInAppAndroid;->access$202(LExtensions/CRunInAppAndroid;I)I

    .line 231
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const-string v2, ""

    invoke-static {v0, v2}, LExtensions/CRunInAppAndroid;->access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    .line 232
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v0, p1}, LExtensions/CRunInAppAndroid;->access$402(LExtensions/CRunInAppAndroid;I)I

    .line 233
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {}, LExtensions/CRunInAppAndroid;->access$500()LExtensions/IABillingManager;

    move-result-object v0

    invoke-virtual {v0}, LExtensions/IABillingManager;->getPurchaseSize()I

    move-result v0

    invoke-static {p1, v0}, LExtensions/CRunInAppAndroid;->access$602(LExtensions/CRunInAppAndroid;I)I

    .line 234
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {p1}, LExtensions/CRunInAppAndroid;->access$600(LExtensions/CRunInAppAndroid;)I

    move-result p1

    if-lez p1, :cond_0

    .line 236
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0x10

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 240
    :cond_0
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0x18

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 242
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/16 v0, 0x11

    invoke-static {p1, v0}, LExtensions/CRunInAppAndroid;->access$202(LExtensions/CRunInAppAndroid;I)I

    .line 243
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const-string v0, "No Purchase available."

    invoke-static {p1, v0}, LExtensions/CRunInAppAndroid;->access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    .line 244
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0xb

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :goto_0
    const-string p1, "Query purchases was successful ..."

    .line 247
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public OnQuerySkuDetailsFinished(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    .line 212
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LExtensions/CRunInAppAndroid;->access$102(LExtensions/CRunInAppAndroid;I)I

    .line 213
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v0, v1}, LExtensions/CRunInAppAndroid;->access$202(LExtensions/CRunInAppAndroid;I)I

    .line 214
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const-string v2, ""

    invoke-static {v0, v2}, LExtensions/CRunInAppAndroid;->access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    .line 215
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {v0, p1}, LExtensions/CRunInAppAndroid;->access$402(LExtensions/CRunInAppAndroid;I)I

    .line 216
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {}, LExtensions/CRunInAppAndroid;->access$500()LExtensions/IABillingManager;

    move-result-object v0

    invoke-virtual {v0}, LExtensions/IABillingManager;->getInventorySize()I

    move-result v0

    invoke-static {p1, v0}, LExtensions/CRunInAppAndroid;->access$102(LExtensions/CRunInAppAndroid;I)I

    .line 218
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    invoke-static {p1}, LExtensions/CRunInAppAndroid;->access$100(LExtensions/CRunInAppAndroid;)I

    move-result p1

    if-lez p1, :cond_0

    .line 220
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1, v1, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 221
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0xf

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_0
    const-string p1, "Query inventory was successful ..."

    .line 223
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public OnSubsPriceChangeFinished(II)V
    .locals 2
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

    .line 252
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LExtensions/CRunInAppAndroid;->access$702(LExtensions/CRunInAppAndroid;Z)Z

    if-nez p1, :cond_0

    .line 255
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0x15

    invoke-virtual {p1, v0, p2}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 259
    :cond_0
    iget-object p1, p0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object p1, p1, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0x16

    invoke-virtual {p1, v0, p2}, LObjects/CExtension;->pushEvent(II)V

    :goto_0
    return-void
.end method
