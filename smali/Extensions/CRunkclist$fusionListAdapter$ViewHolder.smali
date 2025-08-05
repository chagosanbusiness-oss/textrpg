.class LExtensions/CRunkclist$fusionListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "CRunkclist.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunkclist$fusionListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field public text:Landroid/widget/TextView;

.field final synthetic this$1:LExtensions/CRunkclist$fusionListAdapter;


# direct methods
.method private constructor <init>(LExtensions/CRunkclist$fusionListAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 166
    iput-object p1, p0, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->this$1:LExtensions/CRunkclist$fusionListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(LExtensions/CRunkclist$fusionListAdapter;LExtensions/CRunkclist$1;)V
    .locals 0

    .line 166
    invoke-direct {p0, p1}, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;-><init>(LExtensions/CRunkclist$fusionListAdapter;)V

    return-void
.end method
