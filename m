Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146914;
	b=N6Nt+YT0WC87FUD60JLVAFdFoq0M+TALsv16lx2toYYFdvweGCYQnaov7kAQl2KtmaYy
	 7DGRx1nZRcGLdbnH0qBR0s2+Ymfu7xymi61PdTIYlGjRed+6haHCT6kpWG9JFxmigr3Uq
	 blQzYjzNS7qe4u83Xg4nMuUKRcwRpQjlomVJamT8If04t6BfSR4MuuSD306yIHgQo5R5F
	 D9Ubq3XrqfB9xgmjsyKdJgIe5Uxuv7/gKTgBeW1allnOihK2Pyol3AgrmmGR3lBFw9+L4
	 p8xF6GQnTO9Tk+u7aUQt1JX9ByeBPGD7reu9TDv3BvcQyxL3Ekrq1YnF/wUSN+DUu/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
	b=qyYPzOrAax6sTB8OgtJ8o7QUF55W7YQqKs6ySFX7NyVhlsZm2MZLeRF34SF87mLPSuVc
	 b+fqLsgViH+wEoioTvoFCANzPcct6maCj3aTeCs6d/ZhxikrTA71bBSJTg4XQ+NTIAdcL
	 jPJpBTOnhuEmFj+bNkoyqgeXvks6Y3Pn20YwwDOZZwIleaRp7IE5JBcC5VkfF0Pb5U/NQ
	 p5sa9R8Z6GwYzg3JlY8JAB/HvUZivPm8AJHpDEjR7V7Ow8qOqa4m7gDo4yihQFd5fgmR4
	 C8NfXToVx1kp0FvoCCCdssGGGIh4JsbV2ffO/VNm6Qfk6iR4N73NYLTENXn21gnUv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs1cLnCu;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C88A606A33C
	for <linux-m68k@lists.linux-m68k.org>; Sun, 13 Dec 2026 07:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C88A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs1cLnCu
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04bea9a93so21445155ad.3
        for <linux-m68k@lists.linux-m68k.org>; Sat, 12 Dec 2026 23:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797146913; x=1797751713; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
        b=xs1cLnCuDRB1JZBgWZtSAdwcWmrk7Rjnxjh4CyBZQPiTQsEUWuuD8oo6CNUvAM4fal
         IA6P1X10OjgMy61ZilSmEdz3AnAVYCF1dD5moSmu0bb36Y9fppMjg9ZUQgBu42kdCwy6
         ya5cMx9KVLdAMXKTIq4cW2WjUpPcwzZf8jrW4/Bv4BsTEyIZDZn3FV9iSBNX7oDQwgXt
         m2JhEZg/vIfBWhbp0ECmAttLdZczrqnyeIfjtuI6IGusHBFUitAv/1V0535x+BCvRrAN
         PRqgWU/cFDL7ADHGI8b9mwX4lqQFVzb4DrneHn7qr20FGZnx4jOgfDXML21OeSkme959
         n0Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797146913; x=1797751713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
        b=gdP0zroHAzr/k0VSeQKM3M+jbhmJF5SjxeOL1ngTbxT3xi9fmSd/NumEq9hIdAzaIz
         ptLv2R/BtbHQcLT9poIw42iEbhNKYPutmXdLCjWM6fZ6jEFCyse1CrT6knP+Nq/4wFYy
         EO3CaQPDVLLPSc7KLS5Q8yST1Cnk752bqZwGFqDD9tk6L7tuf92IXvBjsapyYbsKgN1t
         gj0AbuMCQTTH3DyuDTTjWF1ehwKAnE2/lM197Imz1U21wULHunF8apcrsDxFgiwpkt9G
         i3mYVRiQWyLcwPalTC3Ec31FUS+xkTF9myUpMi0muEGOPt4BPaeLaAM8KFO9TXYBva2w
         kg+A==
X-Gm-Message-State: AB4q+uHpYwKv6xkzeD3lbMDvvE7jpEPyp9Hs4rwA3yqhfU7kqw3fX0aP
	YnOZcnj3qGu9CMw7twF7yID9tsY3wk20JV7t4KOFZ1b0qafqoe3/HSBK
X-Gm-Gg: AZFdTZemwVKgHhRG0FO/fXIVwvTRch6ZhYpYgvR5OQnCfQPUTefYESheEZULZJ1eqM8
	2D+x5TpEoejBQ8XyOHNsSS5nfzju4Nfk8+eDFMxJi6CEdjoeK1TfOhXCb2qxNr7GBLtyheUrvKg
	tJj9nOpQ89HvhZmg/H932EfEyeYBgAb/OaN1ZJIHlWp15kyJuNbE3PqFF6P10JNBxJZz2IlqrtG
	T0Sk9WMdRle3B/jzyX5h2WjX1Qmm7SQSg5lgAXMHjFBqLVYuEeGO1FuysSBE76aBtQDY5myo4qf
	sC1moi4oDJ7fbhMYS4G+syYeCjBgl/ko3Zr91rPkLIJ0WI6/4sZaot1h7eqS6su4+IvwY7YxsV5
	4JrdbXQaIJ3r1cq3BSYdpnU7TtAO1+DUsuTWgspTDf4rpzSWjpGOTs7U5Gc/98LXrzqO7m93xLj
	HqccBk0inxlKxjg0kzn2WOkaNCXOUO48h1wcjkJGj1Ot4VRtW3FgA6xdxwblWc2qW8nHJW4YpJy
	prGzBJyJ3O3585/TMqF3AoApYRxnU1GOnt5rKV64OHDklpJfz2EZ0i40YYEp4OsQsiXBClf/R9W
	vUpbepXg49rZvwE3svNjCIHoRFhFfPPVsEUGNCK8r0p3vePq2i2NYWs=
X-Received: by 2002:a17:903:2b0f:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f4a9516860mr20546245ad.25.1797146913278;
        Sat, 12 Dec 2026 23:28:33 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e23sm13864485ad.42.2026.12.12.23.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:28:31 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Sun, 13 Dec 2026 15:28:19 +0800
Message-Id: <20261213072819.2694518-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On 68020 and later CPUs, __fls() wraps the bfffo asm of fls(), which
GCC cannot evaluate at compile time.

Use the asm-generic builtin __fls() instead. For a run-time argument
GCC emits the same bfffo sequence as before, and a constant argument
is now computed at compile time. The kernel gets up to 3.9K smaller.
ffs(), fls() and __ffs() stay as they are: for them the builtins
generate longer or slower code.

Suggested-by: Arnd Bergmann <arnd@arndb.de>
Link: https://lore.kernel.org/all/affe7da1-41aa-4710-bee0-5e3c2b8a8dfc@app.fastmail.com/
Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
---
One small cost, from a missed optimization in GCC [1]: _find_last_bit()
in lib/find_bit.c executes at most one instruction more per call.

I have no 68020+ hardware. The ffs and bitops KUnit tests pass under
QEMU with GCC 8 to 16. Finn, could you run them and find_bit_benchmark
before and after on one of your Macs?

Against v7.4-rc1. This patch also applies on top of the ColdFire
counterpart in Greg's for-next branch.

[1] https://gcc.gnu.org/PR129143

 arch/m68k/include/asm/bitops.h | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
index e9639e48c6c3c..861d6878eb929 100644
--- a/arch/m68k/include/asm/bitops.h
+++ b/arch/m68k/include/asm/bitops.h
@@ -549,10 +549,7 @@ static inline __attribute_const__ int fls(unsigned int x)
 	return 32 - cnt;
 }
 
-static inline __attribute_const__ unsigned long __fls(unsigned long x)
-{
-	return fls(x) - 1;
-}
+#include <asm-generic/bitops/builtin-__fls.h>
 
 #endif
 

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.34.1

