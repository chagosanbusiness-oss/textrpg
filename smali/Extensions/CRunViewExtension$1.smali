.class LExtensions/CRunViewExtension$1;
.super Ljava/lang/Object;
.source "CRunViewExtension.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunViewExtension;->updateFont(Landroid/widget/TextView;LServices/CFontInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunViewExtension;

.field final synthetic val$size:I

.field final synthetic val$typeface:Landroid/graphics/Typeface;

.field final synthetic val$view:Landroid/widget/TextView;


# direct methods
.method constructor <init>(LExtensions/CRunViewExtension;Landroid/widget/TextView;Landroid/graphics/Typeface;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$view",
            "val$typeface",
            "val$size"
        }
    .end annotation

    .line 78
    iput-object p1, p0, LExtensions/CRunViewExtension$1;->this$0:LExtensions/CRunViewExtension;

    iput-object p2, p0, LExtensions/CRunViewExtension$1;->val$view:Landroid/widget/TextView;

    iput-object p3, p0, LExtensions/CRunViewExtension$1;->val$typeface:Landroid/graphics/Typeface;

    iput p4, p0, LExtensions/CRunViewExtension$1;->val$size:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 82
    iget-object v0, p0, LExtensions/CRunViewExtension$1;->val$view:Landroid/widget/TextView;

    iget-object v1, p0, LExtensions/CRunViewExtension$1;->val$typeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 83
    iget-object v0, p0, LExtensions/CRunViewExtension$1;->val$view:Landroid/widget/TextView;

    iget v1, p0, LExtensions/CRunViewExtension$1;->val$size:I

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 84
    iget-object v0, p0, LExtensions/CRunViewExtension$1;->val$view:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 85
    iget-object v0, p0, LExtensions/CRunViewExtension$1;->val$view:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->invalidate()V

    return-void
.end method
