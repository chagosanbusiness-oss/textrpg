.class LExtensions/CRunAndroidPlus$2;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements LExtensions/KeyboardHeight$HeightListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroidPlus;->createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroidPlus;


# direct methods
.method constructor <init>(LExtensions/CRunAndroidPlus;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 429
    iput-object p1, p0, LExtensions/CRunAndroidPlus$2;->this$0:LExtensions/CRunAndroidPlus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onHeightChanged(III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "height",
            "scaled",
            "orientation"
        }
    .end annotation

    .line 432
    iget-object p1, p0, LExtensions/CRunAndroidPlus$2;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {p1, p2}, LExtensions/CRunAndroidPlus;->access$102(LExtensions/CRunAndroidPlus;I)I

    return-void
.end method
