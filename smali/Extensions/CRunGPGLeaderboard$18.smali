.class LExtensions/CRunGPGLeaderboard$18;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGLeaderboard;->actDisplayLBsUI(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
        "Landroid/content/Intent;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGLeaderboard;


# direct methods
.method constructor <init>(LExtensions/CRunGPGLeaderboard;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 825
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$18;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Landroid/content/Intent;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "intent"
        }
    .end annotation

    .line 828
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const v1, 0xd51c

    invoke-virtual {v0, p1, v1}, LRuntime/MMFRuntime;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "intent"
        }
    .end annotation

    .line 825
    check-cast p1, Landroid/content/Intent;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGLeaderboard$18;->onSuccess(Landroid/content/Intent;)V

    return-void
.end method
