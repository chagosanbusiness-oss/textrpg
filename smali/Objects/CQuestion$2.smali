.class LObjects/CQuestion$2;
.super Ljava/lang/Object;
.source "CQuestion.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LObjects/CQuestion;->handle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LObjects/CQuestion;

.field final synthetic val$obj:LObjects/CQuestion;


# direct methods
.method constructor <init>(LObjects/CQuestion;LObjects/CQuestion;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$obj"
        }
    .end annotation

    .line 99
    iput-object p1, p0, LObjects/CQuestion$2;->this$0:LObjects/CQuestion;

    iput-object p2, p0, LObjects/CQuestion$2;->val$obj:LObjects/CQuestion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 103
    iget-object p1, p0, LObjects/CQuestion$2;->val$obj:LObjects/CQuestion;

    invoke-virtual {p1}, LObjects/CQuestion;->done()V

    return-void
.end method
