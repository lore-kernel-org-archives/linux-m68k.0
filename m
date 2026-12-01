Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164842;
	b=yM+H8eZA3YFKXpzDmGHl1N+VzjQSQGydRsg+vxQC8N/BKLsPH24O2d9D0UcsfgKTKqbZ
	 53LMpTvlDys6g6vZX6vtXlgPxVQeXFzAx2gDDX9Qh0xD6M+DoGUoBrn8OG5ZlpuLaVPxl
	 lZ2aTaCGYEJKf8KKT2JFos5GNOohX1EaZlpXiiG9e+FHA34zc9XlV+sqjDKnWwdROZcjV
	 Kw8fSaCJZOEX3QRKoGQU+v/ekVxpyGPJJhPRXt1066v/ISTgFyfryc0CqFm5y3OUCybHv
	 Fhp4DS18cZlwltmEDSba0UlS8COE+w/cd3eeTcsX7P0zh44HIPIMtvsNvP1xE82Ng6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164842;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=5ySMYCmdYRZBC8A001ZkoIAqdfIh1RZZEX0yH1EEdwg=;
	b=4nBxlHcgJvwaGw2a9BeQB785/n3A0C/9WmL//sbeY9BPM2rgO023K26TfNZW22SHp9Vy
	 6h+rn5kNewtZxoEApWG9Hn3kqXu6/SWumTSE98z9ou9FwInNdDPQmRrH34oJ5HHf4fntu
	 Xb9592KJzfpDY9VEE7wrE9QfmltTMy2HnL+XTmASLkouTCEJmzcE09rqciJptnDLduG8l
	 UQ3ewJKwS75eqj7bosluOx6eHNWHL/HmN9Rn2SO4DM9O7+GSxV/21/+bUdkIjogAQoS7V
	 ejW0swA0hVTbsIDHIfYKI2p0JDtU1+YcS0mzcDKLMo4gFLVX1X0xvywVALJojLh7Dzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=lC9jNqc6;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AE5606A331
	for <linux-m68k@lists.linux-m68k.org>; Tue,  1 Dec 2026 22:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AE5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=lC9jNqc6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164816;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5ySMYCmdYRZBC8A001ZkoIAqdfIh1RZZEX0yH1EEdwg=;
	b=lC9jNqc6p953tnShPpPls4/i+vGpvSjPoidw16cXP7fUNmKWbdsVQVWjrfSTLi2PnMSdyf
	n6C5uoDLlQCD/3LH5ja67WC3R8QVxvwIsO6AuS+AnCahuYzRpqEaqyR/gqtBIySl+v6J2C
	QEe4stNV8ANe2ienoXmhoZ4Ak473T6I=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 34249fe7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:16 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:15 +0100
Subject: [PATCH 04/10] m68k: mcf54415: add DMA global pool initialization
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-4-99748ff19937@kernel-space.org>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Angelo Dureghello <angelo@kernel-space.org>
X-Mailer: b4 0.15.2

Add DMA global pool initialization at boot stage for mcf54415, when
configured as MMU enabled.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/head.S   | 5 +++++
 arch/m68k/coldfire/m5441x.c | 7 +++++++
 arch/m68k/mm/kmap.c         | 5 +++++
 3 files changed, 17 insertions(+)

diff --git a/arch/m68k/coldfire/head.S b/arch/m68k/coldfire/head.S
index c6d7fd28c602..415b50ea7b64 100644
--- a/arch/m68k/coldfire/head.S
+++ b/arch/m68k/coldfire/head.S
@@ -197,12 +197,17 @@ _start:
 	movec	%d0,%ACR0
 	movel	#ACR1_MODE,%d0			/* anything else to cache? */
 	movec	%d0,%ACR1
+#ifdef ACR4_MODE
+	movel	#ACR4_MODE,%d0
+	movec	%d0,#0x00c			/* ACR4 */
+#endif
 #ifdef ACR2_MODE
 	movel	#ACR2_MODE,%d0
 	movec	%d0,%ACR2
 	movel	#ACR3_MODE,%d0
 	movec	%d0,%ACR3
 #endif
+
 	movel	#CACHE_MODE,%d0			/* enable cache */
 	movec	%d0,%CACR
 	nop
diff --git a/arch/m68k/coldfire/m5441x.c b/arch/m68k/coldfire/m5441x.c
index dd39ecbf8422..214c634cf057 100644
--- a/arch/m68k/coldfire/m5441x.c
+++ b/arch/m68k/coldfire/m5441x.c
@@ -7,6 +7,7 @@
 
 #include <linux/clkdev.h>
 #include <linux/kernel.h>
+#include <linux/memblock.h>
 #include <linux/param.h>
 #include <linux/init.h>
 #include <linux/io.h>
@@ -269,6 +270,12 @@ arch_initcall(m5441x_rcm_init);
 
 void __init config_BSP(char *commandp, int size)
 {
+#if defined(CONFIG_DMA_GLOBAL_POOL)
+	memblock_reserve(CONFIG_RAMBASE + CONFIG_RAMSIZE -
+			 CONFIG_DMA_GLOBAL_POOL_SIZE,
+			 CONFIG_DMA_GLOBAL_POOL_SIZE);
+#endif
+
 	m5441x_clk_init();
 	mach_sched_init = hw_timer_init;
 	m5441x_uarts_init();
diff --git a/arch/m68k/mm/kmap.c b/arch/m68k/mm/kmap.c
index 6167999402b1..b11c25e3d31b 100644
--- a/arch/m68k/mm/kmap.c
+++ b/arch/m68k/mm/kmap.c
@@ -188,6 +188,11 @@ void __iomem *__ioremap(unsigned long physaddr, unsigned long size, int cachefla
 #ifdef CONFIG_COLDFIRE
 	if (__cf_internalio(physaddr))
 		return (void __iomem *) physaddr;
+#ifdef CONFIG_DMA_GLOBAL_POOL
+	if (physaddr >= (CONFIG_RAMBASE + CONFIG_RAMSIZE - CONFIG_DMA_GLOBAL_POOL_SIZE) &&
+	    physaddr < (CONFIG_RAMBASE + CONFIG_RAMSIZE))
+		return (void __iomem *) physaddr;
+#endif
 #endif
 
 #ifdef DEBUG

-- 
2.56.1

