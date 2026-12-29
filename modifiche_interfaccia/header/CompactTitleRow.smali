.class public final Lcom/connector/firewall/ui/CompactTitleRow;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function3;
.field public final state:Lcom/connector/firewall/ui/FirewallUiState;

.method public constructor <init>(Lcom/connector/firewall/ui/FirewallUiState;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/connector/firewall/ui/CompactTitleRow;->state:Lcom/connector/firewall/ui/FirewallUiState;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    move-object v0, p2
    check-cast v0, Landroidx/compose/runtime/Composer;
    const-string v1, "Connector"
    const/4 v2, 0x0
    invoke-static {v0, v2}, Lcom/connector/firewall/ui/CompactHeader;->style(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;
    move-result-object v2
    invoke-static {v1, v2, v0}, Lcom/connector/firewall/ui/CompactHeader;->text(Ljava/lang/String;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;)V
    iget-object v1, p0, Lcom/connector/firewall/ui/CompactTitleRow;->state:Lcom/connector/firewall/ui/FirewallUiState;
    invoke-virtual {v1}, Lcom/connector/firewall/ui/FirewallUiState;->isVpnRunning()Z
    move-result v1
    if-eqz v1, :off
    const-string v1, " · Blocco attivato"
    goto :status
    :off
    const-string v1, " · Blocco disattivato"
    :status
    const/4 v2, 0x1
    invoke-static {v0, v2}, Lcom/connector/firewall/ui/CompactHeader;->style(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;
    move-result-object v2
    invoke-static {v1, v2, v0}, Lcom/connector/firewall/ui/CompactHeader;->text(Ljava/lang/String;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;)V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
