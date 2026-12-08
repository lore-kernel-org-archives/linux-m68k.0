Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762144;
	b=GsCXeFrIl5aHLHYlDqHWPmB99KGCHm1TV1XQu9v+9GlwEvAMVHhphfYxZFBSS7KUp2jR
	 pln2dzSMbEzpO2Y1AKdE62YRZ8cVoC/p2uhkpeq74P53l4g72nxprGL71gy9wVBTUgIYr
	 Q2EsJVV5Q0BuDvVhVsTOi48q/wjkKOSBUSe+c21UsNjesGpekHSbT+sErEc7/E40zxXzX
	 yF1t5ImtfnLywXAlUgk3KZBYf1kBEq/JRLmmysuubeCpVDcY4lOoe2zWOAv1NzNjFWyLV
	 0ZZ586Sh1WqB2BkLJFuAGm43GvucZBVeNyQId4NyJkV6/pTSeMLZbhu3v/sTJWmrlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762144;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=WU01uizcJJozLbYXYneDnER6YkydkgC7TH18sd7ATGE=;
	b=yr52Dd9B/V1Ho0joFu1DVbufiYM15rcbx/cTkTOyBv/4E56YpkglhZFnObAdhdSvJL4V
	 LV7mC5/NzmT6CrZom/9vGm+/TFifW49MyxKnJiuI8FkaumQppoYKeB4r3Unecg6pkcW2V
	 Z3soTPj6dYBnfBSDWm7CFp12nfHwuMgGBGdY2tf77t5/mklswKIJt3ihzOZGR71DK/79K
	 3V+pYyrYSeQQNLYcJKtXwb/XI/3gOV5XLTRxInp3t2R/OHMPJtCMsGgSc73mdzL3bbDi7
	 D3Ci9Lh+idev7FXC3Cw0jQ+7LMV6kCl/lqL+0urWVtM5rVd9SJHdKXWIYMLbH5qfLnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=acH15AQm;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C102F606A69A
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C102F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=acH15AQm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762113;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WU01uizcJJozLbYXYneDnER6YkydkgC7TH18sd7ATGE=;
	b=acH15AQmDg+BgTr5DC4FZ3Cd0dFZR1YqEs3pzmbalOSGa4fkN+Manca5EMXvU+0koQzu59
	T9M/NbuqheUqF+Gy1obl/BCktJdPXCDfaBegcAv0TrfY8iCfmQHbctb1G7e+vN0SwpXZ56
	7aZpibtKMkctgYYoN2Ead6RAh8sE2rg=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id b7b55858 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:13 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:05 +0100
Subject: [PATCH v2 01/11] m68k: add DMA global pool config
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-1-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Add DMA global pool config options.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/Kconfig.cpu | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/m68k/Kconfig.cpu b/arch/m68k/Kconfig.cpu
index 5a58cc13229e..ac09375cadc2 100644
--- a/arch/m68k/Kconfig.cpu
+++ b/arch/m68k/Kconfig.cpu
@@ -33,6 +33,7 @@ config COLDFIRE
 	select GPIOLIB_LEGACY if SPI_COLDFIRE_QSPI
 	select HAVE_LEGACY_CLK
 	select HAVE_PAGE_SIZE_8KB if !MMU
+	select DMA_GLOBAL_POOL if MMU
 
 config SUN3
 	bool "Sun3 machine support"
@@ -304,6 +305,7 @@ config M5441x
 	select COLDFIRE_PIT_TIMER
 	select MMU_COLDFIRE if MMU
 	select HAVE_CACHE_CB
+	select DMA_COHERENT if MMU
 	help
 	  Freescale Coldfire 54410/54415/54416/54417/54418 processor support.
 
@@ -330,6 +332,18 @@ config COLDFIRE_SLTIMERS
 	bool
 	select LEGACY_TIMER_TICK
 
+config DMA_COHERENT
+        bool
+
+config DMA_GLOBAL_POOL_SIZE
+	hex "Global coherent DMA pool size"
+	depends on DMA_GLOBAL_POOL && COLDFIRE
+	default 0x1000000
+	help
+	  Size of the non-cacheable coherent DMA pool carved out from the
+	  top of SDRAM (must be a multiple of 16 MB to match ColdFire ACR
+	  granularity).
+
 endif # COLDFIRE
 
 comment "Processor Specific Options"

-- 
2.56.1

