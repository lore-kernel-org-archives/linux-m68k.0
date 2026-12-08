Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762149;
	b=kzZoOF3GuUOnaqVLjIOzkFIVVCLpOibtDINPJsmyEu4yiEGFirz4GIqRvsfa6uIsh+i9
	 zl/1jtHrRi8pad+qjRX8dtw6ieCsoXk9HP3g2vqxvtVmcmNCD2MDSzFsmD8Tl+joOOmIQ
	 KqTlGjI6A7Wq9222AxWlwTEYZEIPPmAF/0vYgacbVzZq/qjXh4HDfX+JjC9ahtMU/oDJA
	 jfvqUQW7deAG9eS6kv1/GOj9GCBw8YqrtkFM7VTV7WchI8Z8drT/ZoOOZ/VK8fOgKTeWy
	 7FNCvcOk7jbjOrPp6zYmJV3vWRamxLu4bO1An8LG+6y++XKAkMp53I+u1KMofKZ/Qgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762149;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=O5A3a2VWkduyaoXh+D/Y+TXaAZt8jkZyfNxftSER7xQ=;
	b=4gl4u3K6faQIDYYG3BhOBp6jGmmA5OI9GmXyJTgkwuV88Dx+n0n1vw5aMaMD/XC0MCE3
	 KSfizXV4icS7zC7FqJkHlvj8wrD5u0RBWzlivGUTz81MZQY3jC5bFHGMWTtCck7GrQuw1
	 Hby8OZObWci7wklsvvjY8qp3vyJdhvW+23sDQ+JjSVPn5j/IjMMnXKY5XuW1p1TpyQBNe
	 XmXZZ80P8YXEN85gWuIHjpM3PXD+8/S9nohmyn4tefwxnkdQ6/iiQif21QMcutbjxbuee
	 +VD6Gc6FxbRut3Vx8IRctNsHhaXaVx3mfUssd46QCZhLZjk+DIcVXmADx43ruVL4/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=eBEu5J5F;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB379606A335
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB379606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=eBEu5J5F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O5A3a2VWkduyaoXh+D/Y+TXaAZt8jkZyfNxftSER7xQ=;
	b=eBEu5J5F+ugvk26fMsFaL5SWJJYuFL1U6X/zIdAObXZSXaIbmVS1mf4gIEpg08y5uoCiH9
	5WDR7sD2ZyfYxV53DKOzo6O0PBhz9JhrcDX8wGU4da7unF4tT3yDEEsVNaAUiUiM8HKFSo
	03RgT2wzI9/pa6igRTz2TkTAcS/a/FI=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id d118bfdf (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:15 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:09 +0100
Subject: [PATCH v2 05/11] m68K: mcf54415: rename mcf edma clock name
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-5-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Rename edma clock name to be consistent with other clock names.

This fix is done together with re-aligning clok<->device name that
follows in the next patch.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/m5441x.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/m68k/coldfire/m5441x.c b/arch/m68k/coldfire/m5441x.c
index 214c634cf057..1d4296cbb162 100644
--- a/arch/m68k/coldfire/m5441x.c
+++ b/arch/m68k/coldfire/m5441x.c
@@ -25,7 +25,7 @@ DEFINE_CLK(0, "flexcan.0", 8, MCF_CLK);
 DEFINE_CLK(0, "flexcan.1", 9, MCF_CLK);
 DEFINE_CLK(0, "imx1-i2c.1", 14, MCF_CLK);
 DEFINE_CLK(0, "mcfdspi.1", 15, MCF_CLK);
-DEFINE_CLK(0, "edma", 17, MCF_CLK);
+DEFINE_CLK(0, "mcfedma.0", 17, MCF_CLK);
 DEFINE_CLK(0, "intc.0", 18, MCF_CLK);
 DEFINE_CLK(0, "intc.1", 19, MCF_CLK);
 DEFINE_CLK(0, "intc.2", 20, MCF_CLK);
@@ -88,7 +88,7 @@ static struct clk_lookup m5411x_clk_lookup[] = {
 	CLKDEV_INIT("mcfcan.1", NULL, &__clk_0_9),
 	CLKDEV_INIT("imx1-i2c.1", NULL, &__clk_0_14),
 	CLKDEV_INIT("mcfdspi.1", NULL, &__clk_0_15),
-	CLKDEV_INIT("edma", NULL, &__clk_0_17),
+	CLKDEV_INIT("mcfedma.0", NULL, &__clk_0_17),
 	CLKDEV_INIT("intc.0", NULL, &__clk_0_18),
 	CLKDEV_INIT("intc.1", NULL, &__clk_0_19),
 	CLKDEV_INIT("intc.2", NULL, &__clk_0_20),

-- 
2.56.1

