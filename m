Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898443;
	b=jXbA7h4s5mOFS0CCqN2NI276gpxfEIvdBJKEBuScuHx06WzjGIbsde6XVpnaEiIEI2YO
	 RTY23ISne3eQzmpkS8AdvKP7BnZEole/o1zVtEymsNcB6zGSS5pF87EGb7K2Lu0jLaMQA
	 TmnnMzsLWI5Mi99Dpl17sk/70lqKyTs7enfxuIZ6RXpDiCffw6W2+o0SfqRpo4rjgjMiH
	 r51CE2WncZ1tK3usxU8brZUJwP5IuYLfMBagr2fZCEaUmHRAfdTjVlWgMhUreDI4OSl9k
	 2T/y+G8a0ajQlZv0sMGKrrQ33jywW6vLC+UiWpjOtEH19WF8njeaFMYmUix9I7B7xRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ox35eWISxGOknuUX9CbkZsKtAgvaL/xlPjZR6U6FnZU=;
	b=kwgAfipZldL5EFoClzDr4CPpDBf8iPmg57zhHWMbEtz2wm5+xMBmCr1Iumva1drd4xjy
	 7254STAHxkgQMbRIegFT99EaGz1igoj+dGseP0kPGg5E7EcsO08hA3j6tiHRVTkak9KDG
	 GiKJZ2X71s77eTeOgP+KVu8YF8xy4HHtCMIcEgr2f1xK3+UYkue+TmGzyKzpbUKEbpL+B
	 pPrOhTZC6EUv9iQPpF1JAqUc1MIwZGTqcLAmUrzad1frCpq3IPgfhLB758Xaym0GArzLG
	 f18jtdo/kND9pDh0ebdnTeebIl7pc2nm6Q/laghfRY6rw7j19oLAFzYbtk7N4fKHKXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ZfFP3OHZ;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E727606A33C
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 10:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E727606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ZfFP3OHZ
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1165479a91.1
        for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 02:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898443; x=1797503243; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ox35eWISxGOknuUX9CbkZsKtAgvaL/xlPjZR6U6FnZU=;
        b=ZfFP3OHZq47zIIBtVL8bkzvAQb3jpD1C26qdRyJIg+mHv1j/E0W9+xRxjTYkF2sRyQ
         e9aYVjSoLc5cjU+KybBEst6tgiTw0uGT96xzzvRVg50gK3fO/IpBj9Uq87KfDaLZofR2
         tCCYjs7+BfASYxReIXv17hmlho9PnoC24neXM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898443; x=1797503243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ox35eWISxGOknuUX9CbkZsKtAgvaL/xlPjZR6U6FnZU=;
        b=YIq0ohbRplrBvdyJ8GyBvbY/Uuy9A6+b9HUYIq7qrcNYk8fRXjOFapkMSJ5IQ/MPNW
         G/ZfhehPVoC3svyuPbMEfjUSRWQcjZ0T3HTJM8TK/ajwfhgkQwE9cZmHC5ZzD3ImhvPH
         rhyActCWMH4grxfWbaVuRnBq4r98ZS/bPdgXlk3DQS/t4qguUMhuNWi69VPOm5PGme1t
         Lblvmh50uD5tNhV0b8Vy5VgN79DSVVGYJDtXv73t3GlDjcr75Zbupib8G7TP1/8tbmTS
         ugxe/KSq5s3cNDHt7rcyFEFHqMteodr/3tHcGTlrwV+X8beXPo06HmIWXzrZUwcer2Fr
         uzEw==
X-Forwarded-Encrypted: i=1; AL+hErGhMffsUgA9+GGYDMPOuinpdASTO55iWvVpIUd6o5pkjB/UPm/xKgsXuWz5HlEwJDI37YrQs19VtVjc@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uFvg28pOGjhknOOhHV/cvz0xDr3tIAUgAR5YxU8NPFuhoeSZd6B
	kQEVpZNf2WcKgFGwtGxhPI9vv663Ht0PiRCHz1FOeDmERyoTdWk0AmezOkTtegb3RuE=
X-Gm-Gg: AZFdTZfgns54jplAsoR/j6KYk3YueVbvMkkpHcS/rJH+aAgIB9/jwYE1W2unE79mgX6
	TIiP2d7DRrNuEVxFtNc4dF+O8EWuxQRGclyFb8GguXqW8MzXj3ZUGzWy+IXIR2LnaLnDhbnqInd
	T7522Q+hF7gUSaFn2baeIP7CFQzqItGEjadMp3oDT3MTnbfVD+mrHWdebaijmSZhPrxcJr59L8q
	IfZ+XA3IjpcbN2sHjL9ZL+CLTQb2EpYtpGYmm3wx4TJEcEuMfUvBaXplzQwVxM6mPlqclOjJzBz
	eXIlny5ga3gD1oiwmtbIBlSCvlYP5rKvHwPDYWibHRVr2Fi1sg9yZS7Fw6nSMT873pH5LMvfoVH
	Zg67+TZgyW0QlPcaqNFjSRxL1g9UAxW3Qpw6arASy7lnWajhbulcStiPWsJY9g8/SA0VyXQB6WP
	zYv5BRSIylo8dzViCWDpY2++3ITiZTWApbilrK/NQExHfZy5PN49Qox6JXtwFID3Naj3AVZEr+o
	COK2bJ7FOfQJVE8segKo7A9+l+qnJy7WPH5ae4wQGS6YwhahGyQGAEyKyrwFwr0Dcts6eNPWpcI
	PI+ha/kE5WCMWNRGf5gjX+DCvIWZqyG9dQKsCbif9dQFhirY+vtAA3nbBiSuPvt8yRnu2BQ=
X-Received: by 2002:a17:90b:5250:b0:3b3:b704:118c with SMTP id 98e67ed59e1d1-3b86f5197bamr5631779a91.65.1796898442917;
        Thu, 10 Dec 2026 02:27:22 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:22 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>,
	Paolo Pisati <p.pisati@gmail.com>
Subject: [PATCH v2 3/4] m68k: Add helpers to read and write the 68060's PCR
Date: Thu, 10 Dec 2026 19:26:43 +0900
Message-ID: <20261210102644.3643649-4-daniel@0x0f.com>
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

We access the PCR in a few places and the next commit will
add another so refactor the PCR accesses into a little helper.

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
Tested-by: Paolo Pisati <p.pisati@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/atari/config.c       |  7 ++-----
 arch/m68k/include/asm/m68060.h | 19 +++++++++++++++++++
 arch/m68k/kernel/setup_mm.c    |  7 ++-----
 3 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/arch/m68k/atari/config.c b/arch/m68k/atari/config.c
index bdafc86241b7..a63117891410 100644
--- a/arch/m68k/atari/config.c
+++ b/arch/m68k/atari/config.c
@@ -47,6 +47,7 @@
 #include <asm/hwtest.h>
 #include <asm/io.h>
 #include <asm/config.h>
+#include <asm/m68060.h>
 
 #include "atari.h"
 
@@ -512,11 +513,7 @@ static void atari_reset(void)
 		unsigned long jmp_addr040 = virt_to_phys(&&jmp_addr_label040);
 		if (CPU_IS_060) {
 			/* 68060: clear PCR to turn off superscalar operation */
-			asm volatile ("\n"
-				"	.chip 68060\n"
-				"	movec %0,%%pcr\n"
-				"	.chip 68k"
-				: : "d" (0));
+			m68060_set_pcr(0);
 		}
 
 		asm volatile ("\n"
diff --git a/arch/m68k/include/asm/m68060.h b/arch/m68k/include/asm/m68060.h
index 1c51e4951ee9..2e87c33c5471 100644
--- a/arch/m68k/include/asm/m68060.h
+++ b/arch/m68k/include/asm/m68060.h
@@ -14,4 +14,23 @@
 #define M68060_PCR_DFP		BIT(1)		/* disable the FPU */
 #define M68060_PCR_ESS		BIT(0)		/* enable superscalar dispatch */
 
+#ifndef __ASSEMBLY__
+
+#include <linux/types.h>
+
+static inline u32 m68060_get_pcr(void)
+{
+	u32 pcr;
+
+	asm volatile (".chip 68060; movec %%pcr,%0; .chip 68k" : "=d" (pcr));
+	return pcr;
+}
+
+static inline void m68060_set_pcr(u32 pcr)
+{
+	asm volatile (".chip 68060; movec %0,%%pcr; .chip 68k" : : "d" (pcr));
+}
+
+#endif /* __ASSEMBLY__ */
+
 #endif /* _ASM_M68K_M68060_H */
diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index 7abff6266837..41b595256ad1 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -230,14 +230,11 @@ void __init setup_arch(char **cmdline_p)
 #endif
 
 	if (CPU_IS_060) {
-		u32 pcr;
+		u32 pcr = m68060_get_pcr();
 
-		asm (".chip 68060; movec %%pcr,%0; .chip 68k"
-		     : "=d" (pcr));
 		if (FIELD_GET(M68060_PCR_REVISION, pcr) <= 5) {
 			pr_warn("Enabling workaround for errata I14\n");
-			asm (".chip 68060; movec %0,%%pcr; .chip 68k"
-			     : : "d" (pcr | M68060_PCR_I14));
+			m68060_set_pcr(pcr | M68060_PCR_I14);
 		}
 	}
 
-- 
2.55.0

