Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898441;
	b=TTUiB5mnbwnCDHpeTubV6sCvJcI9Q22ZesuJURmCSvWp52YJNmSFuKdd61OvqRUht2YE
	 yINvBK7dFET1M5Bb8qdlcWpZ/Cd+eeHr+XoFL+4ZBAM5BErlYpxIptkRWt3dxoSufaMIg
	 pgjmqlQpGqdnNVzftI5RU0VIBtbcK2AGlExVXtnQmFFM2jwMLm8dJ11seVRYDmbadLcfg
	 uaqscHIlCECPsMyphQhgoQ9ZftEqumVfsLOS/vKRTbbczHQ7Yfp1ZS9vGsLjhEE8ISeA8
	 xYRKMpqIIvHa+W5f4Won/YHDWosRH+8CvtXtEaDBBbzTeBgW0XEqq9PgmQvTiJPgDkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OhhrUwJsDYYeVH15JTYCQ8LqJwJFeCSq9NhHFwX0mQI=;
	b=GeqhXWcL3Dvs9pjH+zlAFnorJxCqfCZPtyj2YtzgeAJUdBYe9omrbqaQQC+B9Biwyljf
	 HWCWcTekr9dGocJ8o6MqojTpq9hsi4zNdhXDL5ItOzc+waIEtAZM5///W66M2yIGlgj+P
	 9+4iefTCs0caDMAoIBiU3qBogcYGvVgQf+Bvw1TGlnv5Uh0LILGi7tnhx7Wvus1p3k7RG
	 j5N6JMNb45VVHT7XD5dzOsIsgkfXlw93Ph9KmroBfXJJx088Zxwai9c92SN1abA+v1jnA
	 AmAVSItpPJX10VjKW9Qah4xNndMdkZPM9xPRqnETuGpoFkFc/3cpjoiBdQD+eMuvv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=UQynGa0q;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577E9606A339
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 10:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577E9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=UQynGa0q
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so1059223a91.1
        for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 02:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898440; x=1797503240; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhhrUwJsDYYeVH15JTYCQ8LqJwJFeCSq9NhHFwX0mQI=;
        b=UQynGa0qyMbG4XSKlAm9FU41ceHpBAmM3Njrn3CxvxY6WPKQVd389LG/nnM0Pyx4hg
         CC5PkETcXVr0QVsoiq/R489TRr2QXFvovzPV6omfvECBG7adeutRDAjGEAp883hLb9z6
         eItj0Kh070zpf/jzLmi9eGzEF3f+4t2gZCnl8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898440; x=1797503240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhhrUwJsDYYeVH15JTYCQ8LqJwJFeCSq9NhHFwX0mQI=;
        b=ZzbQWsXBcwEXtm6ez6d9zT6VYrtj2wlPJUoGv2+iahfNoHT2JPdeA/M1GoaGrdIjs8
         wn+f+invsj5ZGwEAY9vEm8YRP3mhWJzj5YXukTEXEPcjIlPTVkwT4nwDKa0sJfk5Bc0s
         9L+/Eg6Ej03m7SixBVyfW1s8aBS2DsV0a7x8jBZVUUx2gLh/MPgzKaHBX1IYWFvdM0sT
         DlaGL5g60X7R44pFUwmXPum6rARy3s2VuNkPjaDWDUROtvvLYYALoZKMeCBiQrfBX6vf
         Y9OepplMSl0gZ84p5awn1Enhqhuc/5UXniYiqy2cZPvDINPIav+Csi/V8HoRBW1aWEPO
         1RjA==
X-Forwarded-Encrypted: i=1; AL+hErE66wYI74irCTGWJP8p0w12SKTUH956v8n4z9Te1oK5dWS5SBK68bNa8NpA4PtP3DjpqqRvozwDmU7x@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEP70oJ0lxFngwDX4r9OXZIxx0sIy273GPCN8Fb8shm0BbhESjF
	kmfqQow3la9KsWPibddh7NCiTC4QWKFPYxj5mBhcFhBHMm+K2Nk0FCGrFovlYh6MnXc=
X-Gm-Gg: AZFdTZdMGBG+inSYmibfUycOap17CDqKnXarNEdIG6vYrVa0guL4rv59W3dQTcv4Zc5
	0KVKXqfOCeACdYoZRv6aKKk6tPSn51MsMykxBnSzTg3wMDJW2IhS5NjcRsuVlih4BoXdJmbZHuZ
	Jw8ag+KmoESM+kwQ0merus10bt40wuaDqqOFD2/cgivXLs4kcEZXGKWh96WJGK1VkRBiJE6kpuq
	9Q2EWuQWl++V2M0OFme+qeQQZz6yMck+p9zKP+6bTjo5ilblAcQ19q/rXvNIx4siQFLhgjeqDJe
	HMn2gmzHSLZ94tfEefu58ZvDUqQwTe0rHilcpDyOU6cLwbB8/WfjGd5hNzk6HM7wp4OOg/dlm4W
	KaqQgT9Gz3d2cVn+6ZjRJMLVZu2b6tI5KCXYXuS7Oe6X4JgDqmoWkc4p/HgC0M04sQfDqGbhN4W
	k8e8swT90Lo5LSmmeEKinoweOY6ulmpp2+i2f55LZTCO1v3Ee9ExAo/cC6qHOurfPROaSkh2a/1
	2e24h77wejB17psdoyhWOdUFKM+x6Lg0XtBfxfdiNVY7fG1xmyosMU+dJix6cYgY/spJfASWGFb
	ipSnTE7TbN5dLy3FrOm1HxeCfXvL8SDtHILxKQPluOxXmuCxymk54Ud/7Jw5bQA45Ec8jw==
X-Received: by 2002:a17:90b:548c:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b86f177c52mr4896276a91.7.1796898440594;
        Thu, 10 Dec 2026 02:27:20 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:19 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>,
	Paolo Pisati <p.pisati@gmail.com>
Subject: [PATCH v2 2/4] m68k: Add and use defines for 68060 PCR register
Date: Thu, 10 Dec 2026 19:26:42 +0900
Message-ID: <20261210102644.3643649-3-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210102644.3643649-1-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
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

Add some defines for the various bits in the 68060s
PCR register and then remove the magic numbers in the
places that use them.

Tested-by: Paolo Pisati <p.pisati@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/include/asm/m68060.h | 17 +++++++++++++++++
 arch/m68k/kernel/head.S        |  3 ++-
 arch/m68k/kernel/setup_mm.c    |  6 ++++--
 3 files changed, 23 insertions(+), 3 deletions(-)
 create mode 100644 arch/m68k/include/asm/m68060.h

diff --git a/arch/m68k/include/asm/m68060.h b/arch/m68k/include/asm/m68060.h
new file mode 100644
index 000000000000..1c51e4951ee9
--- /dev/null
+++ b/arch/m68k/include/asm/m68060.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_M68K_M68060_H
+#define _ASM_M68K_M68060_H
+
+#include <linux/bits.h>
+
+/* From MC68060 User's Manual (section 3.2.2.5) */
+#define M68060_PCR_ID		GENMASK(31, 16)
+#define M68060_PCR_ID_68060	0x0430
+#define M68060_PCR_ID_68LC060	0x0431		/* LC or EC */
+#define M68060_PCR_REVISION	GENMASK(15, 8)
+#define M68060_PCR_EDEBUG	BIT(7)		/* internal state on idle bus cycles */
+#define M68060_PCR_I14		BIT(5)		/* Reserved: errata I14 workaround */
+#define M68060_PCR_DFP		BIT(1)		/* disable the FPU */
+#define M68060_PCR_ESS		BIT(0)		/* enable superscalar dispatch */
+
+#endif /* _ASM_M68K_M68060_H */
diff --git a/arch/m68k/kernel/head.S b/arch/m68k/kernel/head.S
index 502eeae49eaf..7d90069e9af1 100644
--- a/arch/m68k/kernel/head.S
+++ b/arch/m68k/kernel/head.S
@@ -264,6 +264,7 @@
 #include <asm/entry.h>
 #include <asm/page.h>
 #include <asm/asm-offsets.h>
+#include <asm/m68060.h>
 #ifdef CONFIG_MAC
 #  include <asm/machw.h>
 #endif
@@ -1484,7 +1485,7 @@ L(cache68060):
 	/* MMU stuff works in copyback mode now, so enable the cache */
 	movec	%d0,%cacr
 	/* enable superscalar dispatch in PCR */
-	moveq	#1,%d0
+	moveq	#M68060_PCR_ESS,%d0
 	.chip	68060
 	movec	%d0,%pcr
 
diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index 51b5881078cd..7abff6266837 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -9,6 +9,7 @@
  * This file handles the architecture-dependent parts of system setup
  */
 
+#include <linux/bitfield.h>
 #include <linux/kernel.h>
 #include <linux/cpu.h>
 #include <linux/mm.h>
@@ -35,6 +36,7 @@
 #include <asm/fpu.h>
 #include <asm/irq.h>
 #include <asm/io.h>
+#include <asm/m68060.h>
 #include <asm/machdep.h>
 #ifdef CONFIG_AMIGA
 #include <asm/amigahw.h>
@@ -232,10 +234,10 @@ void __init setup_arch(char **cmdline_p)
 
 		asm (".chip 68060; movec %%pcr,%0; .chip 68k"
 		     : "=d" (pcr));
-		if (((pcr >> 8) & 0xff) <= 5) {
+		if (FIELD_GET(M68060_PCR_REVISION, pcr) <= 5) {
 			pr_warn("Enabling workaround for errata I14\n");
 			asm (".chip 68060; movec %0,%%pcr; .chip 68k"
-			     : : "d" (pcr | 0x20));
+			     : : "d" (pcr | M68060_PCR_I14));
 		}
 	}
 
-- 
2.55.0

