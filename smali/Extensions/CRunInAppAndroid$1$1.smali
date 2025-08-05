.class LExtensions/CRunInAppAndroid$1$1;
.super Ljava/lang/Object;
.source "CRunInAppAndroid.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunInAppAndroid$1;->OnPurchaseUpdateFinished(Ljava/util/List;ILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LExtensions/CRunInAppAndroid$1;

.field final synthetic val$SkuType:Ljava/lang/String;

.field final synthetic val$lastId:I


# direct methods
.method constructor <init>(LExtensions/CRunInAppAndroid$1;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$1",
            "val$SkuType",
            "val$lastId"
        }
    .end annotation

    .line 324
    iput-object p1, p0, LExtensions/CRunInAppAndroid$1$1;->this$1:LExtensions/CRunInAppAndroid$1;

    iput-object p2, p0, LExtensions/CRunInAppAndroid$1$1;->val$SkuType:Ljava/lang/String;

    iput p3, p0, LExtensions/CRunInAppAndroid$1$1;->val$lastId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 327
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$1;->val$SkuType:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, "inapp"

    .line 328
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$1;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v0, v0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object v0, v0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/4 v1, 0x1

    iget v2, p0, LExtensions/CRunInAppAndroid$1$1;->val$lastId:I

    invoke-virtual {v0, v1, v2}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_0

    .line 331
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$1;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v0, v0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object v0, v0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/4 v1, 0x3

    iget v2, p0, LExtensions/CRunInAppAndroid$1$1;->val$lastId:I

    invoke-virtual {v0, v1, v2}, LObjects/CExtension;->generateEvent(II)V

    :cond_1
    :goto_0
    return-void
.end method
