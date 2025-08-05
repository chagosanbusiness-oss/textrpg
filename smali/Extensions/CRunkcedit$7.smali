.class LExtensions/CRunkcedit$7;
.super Ljava/lang/Object;
.source "CRunkcedit.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkcedit;->createRunView(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunkcedit;


# direct methods
.method constructor <init>(LExtensions/CRunkcedit;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 498
    iput-object p1, p0, LExtensions/CRunkcedit$7;->this$0:LExtensions/CRunkcedit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 502
    iget-object v0, p0, LExtensions/CRunkcedit$7;->this$0:LExtensions/CRunkcedit;

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p1

    invoke-static {v0, p1}, LExtensions/CRunkcedit;->access$302(LExtensions/CRunkcedit;I)I

    return-void
.end method
