Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164841;
	b=Ozp5ER4fP5LdCMn3J4HxZwNJTpHdJfHMns+GNPapxCy2jhsg9hdnTnE1c0yW1twU7VDF
	 X2QXXFrBhPKEQUIRo8FLRpiVtgyAJBKHQy+YbVlomr4nDkak2pDpASvbU0JCXJm0c9bDf
	 AzSlqEcsAZaBuIK+fbmzuSZHhXl9se8nfgK7IdGyeJONafMAslCZPClKFTi1I5zCfIKes
	 semzi188J5d6M4QWLU5kMALp3NBdIfELDSyCW6edtgROkuggqdD5+9e2vPRZqcDKneOAD
	 +LFiU7YdWJRwyvUe/BrssrzBgKoXtFQeVRSqfk+tEuUuDlyuvX1R/NHfEs4l5CJgRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164841;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Y5TenGKCnTw9m/5iZ8mQQYSZlsFyapjKir/rkcQAOCI=;
	b=zyGIk8/pciGVrAhNuOy2RDq7FIOa1uMKIhNLvhzzyQRCK8evRqcFr2LLkMbT6+EwdCkP
	 DSrnzWXf6hZrqILHgjDz3Lp41PWmlIkecOBh4ZZ3ndZC/rJrTBQmYbYMfBVeHAjmdNLEQ
	 0SMv7/GBFgFGHgWc8AvoPNaBUZhaHamd3SgaEws3+StmClvzaYfmz1PJjjYV2I0GdgP1V
	 Gn0RxhYtneRwwgIOI95c/SRJJfJqWXmXpbfXMfgpim8QUCLFqAl2LigrKsvQAIP/HmRo+
	 VvO7hQFYFjjoemxNsEvvDRgGv3wL8gTp4CqPFIMCM+vut3f3dflwp9ZQuElK1lMqFMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b="SC/Wu0+f";
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DC1606A331
	for <linux-m68k@lists.linux-m68k.org>; Tue,  1 Dec 2026 22:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DC1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=SC/Wu0+f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164816;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y5TenGKCnTw9m/5iZ8mQQYSZlsFyapjKir/rkcQAOCI=;
	b=SC/Wu0+fpnlAHzGDZJJ8jqxpgr6HUZ4bK2j85zDmbG3Xpkzc1REiYQaIKLgjmLtgqNVNCJ
	QY/fQNFfH036YAihnDHMmJUOpurQmozzZBpb6AqaS+wmAIanpeZVh8SjuGicFxk9AiXUqs
	29JieySFZ2vMGhgu0Z2H7DZl0GvjH94=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 600f1f09 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:16 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:14 +0100
Subject: [PATCH 03/10] m68k: mcf54415: add defines for DMA global pool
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-3-99748ff19937@kernel-space.org>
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

Add ACR4 register configuration to enable a non cacheable area in SDRAM,
to enable DMA global pool on that area.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/include/asm/m54xxacr.h | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/arch/m68k/include/asm/m54xxacr.h b/arch/m68k/include/asm/m54xxacr.h
index 466df7b03c6b..e5e6981d9e2b 100644
--- a/arch/m68k/include/asm/m54xxacr.h
+++ b/arch/m68k/include/asm/m54xxacr.h
@@ -90,6 +90,13 @@
 #define CACHE_INIT (CACR_DCINVA+CACR_BCINVA+CACR_ICINVA)
 
 #if defined(CONFIG_MMU)
+
+#if defined(CONFIG_CACHE_COPYBACK)
+#define ACR_CACHE_MODE	ACR_CM_CP
+#else
+#define ACR_CACHE_MODE	ACR_CM_WT
+#endif
+
 /*
  *	If running with the MMU enabled then we need to map the internal
  *	register region as non-cacheable. And then we map all our RAM as
@@ -97,13 +104,19 @@
  */
 #define ACR0_MODE	(ACR_BA(IOMEMBASE)+ACR_ADMSK(IOMEMSIZE)+ \
 			 ACR_ENABLE+ACR_SUPER+ACR_CM_OFF_PRE+ACR_SP)
-#if defined(CONFIG_CACHE_COPYBACK)
-#define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
-			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CM_CP)
+#if defined(CONFIG_DMA_GLOBAL_POOL)
+#define RAM_CACHEABLE	(CONFIG_RAMSIZE-CONFIG_DMA_GLOBAL_POOL_SIZE)
+#define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE+RAM_CACHEABLE)+ \
+			 ACR_ADMSK(CONFIG_DMA_GLOBAL_POOL_SIZE)+ \
+			 ACR_ENABLE+ACR_SUPER+ACR_CM_OFF_PRE+ACR_SP)
+			/* ACR4 (lower priority): full RAM cacheable */
+#define ACR4_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
+			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CACHE_MODE)
 #else
 #define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
-			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CM_WT)
+			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CACHE_MODE)
 #endif
+
 #define ACR2_MODE	0
 #define ACR3_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
 			 ACR_ENABLE+ACR_SUPER+ACR_SP)

-- 
2.56.1

