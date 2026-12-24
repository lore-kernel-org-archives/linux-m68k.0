Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126628;
	b=BUIqM077uFItmUETTrRvP7zzQbBSr9/p8jFQc9kn1bq7OBFhnM5auFx7vTfOGoWIjERr
	 9gizW8RQFcEu4oNmJAxcT7IGVH5FWfrBjk1HdCM88s5xxEk93zLLs1Q7NNPxKGbGW517t
	 z0gz7ISf8UGnBUPeANW9yevTtWhJE4IRzuDGKcwg68mpGdr6n2F2FSgO064r4adz7iXSg
	 O9vZTsWxpwfKsCljmHSAwb0blkFdgp3XclGZm8r2Fdo47/yNU62pxeS36vn7cTlTPKC8F
	 3jjqGMiUwNg1GTol7eDJ0whE1tZCCtcSmfgato0Vy16ZYMXeBVtoqGuPFjCyKVzQdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126628;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Subject:From:To:Cc:
	 Date:Message-ID:In-Reply-To:References:X-sashiko-severity:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gDJbWawXsyIxD1X8gU3mXKtXb9ab0NM5khjZx7PUCFU=;
	b=F0cczuNIpDvjg5ylrCv1XbN55/A4rf463bu/PFH4PuQ15+r/2R6xh46OXkF0p5DDi7tw
	 13fcsAJK76yWfnAmZKJMx6RAAfi5b8iiQ0L0TODA0CG5XQHjkYgvm1rkbzBVxSIlM5Gf9
	 sKPkHUPfXj7v5JNoOb4q2zV+lmpi0IqmaPG4wCfCvkKhIBNmMWsRYDWfODoBZDxor3omS
	 9lq8++9NrpeBO+Vqk30M8G6/IwY6chm3lZzy+uVexVb3P1A3DKvbV31D2EhcOCgupy4jS
	 Ebjpt2Dl733URUtk21F/hDqJke73lm+DpLCImmvDR/eLnAX3EhAbx6hJVRdeB7K3OPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXaBsPHX;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D840606A326
	for <linux-m68k@lists.linux-m68k.org>; Thu, 24 Dec 2026 15:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D840606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXaBsPHX
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3A6F2600F8;
	Thu, 24 Dec 2026 15:37:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A601F000D9;
	Thu, 24 Dec 2026 15:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798126626;
	bh=gDJbWawXsyIxD1X8gU3mXKtXb9ab0NM5khjZx7PUCFU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DXaBsPHXBITKzwRUoOtaN26Nohm7WE4DUQj8TPl+Iwy1jmXTTZ2dm3PE6xqu5/HtR
	 6z9wi6ZBRVhjcHK85Qh5ufAiOFUp9MAeaz1N7rhoVSxW4XUicqqSUy87LNexhV4ImY
	 +/8cjGSGCp5Y2wgBgtPuXB6TJ1b3yCy/fIGQHyra4AGtl7tKrjKWB4Iz+zD7NS3IL7
	 HqVHrrGQWeAOLhgyfBzEcgYVrQ01Jz2elBLQLYjiJf7aeBE7hxW+CQrIFm886XDTfL
	 SXB9aErrc2vLuGYhtOeiYP90ZRWgMZj4mQLFB+nuKz4hWu3k3mVmzYZbGFkR3LwiWs
	 iEU3o7GnifDyw==
Subject:
 Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
From: netdev-bot+sashiko@kernel.org
To: olivier.2.smet@gmail.com
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Thu, 24 Dec 2026 15:37:06 +0000
Message-ID: <179812662605.179043.17267175297358086238@kernel.org>
In-Reply-To: <20261221153550.50992-1-olivier.2.smet@gmail.com>
References: <20261221153550.50992-1-olivier.2.smet@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: 7990: unlocked tx_full update in lance_start_xmit() races
  with IRQ

Pre-existing issues:
- [High] The TX error-restart path in lance_tx() empties the ring and
  clears lp->tx_full but never wakes the stopped queue.
- [Medium] hplance_netdev_ops (hplance.c:71-81) does not register
  .ndo_tx_timeout, while mvme147's lance_netdev_ops registers the…
- [Low] lance_start_xmit() (7990.c:549-553) has an early return for a
  full ring.
- [Low] lance_open() (7990.c:503-507) calls request_irq(lp->irq,
  lance_interrupt, IRQF_SHARED, ...) and lance_reset() before…

--

net: 7990: do not wake the TX queue while the ring is full

This patch changes the wake check in lance_interrupt(). The TX queue is
now woken only when TX_BUFFS_AVAIL > 0, rather than on any interrupt while
tx_full is set. The patch also sets tx_full when lance_start_xmit() drops
a frame on a full ring, so that a later TX interrupt wakes the queue.

> diff --git a/drivers/net/ethernet/amd/7990.c b/drivers/net/ethernet/amd/7990.c
> index 27792a52b6cff..a4a87f0b08354 100644
> --- a/drivers/net/ethernet/amd/7990.c
> +++ b/drivers/net/ethernet/amd/7990.c
> @@ -482,7 +482,7 @@ lance_interrupt(int irq, void *dev_id)
>  		WRITERDP(lp, LE_C0_STRT);
>  	}
>  
> -	if (lp->tx_full && netif_queue_stopped(dev) && (TX_BUFFS_AVAIL >= 0)) {
> +	if (lp->tx_full && netif_queue_stopped(dev) && TX_BUFFS_AVAIL > 0) {
>  		lp->tx_full = 0;
>  		netif_wake_queue(dev);
>  	}

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Can the
TX error restart path in lance_tx() still leave the queue stopped with
tx_full cleared?

Both in-tree users (hplance and mvme147) use LANCE_LOG_TX_BUFFERS=1, so the
ring has two entries. With one frame in flight, TX_BUFFS_AVAIL is 0. That
means lance_start_xmit() always returns with the queue stopped and
tx_full = 1.

If that frame completes with LE_T3_BUF or LE_T3_UFL, lance_tx() does this:

drivers/net/ethernet/amd/7990.c:lance_tx() {
    ...
			if (status & (LE_T3_BUF|LE_T3_UFL)) {
				...
				WRITERDP(lp, LE_C0_STOP);
				lance_init_ring(dev);
				load_csrs(lp);
				init_restart_lance(lp);
				return 0;
			}
    ...
}

lance_init_ring() resets tx_old and tx_new to 0 and sets lp->tx_full = 0.
Nothing on this path calls netif_wake_queue().

Back in lance_interrupt(), the check above is false because tx_full is
now 0. The ring is empty, so no further TINT arrives. Later RX interrupts
fail the same tx_full test, and the stack won't call ndo_start_xmit on a
stopped queue.

This is the state the commit message describes: "returns with the queue
stopped but tx_full cleared. Nothing wakes the queue again until the TX
watchdog fires five seconds later". On mvme147 the stall lasts until
lance_tx_timeout() runs.

The LE_T3_CLOS branch in lance_tx() has the same structure. It is only
taken when lp->auto_select is set, and neither in-tree user sets it.

For comparison, sunlance.c sends its restart paths through a wake check
that has no tx_full gate:

drivers/net/ethernet/amd/sunlance.c:lance_tx_dvma() {
    ...
out:
	if (netif_queue_stopped(dev) &&
	    TX_BUFFS_AVAIL > 0)
		netif_wake_queue(dev);
    ...
}

Would it make sense to drop the lp->tx_full term from this check? The
other option is to call netif_wake_queue() after init_restart_lance() in
both restart branches of lance_tx().

[Severity: Medium]
This is also a pre-existing issue that the patch doesn't touch. In
hplance.c, hplance_netdev_ops does not set .ndo_tx_timeout. mvme147's
lance_netdev_ops does set it, to lance_tx_timeout().

netdev_watchdog_up() returns early when ndo_tx_timeout is NULL:

net/sched/sch_generic.c:netdev_watchdog_up() {
	if (!dev->netdev_ops->ndo_tx_timeout)
		return;
    ...
}

ndo_tx_timeout is optional, so this is not a bug by itself. Without it,
though, hplance has no watchdog recovery. The lance_tx() restart stall
above would then last until ifdown/ifup instead of about 5 seconds.

Should hplance_netdev_ops also register lance_tx_timeout()?

> @@ -547,6 +547,7 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb, struct net_device *dev)
>  	netif_stop_queue(dev);
>  
>  	if (!TX_BUFFS_AVAIL) {
> +		lp->tx_full = 1;
>  		dev_consume_skb_any(skb);
>  		return NETDEV_TX_OK;
>  	}

[Severity: Medium]
Can this new store race with lance_interrupt()?

The TX_BUFFS_AVAIL check and the lp->tx_full = 1 store here run
without lp->devlock and with interrupts enabled. The tail of
lance_start_xmit() does the same check-and-set under
spin_lock_irqsave(&lp->devlock, flags), so that it is atomic against
lance_interrupt(). This early-return path has no such protection.

Consider this ordering:

  lance_start_xmit()            lance_interrupt()
  netif_stop_queue(dev);
  !TX_BUFFS_AVAIL is true
                                spin_lock(&lp->devlock);
                                lance_tx() reclaims the ring
                                lp->tx_full is still 0, so
                                netif_wake_queue() is skipped
                                spin_unlock(&lp->devlock);
  lp->tx_full = 1;
  return NETDEV_TX_OK;

At this point the queue is stopped, tx_full is set and the ring is
empty. No further TINT will arrive to wake the queue.

TX then stays stalled until an unrelated RX interrupt passes the wake
check in lance_interrupt(). On mvme147 the TX watchdog can also
recover it. hplance has no .ndo_tx_timeout, so there it would wait for
RX traffic only.

With the first hunk applied, this branch should rarely be reached, so
the window is small. It is still the same lost-wakeup outcome the
patch is trying to remove.

Would it be better to take lp->devlock around the TX_BUFFS_AVAIL check
and the tx_full store here, the same way the end of lance_start_xmit()
does?

[Severity: Low]
This isn't a bug introduced by this patch, but this branch discards the
frame without copying it into the ring. It frees the skb with
dev_consume_skb_any(), which is SKB_CONSUMED, and it does not increment
dev->stats.tx_dropped.

Should this use dev_kfree_skb_any() and bump dev->stats.tx_dropped, so
that the drop shows up in the interface counters and in drop tracing?

With this patch applied, the branch should be close to unreachable. Every
path that starts or wakes the queue now checks for a free slot first.

[Severity: Low]
This is a pre-existing issue in code the patch doesn't touch. In
lance_open(), the handler is registered with IRQF_SHARED before devlock
is initialized:

drivers/net/ethernet/amd/7990.c:lance_open() {
    ...
	if (request_irq(lp->irq, lance_interrupt, IRQF_SHARED, lp->name, dev))
		return -EAGAIN;

	res = lance_reset(dev);
	spin_lock_init(&lp->devlock);
	netif_start_queue(dev);
    ...
}

If another device on the shared line raises an interrupt in that window,
lance_interrupt() calls spin_lock(&lp->devlock) on a lock that is not yet
initialized. With CONFIG_DEBUG_SPINLOCK or lockdep this produces a
warning. The LANCE's own interrupt is only enabled after lance_open()
returns, so only a foreign shared interrupt can hit this window.

Could spin_lock_init() move ahead of request_irq(), or into the probe
path?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221153550.50992-1-olivier.2.smet%40gmail.com
