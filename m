Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702699;
	b=YmAYA0P9r7HkReHa/KZuN3Ps97WfnyWVFSDYzjSHcNL73iMBjUfgiwzXD3xjhspsHGWh
	 XKEQ54Ye6VSJR511fdSIRF6zD1SnQbCBaLjiQKi5UB3YNRzvp6xOuk+M3xW+41r8Q/LCD
	 d794H9k3I4NiNNDmKQNqP4jZsCoj+M0JeJJjRVxp3J6+2/5dteCp0FECN35nfUVWEf+lE
	 fJ9tUjfv1Kj65O6NMzIW1IfHcb43Jd03oW1Qp7MQbksq4uPpsvY5mZVqo1+x3vyxaE9wW
	 9t47RaOTB5S752Oa4q0KR9yXG1A4ActcTkDBDmC5yeE/mB51ieClLjYXpmNpXH4RsVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YKYzj1Xv1iPW0o1ZLbb3ofE+cg3XN/eeVRqsqdNF53w=;
	b=xpIpldSQHzO03kI2N24JOh9UP+xn/7jK4FSA7OgyvRYOgtKuu3tk/CiSDVdIMprYcnl8
	 84iizatUY4CMQ2s3CcufnGx4fBLQfuVpoklnVVCzc+Rze0kZNguEzYIbyjnFmR7vKt8Mm
	 yylIBrClg2Ynf5Ma5LESrAV9tibzvYYnsydFU2cNpo50dAN8mnH1pHo6k3U1VmaZqLUP9
	 qIx1VkTP1TOKb2IomxdXw8EdfyHR4Rzropc/2K2MW8peYJ7QC6v2vM8rnUAvTLtruEEOS
	 XpM8V8WtWyVXLlYgyW1rrzU+GHoaO6a1BZkz24m5No7g2Z7oJo8b8B3JXU+OpJkkpNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VcIc/XYG";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4303D606A689
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 07:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4303D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcIc/XYG
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so6063931a12.1
        for <linux-m68k@lists.linux-m68k.org>; Wed, 30 Dec 2026 23:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702698; x=1799307498; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YKYzj1Xv1iPW0o1ZLbb3ofE+cg3XN/eeVRqsqdNF53w=;
        b=VcIc/XYGn5inZ2CVnvv6c0ELV9GsEbLneqTDIHuNYf9WFGOdtMUUuJCUpTbXZLHGOz
         bgLuAt6aDu+2Q4laodU/7LR3EpYnTq6lJ9TY6fM1z6qi6ZjmWUt81Nrvi+Ixe+u2v4FA
         ZMTMvmynAKlF5Zyfcp3LHMUcpgqprdiL3P9uYx2umHoV0OnUGDKT473Z74zUPNELTupv
         4+KHVgoFs/aLGnLvz13uOAzhQo98IFvDMiulkaOLsHaFAJ6EsBn9HinFsBLVZKxttU6m
         OQ1odp5Dvm4ao+wIDWPdMWXOiG2OM3aJRAZ46gN+up3yNj89VRz9urD4yz/FOYstAXez
         QwmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702698; x=1799307498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YKYzj1Xv1iPW0o1ZLbb3ofE+cg3XN/eeVRqsqdNF53w=;
        b=pNmU9Zw3xOc2ybLORxV8C57E1t+85AIEmEd8db+4LrAVxz1jD8Wd2tW7IGBHj+Wi1G
         3GvJCA7Vf8lgPh6hk4zJ8/1RajzKkg4cMzxHrirpa9YcDUfLlGDopCUzP+LcTudSDmTH
         tvvadIXh8rouTUPQkBEhKivu4mx7bBnF4KlH7DWxpQBzkKtHRAN8158EjYc9vCDbcxf7
         EtUiMOFkZbmH7TaWZ7339CdNR8kGU0g86xOTeW/zdVw/jZse84E6Dfbu1n5wIPEqX8QS
         WK4Nu2MmYxDF+isjdmGy++L4sYTf0/xkNg6kc58R+7EtVkXImIRpGNMlUK9tfI9T7IzO
         9A7w==
X-Forwarded-Encrypted: i=1; AL+hErEjv55o7iHbe7y8HRWS2eNE/bVlb71QO+Ph3GovlUu15mx1LYTfxBeXvUOymAFB0r12H8U2qzThxGo2@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uG/p1rSUqVSzJkSRbVnvUlp6LAv/WViLbCriF+KEDfb5gz2Y+v/
	qXhKEJOLKEQsopkEUK5c6NVRP4LkbRRBpA/DCooyG9CWlx8I7FInkPxT
X-Gm-Gg: AZFdTZeG+j3mw5yalionndiHL00gcnyRjFxvxIOtW8TT6vRI+kBpsmAWzZUCIzKlVfY
	UZMeO1vPvHH3Gf8KPEoRJFcga0dB1ntMxK1N3BUybMNszWNutr5uN7V5pgrKm+jDppx8Bp7dBRa
	CrF9IV/T2aWAEo4E0oVa1oqJRYCTkOeBevO//vng0QFregpcJs5sZJcn/83qRcVzO4O3wyeYesD
	j2IDxD+6hIiSIvm8WYShz9PMWIqVNVsZul/5SbWILWuY5qa48/Ka6U0yMTVXfbnGTGQGvNYWMwf
	7SK07pOki0UB5RTRHYs1o4yCizd90dfiuGm6QS+KTTFF2JyX06Iq8aIMxW45ztuNFumwf3RE+KL
	5suYYXtntkv24J/NKgwodOHgE9MuhzcSfriTzVJHv3ZmWkdHuhdY2ACu/qezwtfPqrERIL5+HmP
	xriaaTAd0lAaooopHdjmRIj3VheqURQzfa+lQiP0W4IYQ2K+iOSzR1BU6jlj2rCJv3ZK7Uo536J
	2dvGptwpq8K51r0e5SeqhwnXHGJJkJue7wsKrBawXWDpXuZtd/F6lgAsJMaiF97GcI5oeTiNy6p
	fE7z7zUBJWUqvb88UqOs/Lvd1eRo8OjKDwA=
X-Received: by 2002:a05:6a20:a124:b0:430:23ae:8c7c with SMTP id adf61e73a8af0-430ddd08479mr25032938637.50.1798702698467;
        Wed, 30 Dec 2026 23:38:18 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce46f97995csm10348595a12.20.2026.12.30.23.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:38:18 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Finn Thain <fthain@linux-m68k.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>
Cc: netdev@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: macmace: free IRQs and DMA rings in mace_close()
Date: Thu, 31 Dec 2026 15:38:10 +0800
Message-ID: <20261231073810.2236865-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
and dma_free_coherent() for both rings.

Removing a device that was never opened frees unrequested IRQs and NULL
DMA buffers. If mace_open() fails to allocate mp->rx_ring, its error path
frees mp->tx_ring and both IRQs without clearing mp->tx_ring, so
mac_mace_device_remove() later double-frees them. Re-opening after close
also fails request_irq() with -EBUSY.

Move the free_irq() and dma_free_coherent() calls back into mace_close().
In mace_open(), move the DMA ring allocations and mace_dma_off() ahead of
request_irq() with reverse-order error unwinding so an early interrupt
cannot see unallocated rings. In mace_close(), move mace_dma_off() after
free_irq() so mace_dma_intr() cannot re-enable RX DMA before the rings
are freed. Also pair netif_start_queue() in mace_open() with
netif_stop_queue() in mace_close() so the TX queue does not stay stopped
across reopen if closed while a frame was in flight.

This issue was discovered by static analysis and verified by manual code
inspection; it was not dynamically triggered. The fix was compile-tested
with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
(`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
and was not tested on physical Macintosh hardware.

Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
v3:
  - Drop the redundant mace_dma_off() in mace_close() and instead move the
    single mace_dma_off() call after free_irq() (Finn Thain).
  - Drop clearing mp->*_ring and mp->*_ring_phys on teardown since nothing
    checks or reads them while closed (Finn Thain).
v2: https://lore.kernel.org/netdev/20261230071235.1412991-1-0xbeac@gmail.com/
  - Add m68k maintainers (Finn Thain, Geert Uytterhoeven) and linux-m68k
    to recipients.
  - Move ring allocations and existing mace_dma_off() ahead of
    request_irq() in mace_open(), with reverse-order error unwinding.
  - Call netif_start_queue() in mace_open() and netif_stop_queue() in
    mace_close().
v1: https://lore.kernel.org/netdev/20261229045003.2619124-1-0xbeac@gmail.com/

 drivers/net/ethernet/apple/macmace.c | 74 +++++++++++++++-------------
 1 file changed, 40 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
index 8989506..c27ffb7 100644
--- a/drivers/net/ethernet/apple/macmace.c
+++ b/drivers/net/ethernet/apple/macmace.c
@@ -369,36 +369,38 @@ static int mace_open(struct net_device *dev)
 {
 	struct mace_data *mp = netdev_priv(dev);
 	volatile struct mace *mb = mp->mace;
-
-	/* reset the chip */
-	mace_reset(dev);
-
-	if (request_irq(dev->irq, mace_interrupt, 0, dev->name, dev)) {
-		printk(KERN_ERR "%s: can't get irq %d\n", dev->name, dev->irq);
-		return -EAGAIN;
-	}
-	if (request_irq(mp->dma_intr, mace_dma_intr, 0, dev->name, dev)) {
-		printk(KERN_ERR "%s: can't get irq %d\n", dev->name, mp->dma_intr);
-		free_irq(dev->irq, dev);
-		return -EAGAIN;
-	}
+	int err;
 
 	/* Allocate the DMA ring buffers */
-
 	mp->tx_ring = dma_alloc_coherent(mp->device,
 					 N_TX_RING * MACE_BUFF_SIZE,
 					 &mp->tx_ring_phys, GFP_KERNEL);
-	if (mp->tx_ring == NULL)
-		goto out1;
+	if (!mp->tx_ring)
+		return -ENOMEM;
 
 	mp->rx_ring = dma_alloc_coherent(mp->device,
 					 N_RX_RING * MACE_BUFF_SIZE,
 					 &mp->rx_ring_phys, GFP_KERNEL);
-	if (mp->rx_ring == NULL)
-		goto out2;
+	if (!mp->rx_ring) {
+		err = -ENOMEM;
+		goto err_free_tx;
+	}
 
+	/* reset the chip */
+	mace_reset(dev);
 	mace_dma_off(dev);
 
+	if (request_irq(dev->irq, mace_interrupt, 0, dev->name, dev)) {
+		netdev_err(dev, "can't get irq %d\n", dev->irq);
+		err = -EAGAIN;
+		goto err_free_rx;
+	}
+	if (request_irq(mp->dma_intr, mace_dma_intr, 0, dev->name, dev)) {
+		netdev_err(dev, "can't get irq %d\n", mp->dma_intr);
+		err = -EAGAIN;
+		goto err_free_irq;
+	}
+
 	/* Not sure what these do */
 
 	psc_write_word(PSC_ENETWR_CTL, 0x9000);
@@ -413,15 +415,18 @@ static int mace_open(struct net_device *dev)
 	mb->maccc = ENXMT | ENRCV;
 	/* enable all interrupts except receive interrupts */
 	mb->imr = RCVINT;
+	netif_start_queue(dev);
 	return 0;
 
-out2:
-	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
-out1:
+err_free_irq:
 	free_irq(dev->irq, dev);
-	free_irq(mp->dma_intr, dev);
-	return -ENOMEM;
+err_free_rx:
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+err_free_tx:
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	return err;
 }
 
 /*
@@ -433,10 +438,21 @@ static int mace_close(struct net_device *dev)
 	struct mace_data *mp = netdev_priv(dev);
 	volatile struct mace *mb = mp->mace;
 
+	netif_stop_queue(dev);
+
 	mb->maccc = 0;		/* disable rx and tx	 */
 	mb->imr = 0xFF;		/* disable all irqs	 */
+
+	free_irq(dev->irq, dev);
+	free_irq(mp->dma_intr, dev);
+
 	mace_dma_off(dev);	/* disable rx and tx dma */
 
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+
 	return 0;
 }
 
@@ -742,18 +758,8 @@ MODULE_ALIAS("platform:macmace");
 static void mac_mace_device_remove(struct platform_device *pdev)
 {
 	struct net_device *dev = platform_get_drvdata(pdev);
-	struct mace_data *mp = netdev_priv(dev);
 
 	unregister_netdev(dev);
-
-	free_irq(dev->irq, dev);
-	free_irq(IRQ_MAC_MACE_DMA, dev);
-
-	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
-	                  mp->rx_ring, mp->rx_ring_phys);
-	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
-
 	free_netdev(dev);
 }
 
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.53.0

