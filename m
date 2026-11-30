Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025251;
	b=LrFSrcRjSEX2qRQ4NQq/kKZuAlfNrQ6pdCwlRRWj/jAedkMPHXLh8HnVEFN+fIRiAe3B
	 5c6zpi2fYpxBC9Jk7fa0aehpk/5nvCYmi7oSTfUr4sm73kxKrgzXs6/z2MtLT+QrswSgQ
	 z20IoUafLBzsRY9niH+p2bC8nB7IhlrnaRf/96CjzTixocRkWDkAXi+AB0CbQgYC2e/6H
	 UVYhn0IRC31C/80yhnFwFQHGSTy3G/+QLCvzvpwKqT+30juEpixctWoAKYbSvmC432NhC
	 rBaC40/Oa7FviEUXqh4+Nb8mJr0WJ0CrI6yg3m9y/SSo412FhCl36YjuHBHGf0szy9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:References:MIME-Version:In-Reply-To:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
	b=5f8OearzvQDbVb8V8xhZG8U4nUVHLKjQhZPxRcmZkYpeVDOcIbI5N4gdCFcK1y2YDdxg
	 9AE+A7M1KQhh8dplmXIN5B0coZZAzqYfeBben5V+blYnie0t+si4svbzdzXPJtubHn08K
	 FUuZFf22jCFfyT2LBjpHS94F8mdpiYjcp2GostDKXGe/MKC1r7xty7wFxUIY+1s4B9okg
	 tQeRqofcYsSDIrEINExUSVrGVKsbw3ccsg6fKepfbMl9k67qFU7Jq4EWgy/ZZ4Dampf1V
	 PYQLo4hjfu7689cZW4S766Fm/nOK5N7A0dE0zW0oHLieUB0XNbOPjjqn/Dcc7ZD6nSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cSq0z5J9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66175606A327
	for <linux-m68k@lists.linux-m68k.org>; Mon, 30 Nov 2026 07:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66175606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cSq0z5J9
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c51a14bd405so644057266b.2
        for <linux-m68k@lists.linux-m68k.org>; Sun, 29 Nov 2026 23:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025248; cv=none;
        d=google.com; s=arc-20260327;
        b=MYjXasMd+PAIkKWz+WAOJOaJEOH1ZpzM9qcBNtzXzaipNfzWTM83V/PpQ2uuW6LmNP
         dnEBlZd3kU/QhWO/WZ31WwaeE8VQ7uzQBYxGcSo4O+xrnB7eNB9mJJAenbO/BdHdWP52
         /zDZLWeFAWuy19T0T/X3WoPoOjWOheoKPwb1X84Wjt1EYpe7slZGq+L7rCxc5drtyO93
         /N8RKd0O67eef5zm1pEVsm3AsNfyBG9ggmkxEAARUBIOhuHroEatAkgsy56n+tE77MSN
         HU2e4c0VMi5X9QXbRaWDdzLtxtTIx7llwQSPJ6yPH/SPcMRZGPr1kuAZgP7YpDJNtxhm
         1sDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:mime-version:references
         :from:dkim-signature;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        fh=viF3FA1donUZapBerWNq4LxUSDmb4a3dyR6Zr7xK1IQ=;
        b=m3D3iTDbNFbGgh2LlTyhEtFDZ1auNH7mU869JczQc84CEfucVsu1SEQMFcp/TaQBXa
         ZGjnMwHZ4cZfEdZ0nHHubYv1WRi1wzBtXou+9K+gZahFa68lkBFjSHWFGMKUJVH57NRY
         7Ir2sJoc5vnqusYeJfP9D6RC8kRYCwkB6iiIpXVr4fqDBBo3RvLxJc0/xcG5IANiu4il
         r94g+3IVHWvBUxthZdPBxHZxeb8wOWsMj7uMLRalX4KX0dXOK1qHUwR6UzAep54jo1up
         bnsxDwViEHnvUzlMV5Jc1xHJtBbSysasoZYmYGRmA6ZYfrGMOXz5ONEDTSXGNJbsSY92
         L4MQ==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796025248; x=1796630048; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        b=cSq0z5J9YIZ/njJCWSI/n/CDdDFnYSb3YkQk/Tggol0uGad8/+GOBJU6R4E/yKzMPV
         lHrRcrV6rmaalUtHhDUwUUH5w5/CMV5Nuhrp3B6Q8hmf0s6MLGGghnZr8JtTZk5TB6V6
         WFhzw0X0ra6SnfszbSdx1LhFA6Ef0eW0bXDJ5ZLCRrcfAJUJe2rZbaxL2BPlC0n4diRK
         nrYx5AiNCWSBT+4rY+CWZVK5VeK5n8JyeSbiPs9lYTGuAo+OkiYKc2BvuA0h6gwUCDH4
         vB47hbP1ydC9jMkNEIvhi96EA/w2Xs6o/oiT171Zxz5j9sBckD6MjoXv3p3iS96ZPiNX
         3BLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025248; x=1796630048;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        b=aOz94xEjLNbfMrsb/x8dT2u6YJ4BM5hRjkoPv9b0qlc5w34zCrUPupfKSHFusGgCfE
         NP3rqHFwED8YcYQPIuW1536skPbIBc7Qi/wmws2vCmivKTJPGrMU8QzWgHh0qCO8JL9x
         EuDuO2uPOvXW1dE3Ig5TzgH8gtypfd0KA+RNYzhZ8+JU6hcRwr2AxweQ38u/TyhtcrJc
         +YVfv+sYOeu1vzOuAr6JyTeoK+McJqiiTXo8C3pmCx7lNCNRQck61xm9WkrCANrWM3i5
         QkZ2N7CDHlIlCGHJRO0QczN4NGOxsOwMnKa0r1RR9Ea/PjAjSa7pUBGokhHZiGZVOrmp
         3FuQ==
X-Forwarded-Encrypted: i=1; AL+hErEl4MKonJULFj/jcN62kOdd6BT32pKJtfesPSGXluy2ST6FArDViJZWp1raUPRgsUY2ym7rLjebdgPZ@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z8H9CoRhecW1PdgXLHLFgIPQTvOC8MNOMdL8v7rrqWhRmY84TH7
	DlXjuFvZtKbwSq0RN8O4lpSTakC+LR4C34DoaGDXkIti2lZt3t4m+dGlT585A5+4rt+Q7LhICNl
	xdlWhqZitkQ5roJvp6zefEVhgf2/y17K8LSwxFv9hHg==
X-Gm-Gg: AZFdTZdqU5AXf6amnR3JUzezk+uTh8TYquhntQIRBQublbAPOyj53+AABn9J8diZGw7
	6zXy63+r6HmW/g1Uv5MNYAJBeONw81bSm3MH30lC0K/gAx/OhhUK+0r0fHwT4j/TqLh4zKlzapu
	hIkKKqPq4BOPYSIE+rm4hm9Tp+p9WalViVK2xLt28NgTaqiimbVXBWEu+CswV2VxYMH5GlQnOEj
	2wu0u+6+uTKq8ttU4bLhFuGOLutfoqjPVVsJqCwMpL+2Ph6Olu5/Uwbz6mEb2LUszULRe/fd4MS
	NAj35r1CeFCd1gFGY74gVwz9wqniGbcGFprqpIquIBD5PJKTdmQCVGeUfDk3wgUZ37JNM23zZtN
	ksNfTnoyyW7OGBmbZnXsafnBKToLt5iEjQg==
X-Received: by 2002:a17:907:a805:b0:c52:1547:76ae with SMTP id
 a640c23a62f3a-c521547775cmr56793866b.33.1796025248385; Sun, 29 Nov 2026
 23:54:08 -0800 (PST)
Received: from 180860089026 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 07:54:07 +0000
From: adureghello@baylibre.com
References: <20261123131101.639643-1-shingekinocore@gmail.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261123131101.639643-1-shingekinocore@gmail.com>
Date: Mon, 30 Nov 2026 07:54:07 +0000
X-Gm-Features: Aa3M54qRSobt0xopZZKDEdEYQgOnBb7LwRHB71SOhTS1FwALwrmM7_CMQutbmDY
Message-ID: <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on
 ISA_A+ and ISA_C
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, 
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tzu-Ching,

it works on mcf54415/stanmrk2 board.

Tested-by: Angelo Dureghello <adureghello@baylibre.com>

With your patch
Loading Environment from SPIFlash... SF: Detected is25lp128 with page
size 256 Bytes, erase size 4 KiB, total 16 MiB
OK
In:    uart@fc060000
Out:   uart@fc060000
Err:   uart@fc060000
Hit any key to stop autoboot: 0
3117512 bytes read in 528 ms (5.6 MiB/s)
789901 bytes read in 140 ms (5.4 MiB/s)
## Booting kernel from Legacy Image at 42000000 ...
   Image Name:   mainline kernel
   Created:      2026-11-30   7:36:30 UTC
   Image Type:   M68K Linux Kernel Image (uncompressed)
   Data Size:    3117448 Bytes = 3 MiB
   Load Address: 40001000
   Entry Point:  40001000
   Verifying Checksum ... OK


Without the patch
Loading Environment from SPIFlash... SF: Detected is25lp128 with page
size 256 Bytes, erase size 4 KiB, total 16 MiB
OK
In:    uart@fc060000
Out:   uart@fc060000
Err:   uart@fc060000
Hit any key to stop autoboot: 0
3125704 bytes read in 530 ms (5.6 MiB/s)
789901 bytes read in 140 ms (5.4 MiB/s)
## Booting kernel from Legacy Image at 42000000 ...
   Image Name:   mainline kernel
   Created:      2026-11-30   7:38:38 UTC
   Image Type:   M68K Linux Kernel Image (uncompressed)
   Data Size:    3125640 Bytes = 3 MiB
   Load Address: 40001000
   Entry Point:  40001000
   Verifying Checksum ... OK

@Greg:

i am currently working on:
- dma global pool on mcf54415 + MMU, right now seems working,
- edma and dspi changes to be tested depending on global pool.

Working all over your last readX/writeX changes (including your edma
and dspi changes).
So got some patches ready, but still have the dspi tx timeout issue
to solve.

Regards,
angelo

On Mon, Nov 23, 2026 at 09:11:01PM +0800, Tzu-Ching Yang wrote:
> Let fls() and __fls() use the ff1 instruction on ColdFire ISA_A+ and
> ISA_C cores instead of the generic binary search in C, as __ffs() and
> ffs() already do. GCC emits ff1 for __builtin_clz() on exactly the cores
> for which it defines __mcfisaaplus__ or __mcfisac__, the macros that
> already select the ff1 versions of __ffs() and ffs(), so no new
> condition is needed. Commit a6260ef84103 ("m68knommu: add ffs and __ffs
> plattform which support ISA A+ or ISA C") added the ff1 versions of
> __ffs() and ffs() in 2008 and kept the generic fls(); the generic
> __fls() followed in 2009.
>
> Use the asm-generic builtin versions of fls() and __fls() when
> __mcfisaaplus__ or __mcfisac__ is defined, and keep the generic C
> versions for ISA_A, ISA_B and 68000. The bitrev/ff1 asm of __ffs() and
> ffs() stays, as this asm is shorter than the code GCC generates for
> the builtin versions of __ffs() and ffs().
>
> With GCC 12 to 16, fls() shrinks from 28 instructions to 8 or 9 and
> __fls() from 24 to 6. With GCC 8 to 16, the functions of each ISA_A+ or
> ISA_C defconfig kernel shrink in total by at least 8676 and at most
> 13266 bytes (scripts/bloat-o-meter -t), depending on the defconfig and
> the compiler. In lib/find_bit.c, only _find_last_bit() changes, from 55
> to 35 instructions for m5208evb with GCC 16.
>
> fls(0) still returns 0, and __fls() still returns unsigned int.
> __fls(0), which is undefined, now returns ~0 instead of 0. For other
> CPUs, the preprocessed source changes only in its line numbers.
>
> Suggested-by: Arnd Bergmann <arnd@arndb.de>
> Link: https://lore.kernel.org/all/dbb44e92-0bc5-449d-9e43-1f93362aa6c3@app.fastmail.com/
> Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
> ---
> I have no ColdFire hardware. On QEMU mcf5208evb (ISA_A+), the ffs and
> bitops KUnit tests pass before and after with GCC 8.3 to 16.2. In
> find_bit_benchmark on that machine, with the bitmaps drawn from a fixed
> seed so that the kernels before and after use the same bitmaps, and the
> executed instructions counted by a TCG plugin, find_last_bit goes from
> 52.3 to 38.3 instructions per iteration on the random bitmap with GCC
> 16, and bitmap_find_next_zero_area_off, which calls find_last_bit(),
> from 3302 to 2864; the tests of the other helpers do not change. The
> ISA_C kernels were only built, as QEMU has no ISA_C machine.
>
> Under QEMU user mode, with the kernel's flags for -mcpu=5208, 532x and
> 54455 and each GCC at -O2 and -Os, old and new fls(), __fls() and
> fls64() agree on all 2^32 inputs (fls64() in either 32-bit half)
> except the undefined __fls(0).
>
> The seven ISA_A+ and ISA_C defconfigs (m5208evb, m5235evb, m5275evb,
> m5282evb, m5329evb, m54418evb and stmark2) were built with GCC 8.3 to
> 16.2 before and after, with the same .config before and after. A W=1
> build of these seven and of twenty other ColdFire and m68k defconfigs,
> each with at least GCC 8.3, 12.5 and 16.2, has no new warning.
>
> The new out-of-line fls() for m5208evb with GCC 16.2:
>
> 	movel %sp@(4),%d0
> 	tstl %d0
> 	beqs 1f
> 	movel %d0,%d1
> 	ff1 %d1
> 	moveq #32,%d0
> 	subl %d1,%d0
> 1:	rts
>
> Against v7.4-rc1; also applies to the m68knommu and m68k for-next
> branches and to next-20261113.
>
>  arch/m68k/include/asm/bitops.h | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
> index e9639e48c6c3c..81923a9fa4494 100644
> --- a/arch/m68k/include/asm/bitops.h
> +++ b/arch/m68k/include/asm/bitops.h
> @@ -506,13 +506,14 @@ static inline __attribute_const__ int ffs(int x)
>  	return __ffs(x) + 1;
>  }
>
> +#include <asm-generic/bitops/builtin-fls.h>
> +#include <asm-generic/bitops/builtin-__fls.h>
>  #else
>  #include <asm-generic/bitops/ffs.h>
>  #include <asm-generic/bitops/__ffs.h>
> -#endif
> -
>  #include <asm-generic/bitops/fls.h>
>  #include <asm-generic/bitops/__fls.h>
> +#endif
>
>  #else
>
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> --
> 2.34.1
>
