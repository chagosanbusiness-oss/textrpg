.class LExtensions/CRunGPGAchievement$4;
.super Ljava/lang/Object;
.source "CRunGPGAchievement.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGAchievement;->actIncAchiev(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGAchievement;


# direct methods
.method constructor <init>(LExtensions/CRunGPGAchievement;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 531
    iput-object p1, p0, LExtensions/CRunGPGAchievement$4;->this$0:LExtensions/CRunGPGAchievement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "aBoolean"
        }
    .end annotation

    .line 534
    iget-object p1, p0, LExtensions/CRunGPGAchievement$4;->this$0:LExtensions/CRunGPGAchievement;

    const/4 v0, 0x0

    invoke-static {p1, v0}, LExtensions/CRunGPGAchievement;->access$202(LExtensions/CRunGPGAchievement;I)I

    .line 535
    iget-object p1, p0, LExtensions/CRunGPGAchievement$4;->this$0:LExtensions/CRunGPGAchievement;

    const-string v1, ""

    invoke-static {p1, v1}, LExtensions/CRunGPGAchievement;->access$302(LExtensions/CRunGPGAchievement;Ljava/lang/String;)Ljava/lang/String;

    .line 536
    iget-object p1, p0, LExtensions/CRunGPGAchievement$4;->this$0:LExtensions/CRunGPGAchievement;

    iget-object p1, p1, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "aBoolean"
        }
    .end annotation

    .line 531
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGAchievement$4;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
