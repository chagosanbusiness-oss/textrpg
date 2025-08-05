.class LExtensions/CRunkclist$10;
.super Ljava/lang/Object;
.source "CRunkclist.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkclist;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunkclist;


# direct methods
.method constructor <init>(LExtensions/CRunkclist;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 974
    iput-object p1, p0, LExtensions/CRunkclist$10;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 978
    iget-object v0, p0, LExtensions/CRunkclist$10;->this$0:LExtensions/CRunkclist;

    iget-object v0, v0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 979
    iget-object v0, p0, LExtensions/CRunkclist$10;->this$0:LExtensions/CRunkclist;

    iget-object v0, v0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method
