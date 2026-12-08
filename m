Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753637;
	b=VGU0rTfAi2BrII5wDg99eIEFER8suGnWc5CKNO7FE1K5xz6izLwhect+BelhTQS/9/Ao
	 BZGNUEGyIez5MiyIDepvB29vbcsh710MGlkQ6+ZK5ULTD74AtNIWbkwZpQUZSMPkwEFgo
	 g9y9X3GVmSFGhnMlW5uXhuRXYjRII+08VudH6904R5j1fIJp1aaLEOLNmb8Sh6CIRtEXF
	 l2zVyxhJNzCDuqcxW33hj30ggTY3v2tugBdmPICINBFtbbig2sIaHupkq+WysB3hrSsQD
	 5c26RM9FPUilFjw+7CU4xPWiWU9vMaY5FRdXjnNOPQnsWnEsEHvsshn44Ln7O+So+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
	b=t0gX82oGCFnb9ZocQJCvCIbay+HgbU74oGH7/+Vfcmv2cgzHUO/euQp0S5XlTubs+f2W
	 PSAZqbCKGKiDx2w7Z4WdqovBMpsX0nd6xcAfPi9ZmcaYTgGjK+HAhwL9EkFmZUXdIdmbR
	 v5QLN9QmGXUeaaXnW2ciFA3FCPt2Gh/qLB0na1x+Kh8GYKn29vz+5whWT5XsYq5WoHDpV
	 JJFjQEfU84UW0y/Zv+roZAko20MU8J+uxZUUxBdSgjdbUxJq6A74+h+tlRai2sKNw2K6T
	 Q6YHame03m2RLzQ/fgbmuRKLviw8UANfa04BxstGj8ceWMVDa/8IKFl8Qc/ApsNan5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmBM4a7j;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC095606A31D
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 18:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC095606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmBM4a7j
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so78854f8f.3
        for <linux-m68k@lists.linux-m68k.org>; Tue, 08 Dec 2026 10:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753635; x=1797358435; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
        b=CmBM4a7jED/gYrbtvvfJH2O8Yn3hXo6xQVFaT1Jjb7KbFNTVfu7IF9cpiFyTjU3P93
         Pz+Mf5nWFH5zEBggERvLn7TwAA7R/dMgOKtqVx4ZZGH3T9G8GMwtsRbVQ8Y4QRJEdOG9
         XZbXL8m6/SnAg4iYqXUPfesn/+0WrNfRIZC47xUoK+MUb+KdMpRoYMUzQPPBNJ+86tRE
         pOPF/lQ//RicdISM1s4AmJ7kW9eCiIO1s5qmy7UjFwJu1XOQCZ+j38wReMuNaFjT4H1y
         HXVIXl3G/k1SG/C3rehm5BdevK1YEpsNIYY2AegPU4RvMPW+Ytaa4eXcGGefbqOoYLU2
         KqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753635; x=1797358435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
        b=PJoCOkqeRj9202C6587i8rEHdDGCHHlXXolk4GfEZ7f9gsLXVIvaj8tIGjZoFimmRk
         3ocCFdOSO9+VR05urEdJoU4QOvdS/j/Md7tpAhly9YnBD6niLOluTdPnPEqfSD9E36DC
         IDyQwZ8dY2pL2aaYh6Ld2T3szpkc72Vou57BL0Es1SRcTJsUy9+Zne1DSCVWyXNJc9gH
         dtal9rD3gsyQ2Ye8AIcsiYpegRcteHWPiCc9kYFXwgvPbXHyPJBH5X4W0whjtVsuvhwy
         OrD9YQtysaMWX9HMaxe77twGDGNX1MmlkQ835nv37NDmVYaaL6gQhbFcnxUH91IYQ7zx
         eCNA==
X-Forwarded-Encrypted: i=1; AL+hErG7UGD2RR2w3QrcSvQNT5KeVasfyThqQbvvXOele80LkSHhEb86NlqXjMi1QnZTB8n2yAVoLfsbBlT+@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z+DL6ERN0Mb+hEvkYZDNAgPF/C9pqHwdr6MD8qAaJpLtSbOvu+K
	WuRJLTxhLBiz8Qkr9W0HDRVLLGJuemmRcuaugrxLvd/LhZ959+tYOH6k
X-Gm-Gg: AZFdTZeEy4Cng9WqFr/6SW9RMqNsbrgNoMbYLUBQTEyRJMBggHocMSp8uBS4aNp8t/O
	jAKXogxXUm+9jrkKGfopuBPHyLKoDxEwhdaok7S6AP3QDn1GRe6AVOmWnO+aRUpZmduwOvUb9yu
	zhb/noz+J58L07IfH+gpO78TMRB7divVsmD9CydnsuO6GONbfnCBa2t03zqE2GDtSL8oSjpl5iX
	06WOmeQf8+VfK7ql6EKlxjM3cOgAw/JWkdWSbbU572OIh9T/SsU5e8csCNA8fs0Anw0BYvWNfp4
	9QI3og/kiAvbjBFjk4LrzMRHpBCRxHT9T1MYit2gMJ5G9PqT1u3GrUUsVoTVzNLxOyqLzJTFWLV
	2e1ltsSv+HKNFCkak/SlqqQFbrP43MmGOMgPfojlDF49ptLUfkd6+xuXom/1ukUAO+hiRpfCf9u
	GfU0h0Tm54E4HZqzNH6rQCkl4p2K23q2m4cPAWu8O8/UAAqVr+rMet+7jFrf9S/86M2DZoKjUXl
	TdSjCpIfi605kCbV2+YEN0BDuwVbm4OVl4dIVlGK8uXDd/Jg8Oby9cgVFlLgmRkm4Yr7ewBafz5
	MYRcNDagkztkHpHdiex06/PWrpKWWEqLkpmQ9/1ddmnK28FnjNnwgI+qhfCwlB/R4VLMp7o89uj
	I5Z/1iDFbmOKxvqb6GPAh6FgL0af9D7gFJ8DboKw=
X-Received: by 2002:a05:600c:e546:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bc0ed408d3mr2750115e9.7.1796753635141;
        Tue, 08 Dec 2026 10:13:55 -0800 (PST)
Received: from beelink0 (host86-181-68-246.range86-181.btcentralplus.com. [86.181.68.246])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b17sm431117f8f.15.2026.12.08.10.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:13:54 -0800 (PST)
From: Graeme Harker <graeme.harker@gmail.com>
To: geert@linux-m68k.org
Cc: David Laight <david.laight.linux@gmail.com>,
	Finn Thain <fthain@linux-m68k.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Date: Tue,  8 Dec 2026 18:13:54 +0000
Message-ID: <20261208181354.9290-1-graeme.harker@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208110510.5f99370c@pumpkin>
References: <20261208110510.5f99370c@pumpkin>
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

Hi Geert, David,

Thanks for going through the callers. On the machines where the old
ndelay() loses loops, the call itself takes longer than the loops it
loses, so the short callers you found still get at least what they
ask for:

- On my 68030 (loops_per_jiffy 17792, a loop is 562 ns), the old
  ndelay(400) measured 1.8 us per call. ndelay(250) and ndelay(400)
  both become __delay(1), two loops or 1.1 us, before the call
  overhead.

- On Finn's LC 630, his table for the old code has ndelay(20) at
  0.40 us, ndelay(200) at 2.55 us and ndelay(400) at 2.75 us. There
  ndelay(250) becomes __delay(3), four loops or about 370 ns, again
  before the overhead.

So libata-sff's 400 ns, mdio-bitbang's 250 ns and isp116x's 150/300 ns
are not short on either machine. The loss only matters for delays of
several microseconds on a slow CPU: on the 68030 the I2C recovery
ndelay(5000) becomes __delay(5), six loops or 3.4 us, which with about
0.7 us of overhead (going by the ndelay(400) figure) is around 4 us,
so it is short.

David's suggestion covers exactly that case:

> #define ndelay(ns) \
> 	(statically_true(!((ns) % 1000) || (ns) >= 2500) ? udelay(DIV_ROUNDUP(ns, 1000)) : ndelay(ns))

With v2's udelay() fix underneath, the long constant ndelay()s would
round up to whole microseconds and stop being short, and the short
ones keep the 32-bit multiply. Would you like that as a separate patch
on top of v2? I can measure it on the 68030 before sending.

Graeme
