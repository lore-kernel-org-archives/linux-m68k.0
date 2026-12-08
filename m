Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762146;
	b=JP8kgTeiYT3VKnhxky/cGYMJ8PPItIqy68N3tFakCC77W3p/5neuSvXWih4ft1D8+QLW
	 mDx6H4hlK2u5dLKnYGn130QlwZtcEAfCNZxsOCC89s8ndTCd9xAVwZ3Wpp0oD6o5mf6a7
	 skmhWSdY+IlhDRQbYxroXUPZ1GsM5o7oyDkDlMDCEdvirFOeVpZQKldrRTFuyKe34iqb6
	 zZxuvYRyGh1eqt1ne+BZeKgf+kwaJRt7ifDNqQuiOWHDUaBhZqsE6sLRwk5+ilnCBk8S0
	 6bvPhDGKyx4Bh+DVYgbTmjeU0EINh4NBwh4wFpIA5JlM6PXyf4GrOnp3sFRstOvVisw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762146;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=OF1z8KwA7HZCjoY4ByWd8Ww6TrBgMdwha8c+eFP6idk=;
	b=dyJySNIiLkK1ytOL0vbTRlBMSyiwnfN5MnDy0DuT7IZ58zjDvBnj89Xo9RDWEqwKo/KH
	 a1PTQZablvW8GCruYTptdNFAqN69O0PjEGF1ZruENQONr3lw+5/KfDvhQlJlTBdN2Q/hy
	 hSmUNMA8oP6GpG+HvjwL2fl1A/xTctIHLGLKWBM1r2qMdlvAO/Kr/nqIcaSNXfN7OrWup
	 iCo2wQ+1e3T5DN+y/J2D3bLz7la2MW5483jR++1vnYc1wtrSVMnM0F6Z9XjtIJHA8W9nN
	 shRDJtaAliPrVAoy7qgdEo3WqOHxkBLyOaXt7H1zNUAp1AMz8lBearcMT/waCZfEJyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=U+0JyvdP;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE3F606A335
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE3F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=U+0JyvdP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762113;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OF1z8KwA7HZCjoY4ByWd8Ww6TrBgMdwha8c+eFP6idk=;
	b=U+0JyvdPSJU5gcOvyPs89uKgts+0+IbDg4nAthiYFZGtO8KJQfJtH5vi9lNshI8CQ0cKpv
	x/K/RkXpaUeXYG/D9SFyhUDx/024nCdYOr4cDFV9pO7wJoff1wf2cvSWyA+9Ag6JvPHMbe
	JU2x4bdxbUOGHagxaKry0ERxY8rfmIU=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 7aef413e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:13 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:06 +0100
Subject: [PATCH v2 02/11] m68k: add DMA global pool setup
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-2-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Add DMA global pool setup.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/Makefile |  2 ++
 arch/m68k/coldfire/dma.c    | 30 ++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/arch/m68k/coldfire/Makefile b/arch/m68k/coldfire/Makefile
index c56bc0dc7f2e..00f646f1c42f 100644
--- a/arch/m68k/coldfire/Makefile
+++ b/arch/m68k/coldfire/Makefile
@@ -35,6 +35,8 @@ obj-$(CONFIG_COLDFIRE_PIT_TIMER) += pit.o
 obj-$(CONFIG_COLDFIRE_TIMERS)	 += timers.o
 obj-$(CONFIG_COLDFIRE_SLTIMERS)	 += sltimers.o
 
+obj-$(CONFIG_DMA_GLOBAL_POOL)    += dma.o
+
 obj-$(CONFIG_NETtel)	+= nettel.o
 obj-$(CONFIG_CLEOPATRA)	+= nettel.o
 obj-$(CONFIG_FIREBEE)	+= firebee.o
diff --git a/arch/m68k/coldfire/dma.c b/arch/m68k/coldfire/dma.c
new file mode 100644
index 000000000000..7c23884d048a
--- /dev/null
+++ b/arch/m68k/coldfire/dma.c
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * dma.c  -- common ColdFire SoC dma support
+ *
+ * (C) Copyright 2026, Angelo Dureghello <angelo@kernel-space.org>
+ *
+ * This file is subject to the terms and conditions of the GNU General Public
+ * License.  See the file COPYING in the main directory of this archive
+ * for more details.
+ */
+
+#include <linux/dma-map-ops.h>
+#include <linux/init.h>
+#include <linux/sizes.h>
+
+#define DMA_POOL_SIZE		CONFIG_DMA_GLOBAL_POOL_SIZE
+#define DMA_POOL_PHYS_ADDR	(CONFIG_RAMBASE + \
+				 CONFIG_RAMSIZE - DMA_POOL_SIZE)
+
+static int __init coldfire_dma_init(void)
+{
+	if (WARN_ON(!IS_ALIGNED(DMA_POOL_PHYS_ADDR, SZ_16M) ||
+		    !IS_ALIGNED(DMA_POOL_SIZE, SZ_16M)))
+		return -EINVAL;
+
+	return dma_init_global_coherent(DMA_POOL_PHYS_ADDR, DMA_POOL_SIZE);
+}
+
+core_initcall(coldfire_dma_init);
+

-- 
2.56.1

