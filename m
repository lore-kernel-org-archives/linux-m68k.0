Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672043;
	b=KZ8u46QIDhb76+l1uKbaDbuq/x+KgGrpRU3U+6GuM52KjjhtHNOUJc59OVkcvVOsIOb7
	 URFmfKl1koaY6N4JLjLF7qy84b4aijZUZOUV2VyA2OhehNa/hv+YIRXAEXOcmSzPyTAZl
	 G79Ulgs7tP3fp0qKz0uiN2y5/yAiqviGj+gTySONbAm3iaPy3hH2MLncCSNSXLWoBaa4p
	 mYbRXEaWchBJuNlXtooC5d7TSQbiAKc71+dm6jT5lHNcfExPTK9VpDyO8yPsABpvSvlm9
	 VGv5h6qufm6XZLj3F+/MXCNcjYJviiuvLI2G9CdQstav4tCM+4hLv8v7BrEw4Plq2Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GZ1FdYiXEP6AN4p9deY2xD3ANM/BmOy2L6zIbeSEph0=;
	b=cNm6EVr19pKKN23TdCriiLQK9ckVam1QZ1ixOdJJb3nYM/IeacBB9gP5R1DVj6wqEQQC
	 QQPbiiqU3mxMKJwtxWppqrjY5C28zSxZqhvV8jgUqg4ga/+B2n4qgLWEKRdmK6qbzfidE
	 QyfFSMVZvcbJ84bNUiKpmI+PmAc6nAPHKNqWdRjsDe/MUMK6mpdzTlAtDMgP3goidks8/
	 n3iJ6Rw08904NjOlSfVo5nUj5iBI+KlTi2xMp/6N+gZy4X2WhSXhMBuDEC4SsYz3BaCMA
	 zknyGe2P8meAvBfzcgJ9BCbHAHcHqEcxXb6Q7imPWb/UjoITPyPqvt8bN4WQWBIZpbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxBdJcRb;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB447606A32D
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 19:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB447606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxBdJcRb
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso35682355e9.3
        for <linux-m68k@lists.linux-m68k.org>; Mon, 07 Dec 2026 11:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672040; x=1797276840; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZ1FdYiXEP6AN4p9deY2xD3ANM/BmOy2L6zIbeSEph0=;
        b=UxBdJcRbbS1y4YIijIibTqS7O8Cf3p9/j7ZJatC2EjpKn85Iz6Gy4ocgv9UpVo9M76
         zohDkP1fiS3/U8QEbiSOvsTYraxWLwux4cPsPpfNWnBNQaSKoZsIgbBopUdNK3e4kSSE
         W6ZJe8VjVT0Q2wRrmWKDQhClF4loKXNWn9yyF0JKVG0s7lEqB3PW6EISQsAr+JzuDXnk
         EmRYhaSUpQNfZ33VNsfvJfjPqkUp91RIcfZEMqwfIsQxKgeUbKH8Bq8Lu24bPJAYhZ0Z
         fh1vOOI/z06jrGrHd/VdqO2PAed4KbYaQNxRmp8pJP8g7vf6bLdunjDwoHuzI+G4iMFa
         dyTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672040; x=1797276840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZ1FdYiXEP6AN4p9deY2xD3ANM/BmOy2L6zIbeSEph0=;
        b=TNyV5AMItXHgS6bWO23RobSVFLp2MSTsGSA82ZAcmVgEVME3fOGG7aDqnZyjq3Moc6
         b9NevXFGN7mnK1PyNM8Z5/KbwVuDNa6WTPy9zAY35Hh6gyBNnFkY4WGL05Rr+WEWb8zR
         fbwH45lcBywOkfHy5sby2u1rzg+02ZXobdruKgy2P5evdY6pXnUnd6jomOJFdl6kihIr
         sU/FnpHvsBgY1JF3V0CgF0hbGMPHjvB4Dgh2ENUpbuW+HvxwW289EPrGDNx/GKBdGAnl
         gaCadDvnUTSJKffEDwzg3+H5BDXi95pOFkGQh/3PgQwU/Rq82KIS6HuLFmwOUipzupSX
         hurA==
X-Forwarded-Encrypted: i=1; AL+hErHEhAy2MemE2DJ29atb/vOKqxsETJhBGPG/PxkYP/yRjU21aF54S4z66zOY4dN+OjVfHkoxAtwEUA6R@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z8nYh6aTWq1VVXwQHMHpR5x1hLp54epPq49zrZ+z7/FjO2YM1Pu
	LxggFf4dzXIgIW96uiuNHO2fcwOCQZPBzC7qTdcQmIBXca6t3v/d/58g
X-Gm-Gg: AZFdTZc9yIw9LtDrt39X4k+ptEBQc1/LrhmZUm3sG4YaE1mrAjKQi3VI7A36IqUcsn3
	29T6l9ts8z8dRu9xwPc+v192U8yoiiNNpLmFnXeHPAH2G7jX2bvS305ttxyWXmNIteA3lYYsT2Q
	GdNOWc90/QkBrD0+a8mCO5CRaNu0xEClcoxyE78O3Oj9TtinFu9eRUvDpxmKKH+hlkgDFTobd5c
	PdR0KQf3Q1hievQTOW/lh667Zp5nETl/YWt9zlQdl2S7hMB1Td9C5h53MOSfFcCFBrEyqK0HaPq
	CmoLXrWSf6X00svHyE7YWIfqLsiYLHFS/gF6eHme/LZ94k+3SkeBPx6HSBtfJqZCzSzEINXT0HI
	F4HV4p9xm1fSWGp4K6HnzzKb+SPdzdU/2cw6WKloorkUQnLOmK+LW2GZRlHwnoWrlc0vWUX9/pK
	xjV5PJ4cYvQkW0lQ7uPV/X1bjoo6DG5367PsquOyGft3jBbf4BCR8BIQSbUw5ze1EqMYOBMdgxt
	iqDWCiHEEAnjHksYsvIs476U68OmunYit3Z+00SgPUhilUBy+dgLqF/U0X2Lzbe472CElKXwtjH
	XSPMWdYHL5yCmbb2Ojntrh/nH6eWXjo6RGc5vklQBBKlPWhVM1thZJvnUAhDHq5ICyusQNtoOkS
	6os7xncQdoYRGt2+uZ13meBZ7s1dx5MsJl9lc9EbA
X-Received: by 2002:a05:600c:6612:b0:4bb:e287:f4f3 with SMTP id 5b1f17b1804b1-4bbeb896132mr222781305e9.15.1796672040073;
        Mon, 07 Dec 2026 11:34:00 -0800 (PST)
Received: from beelink0 (host86-181-68-246.range86-181.btcentralplus.com. [86.181.68.246])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm26099049f8f.33.2026.12.07.11.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:33:59 -0800 (PST)
From: Graeme Harker <graeme.harker@gmail.com>
To: geert@linux-m68k.org
Cc: David Laight <david.laight.linux@gmail.com>,
	Finn Thain <fthain@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Graeme Harker <graeme.harker@gmail.com>
Subject: [PATCH v2] m68k: delay: Fix rounding of short udelay()
Date: Mon,  7 Dec 2026 19:33:53 +0000
Message-ID: <20261207193353.1754593-1-graeme.harker@gmail.com>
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

__xdelay() takes the high word of xloops * loops_per_jiffy and only then
multiplies by HZ, so the loop count is truncated to a multiple of HZ.
On a 16 MHz 68030 (loops_per_jiffy 17792, HZ 100) every udelay() below
57 us becomes __delay(0): measured on such a machine, udelay(10),
udelay(20) and udelay(50) all take the same 8 us, the call overhead,
and udelay(100) takes 67 us.

Multiply by loops per second instead and keep the high word, which
truncates by less than one loop; __delay() runs one more loop than it
is given, so the delay is never short.  As on x86, a factor of 4 is
moved from loops per second to xloops, so that the product
loops_per_jiffy * HZ only overflows above 2**34 loops per second
(34000 BogoMIPS).

Measured on the 68030 (1 s of each, timed by jiffies, interrupts on),
time per call before -> after:

  udelay(10)     8.0 us ->   18.4 us
  udelay(20)     8.0 us ->   29.4 us
  udelay(50)     8.5 us ->   62.5 us
  udelay(100)   67   us ->  115   us
  udelay(1000) 1020  us -> 1080   us

About 8 us of each is the call and the 64-bit multiply on this CPU.

Signed-off-by: Graeme Harker <graeme.harker@gmail.com>
Assisted-by: Claude:claude-opus-5.5
Assisted-by: Claude:claude-fable-5.2
---
Changes in v2:
- Drop the ndelay() change, after Geert's review: it made long ndelay()s
  16% long (5 is 2**32 / 10**9 rounded up) and gave short ones the
  64-bit multiply.  ndelay() is unchanged.
- The table is re-measured with the form sent here (v1's table was
  taken with xloops * (loops_per_jiffy * HZ)); the udelay() rows moved
  by less than 2%.
- Finn Thain measured v1 on a Mac LC 630 (68LC040, interrupts off):
  udelay(10/20/40/100/200/400/1000) went from 10.8/19.7/37.8/92.3/192/
  392/973 us to 11.8/21.5/41.1/99.7/198/393/980 us.

v1: https://lore.kernel.org/r/20261113143832.168233-1-graeme.harker@gmail.com

The 68030 is a homebrew board whose support is not upstream; this form
has run on it since v1 was sent.  Build-tested on m68k master with
multi_defconfig, sun3_defconfig, virt_defconfig and m5208evb_defconfig
(the CPU_HAS_NO_MULDIV64 side).

 arch/m68k/include/asm/delay.h | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/m68k/include/asm/delay.h b/arch/m68k/include/asm/delay.h
index 751712f8beea..07025e117bfa 100644
--- a/arch/m68k/include/asm/delay.h
+++ b/arch/m68k/include/asm/delay.h
@@ -57,14 +57,24 @@ extern void __bad_udelay(void);
 
 #else
 
+/*
+ * xloops is the delay in units of 2**-32 s.  Multiply by loops per second
+ * and keep the high word, so the result is truncated by less than one loop;
+ * __delay() runs one more loop than asked, so the delay is never short.
+ * Scaling by loops_per_jiffy first and by HZ afterwards would truncate in
+ * steps of HZ loops, turning any delay below HZ loops into __delay(0).
+ *
+ * As on x86, a factor of 4 is moved from loops per second to xloops, so
+ * that loops_per_jiffy * HZ may be up to 2**34.
+ */
 static inline void __xdelay(unsigned long xloops)
 {
 	unsigned long tmp;
 
 	__asm__ ("mulul %2,%0:%1"
 		: "=d" (xloops), "=d" (tmp)
-		: "d" (xloops), "1" (loops_per_jiffy));
-	__delay(xloops * HZ);
+		: "d" (xloops * 4), "1" (loops_per_jiffy * (HZ / 4)));
+	__delay(xloops);
 }
 
 /*

base-commit: 49ae098fb83e7f2d3112994aa432a81f6f532378
-- 
2.53.0

