Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867553;
	b=xPWDwGgJ9c0m8obkYBzJcAZIBQwiN2AWwp1iBInsOVS0MFxX+Cg+UOVx/7emI5fExua2
	 lItoHN7esnDnWRQkgkBCspcNs0h9zd3QBhbjeLta8wxKcAPBHxbOl8IoGUaoQPc3AsGkQ
	 K+qKV3MJ6lnTTyxk5izI2PKDg30iyA/v/l1jYonEBaE5GARwSZrvPSvc8i0pyPigJmMmg
	 QZnPD1qNGOyotcZffpHOGkcm7hCW4vBt4m3EMXtkVk94UNd/nyU+snpNnxcPZ2J+Py0AX
	 BAUvS823tCn7Sl5VXhLzRteZu1hRwEUIF+kbJnxzxE+znLVEEXE8cyrm7O1S3d92rWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=s4QV30bfCnnOQXLm+R3VCZy/iClRPt9YxIJNGpNfDL0=;
	b=KPJHhBingowxCdfYj/0MNPbgj+bLDoHtDgUHFJT983zrCJsJ6HyvvoaQEv/iGllLHNuE
	 KCJsb0V4znmotq8nlZg+ewojCCayK3f2NRyI72a7ISHLYvuNeVFaZMpD54BPA3Kls97ao
	 iIuYbw8VYc3Q0Gh2oA8uO0qf+GcptwgdR3Ex5XoA8bO5p+ukVGh1hjMDk/O12z/slHDud
	 NfEWIrtgdaRz5jQPSP2pfxhhyJkCkMur5cVdZiK398wrxPwH1KOcX6eqT0qOCLvP7ypAX
	 8YCgnUy1KKjOYQMparigSduOm3j6rJsxK54/Wr7jnhWSUGH4HC/Q85y56EmmLuGK6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDgTgSEK;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD9F606A31A
	for <linux-m68k@lists.linux-m68k.org>; Mon, 21 Dec 2026 15:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDgTgSEK
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3322736f8f.0
        for <linux-m68k@lists.linux-m68k.org>; Mon, 21 Dec 2026 07:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797867552; x=1798472352; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4QV30bfCnnOQXLm+R3VCZy/iClRPt9YxIJNGpNfDL0=;
        b=qDgTgSEKP7E5Ar3V6/QHP3tKbOfQizPsZOvtyLD6sdFOd+rBrfaR6wm3ZEbtb7x9bJ
         v/GXO9IIHe0wLZcPCBtKIOI9h7GnSysTq7FI/c86GL6F0K8jmYRncBfdu80flpMhaJYv
         8aGscyXLwUQ3p8wPx3Frga0kMTGf002PcvmFF3W0mqjkMhppEJDn5ftPlCDrx+tkclZp
         I6Ri9K7DHHZFDSYNq4y4+7c3lJmLBw65Y8bVO8mV4DgvyhbrOmS0hNWXTFBVBrJPedv3
         iWDoOe/Op41EgzMQqqh2sEMOO5hj5lniNoXseUABNX0AbumHVUQC4GeakWbpCT1zUD8Z
         bztw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867552; x=1798472352;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4QV30bfCnnOQXLm+R3VCZy/iClRPt9YxIJNGpNfDL0=;
        b=vR8a4CPdHuRASAFmiGaIYkSQXIcR0UG58b96zSArhaABY5G/r109QvkoP4bn67I/Kl
         kzyqq7Gt1uACsTs28DXAcO3AURrL0u3dIev+bZb2FQr6MEN1cWyehwlJI9U/lG3Q0JJ3
         +hRa4r1fx8vBBWDZsA3a7jieAfzvKtjfn/H+frNpIeidCp+IqtuNgqiUlQP21yfx2KkC
         5AfUbJ/eBdfwHfDksc8+HZK/e+CGhpEu7QhavEggvqdp5LqiloxpdF+LMnIINW20bpWA
         K/h1iWdxu5XK6baMOBLFiw/HVfIJltPkKUG9FGq0ReoV5qbhCw6PkwahxM3UDDvA2mn3
         /fHQ==
X-Gm-Message-State: AB4q+uEAJisBUJDHc/N5yI7XBta1N6S08rr+4ihQh00fks6KUFCEDISV
	g9tn3a2U3vF9ev2/K7B9R8w1x01BPkDdETJl2JqtnU+MBxKQvztLg9MZ
X-Gm-Gg: AZFdTZfLXwVOBZ+yS7Jgc3yar19feJlYcWtuy1k6EB205l9n3p8xHN95/eE7pSDwoYe
	0SbR/ktg38bpZS61ETalpC0Z5A0SQd90SvYAKQLqbbnRfB3JbVIR8jeYWjNxRxojd8yFRBXXxXS
	oUYXN5G2uxsNXuKV0OaiawEP6RZhEWPAsjPrMOWdrv+1B8EgIXXJq6clRVGFHS2NVCn3Oca7VqD
	FQQCKriO1VcqCOMCfqWWcOeknvg/KZrb0TjeDl1yKCkT0FnxaUNwZ61ZNf2QbqFaUuiMdmP5u4e
	71Pk2FuLLVWzw7Z4dxXiwGP64TLab+EtyBOWEcDLqg9XXjrzypQ5hH61KCYFkGDXhmt4XGsZ1it
	K8EFGVVfq7ebo9H6OGJtdlQmKeVRup6ahk71y7+rHqlnMKQE//E13jHqTINygHhYxUVBzoCw516
	ja/OtLh+aE8naDh3Gk52XxAcGPHGHmLhMjfwsW54ui9wDRDrS6fi5TVyrFliZy2P8ngo/UBrzDT
	W+XxxFUo91ylNKt/gG98Y4XixIeSvBm2OTJcaTCX+snm5hvYJ87NREfuDgps/FSDFoU0Hl0lrP7
	KlXIjCyyi8G02sV/QRitpJHX7CwSLMmDua1yvBnt4AOroFofIzUEUlJZkR5xd8OqbbH5HsFUqdn
	AQKr6GzcISA==
X-Received: by 2002:a05:6000:611:b0:4ef:8e1d:4cec with SMTP id ffacd0b85a97d-4ef8e1d509fmr9048186f8f.54.1797867551720;
        Mon, 21 Dec 2026 07:39:11 -0800 (PST)
Received: from debian13.8 ([78.241.145.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm11156629f8f.1.2026.12.21.07.39.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:39:11 -0800 (PST)
From: Olivier De Smet <olivier.2.smet@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-m68k@lists.linux-m68k.org,
	Olivier De Smet <olivier.2.smet@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
Date: Mon, 21 Dec 2026 16:35:46 +0100
Message-ID: <20261221153550.50992-1-olivier.2.smet@gmail.com>
X-Mailer: git-send-email 2.47.3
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

lance_interrupt() wakes the transmit queue when tx_full is set and
TX_BUFFS_AVAIL >= 0. TX_BUFFS_AVAIL is never negative, so the queue is
woken on any interrupt, including a receive interrupt that arrives
while the TX ring is still full. The next lance_start_xmit() then
finds no free descriptor, drops the frame and returns with the queue
stopped but tx_full cleared. Nothing wakes the queue again until the
TX watchdog fires five seconds later ("NETDEV WATCHDOG: ...: transmit
queue 0 timed out").

Only wake the queue when a descriptor is really free, and set tx_full
when lance_start_xmit() returns early on a full ring, so that the next
TX interrupt wakes the queue.

Seen on the MVME147 (GoMvme147 emulator), where a remote shell stalled
for several seconds, for example while running dmesg over telnet. The
code is shared by the other 7990 users (hplance). Not tested on real
hardware.

Emulator at https://github.com/OulanB/GoMvme147

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Olivier De Smet <olivier.2.smet@gmail.com>
---
 drivers/net/ethernet/amd/7990.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/7990.c b/drivers/net/ethernet/amd/7990.c
index 27792a52b6cf..a4a87f0b0835 100644
--- a/drivers/net/ethernet/amd/7990.c
+++ b/drivers/net/ethernet/amd/7990.c
@@ -482,7 +482,7 @@ lance_interrupt(int irq, void *dev_id)
 		WRITERDP(lp, LE_C0_STRT);
 	}
 
-	if (lp->tx_full && netif_queue_stopped(dev) && (TX_BUFFS_AVAIL >= 0)) {
+	if (lp->tx_full && netif_queue_stopped(dev) && TX_BUFFS_AVAIL > 0) {
 		lp->tx_full = 0;
 		netif_wake_queue(dev);
 	}
@@ -547,6 +547,7 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	netif_stop_queue(dev);
 
 	if (!TX_BUFFS_AVAIL) {
+		lp->tx_full = 1;
 		dev_consume_skb_any(skb);
 		return NETDEV_TX_OK;
 	}
-- 
2.47.3

