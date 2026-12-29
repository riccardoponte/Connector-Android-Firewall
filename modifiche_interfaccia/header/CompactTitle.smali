.class public final Lcom/connector/firewall/ui/CompactTitle;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function2;
.field public final state:Lcom/connector/firewall/ui/FirewallUiState;

.method public constructor <init>(Lcom/connector/firewall/ui/FirewallUiState;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/connector/firewall/ui/CompactTitle;->state:Lcom/connector/firewall/ui/FirewallUiState;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactTitle;->state:Lcom/connector/firewall/ui/FirewallUiState;
    move-object v1, p1
    check-cast v1, Landroidx/compose/runtime/Composer;
    invoke-static {v0, v1}, Lcom/connector/firewall/ui/CompactHeader;->title(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/Composer;)V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
