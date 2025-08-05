.class LExtensions/CRunkclist$4;
.super Ljava/lang/Object;
.source "CRunkclist.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkclist;->createView()V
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

    .line 391
    iput-object p1, p0, LExtensions/CRunkclist$4;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "hasFocus"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 395
    iget-object p1, p0, LExtensions/CRunkclist$4;->this$0:LExtensions/CRunkclist;

    const/4 p2, 0x0

    iput-boolean p2, p1, LExtensions/CRunkclist;->onfocus:Z

    .line 396
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->bHardKey:Z

    if-nez p1, :cond_0

    .line 397
    iget-object p1, p0, LExtensions/CRunkclist$4;->this$0:LExtensions/CRunkclist;

    invoke-virtual {p1}, LExtensions/CRunkclist;->focusNext()Z

    :cond_0
    return-void
.end method
