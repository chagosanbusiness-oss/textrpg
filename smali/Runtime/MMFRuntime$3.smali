.class LRuntime/MMFRuntime$3;
.super Ljava/lang/Object;
.source "MMFRuntime.java"

# interfaces
.implements Landroid/view/View$OnSystemUiVisibilityChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LRuntime/MMFRuntime;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LRuntime/MMFRuntime;


# direct methods
.method constructor <init>(LRuntime/MMFRuntime;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 871
    iput-object p1, p0, LRuntime/MMFRuntime$3;->this$0:LRuntime/MMFRuntime;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSystemUiVisibilityChange(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 874
    iget-object v0, p0, LRuntime/MMFRuntime$3;->this$0:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/2addr v0, p1

    iget-object v1, p0, LRuntime/MMFRuntime$3;->this$0:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->nav_flag:I

    if-eq v0, v1, :cond_0

    .line 875
    iget-object v0, p0, LRuntime/MMFRuntime$3;->this$0:LRuntime/MMFRuntime;

    const/16 v1, 0x5dc

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->VisibilityUiChange(I)V

    .line 876
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Visibility value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " nav Flags: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LRuntime/MMFRuntime$3;->this$0:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->nav_flag:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method
