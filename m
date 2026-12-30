Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614764;
	b=KsZBilnJWRkdCdaQRfRtndqKMyxflu7o7lZUaF6xGoxzqhC76KMlEHu0WWkckAR9GNGO
	 RpHHbqQ52PhJ8TwVXSacP0vBeUJoBNKD44zSLGct3/N+tdKiUrpIc77kZW18K4XNWHNil
	 IKBbmU9sn7BkU4plOp/i8gG/akczsIVPrFoe2eRNAMNcY1pY8HqnMgppyUHl1VrDCqwLz
	 N7LJ+NgzgQ4AdFPjL8/VdkTj6GtRjRQSDyn5ga9xfQr57XDI3J9+IGOJc3i2lgbSNgbRt
	 m/6oICjpPple3fzaijnGU7C+tBawWFpfR0SBfkCwjftZovFXrcWDi9wHIsbsmsub9xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e3UtXBhIUobZpRrMU1PS5pVk2REXG/fAWah9VLPHavw=;
	b=GZdiKco/ux92Xgvs6yOcOk4lROipiW7JBCjxoSZGj7Nci+QALAPZCAYooBpfY5ooqJ10
	 Z0PkWfSsJvkB7WBj1rsst2I2s9wg8SlkjFuqw8qNHxMGPqMCJoEAPcn7XBIGaUuyQP2/0
	 0mkEa08+cQN4YMyOmEj2V9KsA3/ZZnxSG5ARCd5+CLbMDniCZRHzTPYP8gDeiJxor9Y87
	 UbWqCkCrR6VN+lmhDHzNllT8zTkXN03apedGAwhSepmvzsKIvgCC3Nehe3Hs1kIVelqQo
	 m/W/yB06FDxxELz+ldfIonybmuQGt90WIhNG7WGpCjdVus5nFdTpe4IQ6fQVb4UDYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZf9t9SM;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57389606A31F
	for <linux-m68k@lists.linux-m68k.org>; Wed, 30 Dec 2026 07:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57389606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZf9t9SM
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1726622a91.2
        for <linux-m68k@lists.linux-m68k.org>; Tue, 29 Dec 2026 23:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798614763; x=1799219563; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3UtXBhIUobZpRrMU1PS5pVk2REXG/fAWah9VLPHavw=;
        b=BZf9t9SMvfuX+2Lk0lSYUZX7DacXVBLOr9NfX2yTfFwtmFGa4TQLvo9TxNgT68iPb+
         H3hUrPByEkZ2M2+Ud1y4Wa2Qi0WhNoRgxiXCa5DzFVhIY7UIXe101UtpiBrI0CL6S2X2
         eSIueG4gZroahBKsSIqRME0hB4Wy+sKvjc7lE1cny1KkT3OEXhNlWC0gkuvTxdtgwmDn
         9I2DJQZQz9e0O5RWkQslHF/d0AZ92hg5nima+77g+dwNJtWuU9YgSoXkf9gBItabbx65
         8x7OhWFR7ZIyZs4sMD5BnFA94oE984EXWD4z5X2+1ZM1sFlEiIKHStri9BqfuHD81jTS
         NIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798614763; x=1799219563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3UtXBhIUobZpRrMU1PS5pVk2REXG/fAWah9VLPHavw=;
        b=fIn+uH+XVxlSom8nSNFX0XQVcwJrRFAaA2pH3pmGt9EJ9DYuWwFBQTlJXJUR4PovL/
         JO8iftEHmf1MUaE5AOP8juH7Rs0FoKkK7QC45HUuufPSPEQNb56LILxVezoCPFreKDbK
         9PYe21Ql4AsH0OcsTSh8wF2kvIumQ0M+pIEOizb4KJIwl6xPtaieyFqqZ5zglHmYSRih
         kQ09vmi5CQvO071TvQU8aYeSBAd9JLETk7YI9TuOiEZX3AZ4j57HSPyz7p2+cxJsTnfI
         bH9FH1FhyHUnajOVVg+StvdlRN4WFiuFHle3xHM9s1mjXyjgcX5e4e/uVMUxrddeSRcK
         NlBA==
X-Forwarded-Encrypted: i=1; AL+hErEeJYEfpIhcqGf/8iXVRk02hYE+QjLfVtdbBuJXFJwnIpwodU4XYWM/P1nK+xJzKFJQ4JjBAddr0+Vg@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEfV97I8/kCgt/+nUeZbrLH5DvJXLPxPOesHjwREjDgZ1FwIr1a
	BRqkzUhRw6kz01kV6hZppQ7KJDco/0vucKJgRv6lkgBAt9dIlRb2uc4r
X-Gm-Gg: AZFdTZdXcZNDJYOciv06k7MfQGImJISP4cpRoG5aE8D9oz6WN89ZxfFLFx9PbAn3qA4
	M7RI13qHgA2A6A2EGzsQbeIItT1L0+pYo5xLsMjnR8LcsyRNhY2lDrmf/oWB1YOFk4HVRhNHVv+
	akUGyrKWdOHTKj25ol0AIequzP4WvuGgyUpPqIwTQO5lVYHOAWNsm7WD/ePPWskWZUFyclWhGxc
	jqsRlIGhZJG9mZ+kpGLkBMq140o/d7pw/ZeeQfnB86xn84UEqCN48Xe6ASpcEOBT7Eh1DyqV1yo
	5Rr0JEfIVqzKFGZTTOQu4uCjZbfPe0qxRpEp/5iNAT+RB190uRh+w1tNoBM6e/HzWo24JSiUZBp
	IvnM5naVMN5WkaJF0hql8XwCFzou8UZqzrZtTxEMfbvqUdyuc9HPrHV9C1Xu8CjBZ54d9BbA7VL
	PTc6l9PkV39l862k/zisCn5wxegBeL/G8Tf7GSFPHVT1RWSKKEPmrZUXKJhqYPP3Vqaj0PxzikD
	ZshECPgTM0Xo3QHTi9io2j26fbYhQ1wQMuhPIYzY51tTm2MjvxK40pyMhO3a1g0NI6PDfiZjsXN
	AX3IRuSOvCIllmQpRfQoHTHAVsQ0T4KN+QY=
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4255 with SMTP id 98e67ed59e1d1-3bcbe52441amr2667511a91.62.1798614762559;
        Tue, 29 Dec 2026 23:12:42 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm29012300a91.0.2026.12.29.23.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:12:42 -0800 (PST)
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
Subject: [PATCH net v2] net: macmace: free IRQs and DMA rings in mace_close()
Date: Wed, 30 Dec 2026 15:12:35 +0800
Message-ID: <20261230071235.1412991-1-0xbeac@gmail.com>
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

Move the free_irq() and dma_free_coherent() calls back into mace_close()
and clear the ring pointers and DMA addresses after freeing. Allocate
the DMA rings and disable PSC DMA before requesting IRQs in mace_open(),
and call mace_dma_off() again after free_irq() in mace_close(), so an
in-flight or early mace_dma_intr() cannot access unallocated or freed
rings or re-enable RX DMA into buffers about to be freed. Also pair
netif_start_queue() in mace_open() with netif_stop_queue() in
mace_close() so the TX queue does not remain stopped across reopen if
closed while a frame was in flight.

This issue was discovered by static analysis and verified by manual code
inspection; it was not dynamically triggered. The fix was compile-tested
with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
(`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
and was not tested on physical Macintosh hardware.

Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
v2:
  - Add m68k maintainers (Finn Thain, Geert Uytterhoeven) and linux-m68k
    to recipients.
  - Disable PSC DMA before request_irq() in mace_open() and again after
    free_irq() in mace_close() so mace_dma_intr() cannot leave DMA active
    on freed rings (Sashiko).
  - Allocate tx_ring and rx_ring before request_irq() in mace_open() and
    clear *_ring_phys on teardown so an early DMA IRQ cannot see stale or
    NULL rings, and unwind in reverse order on failure.
  - Call netif_start_queue() in mace_open() and netif_stop_queue() in
    mace_close() so the TX queue is not left stopped across reopen
    (Sashiko).
v1: https://lore.kernel.org/netdev/20261229045003.2619124-1-0xbeac@gmail.com/

 drivers/net/ethernet/apple/macmace.c | 82 ++++++++++++++++------------
 1 file changed, 48 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
index 8989506..b8d46da 100644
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
@@ -413,15 +415,22 @@ static int mace_open(struct net_device *dev)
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
+	mp->rx_ring = NULL;
+	mp->rx_ring_phys = 0;
+err_free_tx:
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->tx_ring = NULL;
+	mp->tx_ring_phys = 0;
+	return err;
 }
 
 /*
@@ -433,10 +442,25 @@ static int mace_close(struct net_device *dev)
 	struct mace_data *mp = netdev_priv(dev);
 	volatile struct mace *mb = mp->mace;
 
+	netif_stop_queue(dev);
+
 	mb->maccc = 0;		/* disable rx and tx	 */
 	mb->imr = 0xFF;		/* disable all irqs	 */
 	mace_dma_off(dev);	/* disable rx and tx dma */
 
+	free_irq(dev->irq, dev);
+	free_irq(mp->dma_intr, dev);
+	mace_dma_off(dev);
+
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->rx_ring = NULL;
+	mp->tx_ring = NULL;
+	mp->rx_ring_phys = 0;
+	mp->tx_ring_phys = 0;
+
 	return 0;
 }
 
@@ -742,18 +766,8 @@ MODULE_ALIAS("platform:macmace");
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
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

