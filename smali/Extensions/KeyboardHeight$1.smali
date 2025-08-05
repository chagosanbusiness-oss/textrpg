.class LExtensions/KeyboardHeight$1;
.super Ljava/lang/Object;
.source "KeyboardHeight.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/KeyboardHeight;-><init>(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/KeyboardHeight;


# direct methods
.method constructor <init>(LExtensions/KeyboardHeight;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 47
    iput-object p1, p0, LExtensions/KeyboardHeight$1;->this$0:LExtensions/KeyboardHeight;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 1

    .line 50
    iget-object v0, p0, LExtensions/KeyboardHeight$1;->this$0:LExtensions/KeyboardHeight;

    invoke-virtual {v0}, LExtensions/KeyboardHeight;->handleGlobalLayout()V

    return-void
.end method
