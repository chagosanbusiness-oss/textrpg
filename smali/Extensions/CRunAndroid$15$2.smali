.class LExtensions/CRunAndroid$15$2;
.super Ljava/lang/Object;
.source "CRunAndroid.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroid$15;->onDenied(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LExtensions/CRunAndroid$15;


# direct methods
.method constructor <init>(LExtensions/CRunAndroid$15;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 1092
    iput-object p1, p0, LExtensions/CRunAndroid$15$2;->this$1:LExtensions/CRunAndroid$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1095
    iget-object v0, p0, LExtensions/CRunAndroid$15$2;->this$1:LExtensions/CRunAndroid$15;

    iget-object v0, v0, LExtensions/CRunAndroid$15;->this$0:LExtensions/CRunAndroid;

    iget-object v1, p0, LExtensions/CRunAndroid$15$2;->this$1:LExtensions/CRunAndroid$15;

    iget v1, v1, LExtensions/CRunAndroid$15;->val$askedId:I

    invoke-static {v0, v1}, LExtensions/CRunAndroid;->access$402(LExtensions/CRunAndroid;I)I

    .line 1096
    iget-object v0, p0, LExtensions/CRunAndroid$15$2;->this$1:LExtensions/CRunAndroid$15;

    iget-object v0, v0, LExtensions/CRunAndroid$15;->this$0:LExtensions/CRunAndroid;

    iget-object v0, v0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v1, 0x21

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method
