Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128951;
	b=2YiuGsTXYpEtwESptKvsen2k37OTwFn9HnSkPQK1/19O/maPBhMTeAsvxEdQkh1HYEPi
	 kyTeI3744+WZ94PmI6Mix9o17DWSnkb/aaagq0OlbFgpONOJ6EQzyQecwAJI7BGiu5kT7
	 wSflvMtonh2yTd33ID2TP4FSuYMacqcHCdx8x82FLrBgczbl0QHgBTbrNCBq8wLrYB3+2
	 i6DQjcptQrj2Zm6xwxRCQzjsJbM8xMGrKxsSUaILjty55diRhf/X4T+NR0PggmkNDCSWO
	 n3osYDRo7VBF/JtmFuBVRskGnwVSztN8vbVM7SNDDecEIdM1iHOYFWlrq4Hv2wzcDAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HLzvY4eKpg0p84LSdGfVmJHvTUbevsr3Fczv75t8eVI=;
	b=1iBhpfi/aI1SgDnnaXYebdW889A0aQ86+2D+8vzEk2O01Mbkz90H5QsNdHnON28k3Xxm
	 LZVVm+IV5vta1Ryvbky1sOIbq1YiU5vjaTHlFDwpY6rujOsJbd27wI8BPpZmOuAam/RL3
	 4uYvASRlvAFfK4B3UeakJUzkhrZZnBqhsm+GinSEedcENrQ3R8AU0DR+a/eEsU715g4Eh
	 hU6GKq5ConWgqy7hMOmBl0HY8tDbKjNJ6TJtb8kILU4FARKo6F5Zx+I8vnn3aJru3lFZI
	 jP6Spa+jcSLoc+Z60fu/O70npilvM5nMRnomK4WgR5T6yydmK+rkVLiK38qoFRfe7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anSEmMa0;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F8E606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 24 Dec 2026 16:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F8E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anSEmMa0
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1706475b3a.1
        for <linux-m68k@lists.linux-m68k.org>; Thu, 24 Dec 2026 08:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128950; x=1798733750; darn=lists.linux-m68k.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLzvY4eKpg0p84LSdGfVmJHvTUbevsr3Fczv75t8eVI=;
        b=anSEmMa0yLGn1ghr2s6fVfcRbcWBfVQQNPcDHpuhZ/aqxj2+1zziG91RbqdOq23y5p
         ElayNQEa8QQ2S0c0OttV7++lJE0ShbFAYvyMUGtOOvDeGFeHJ+KTtZ+isZxeox9l43vh
         L292N5zDh0F+fkM3z8ED2G7xMQdoEFr9u4GTfru+9rOjnAoZLEfiqNP6F4hvlofuKmcK
         BVOSOF6qXov9JRjcqTbiptJGziE+8h/CnbEZUJxy6X+us0WmcnSG8eUDuSGi8nMhppcL
         /1zqfZUAAw+uVU218BVSTYXSAfpIevfZOembvOcURGr/Gm2AEB1fOaUHmKcTTNNVEMYP
         SRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128950; x=1798733750;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLzvY4eKpg0p84LSdGfVmJHvTUbevsr3Fczv75t8eVI=;
        b=g2QJI7qvLtKM4ZAXFgnO/MdapKRixOI1J5hHxiGSotpApk3n/dSOLnCgal1pJRaSkQ
         WjP6NSNKEycG2R3alSX+kX3pamerBV0IbaJ2yVY3ebAz9BUGX4d/Kvim1EvrGUaeTOGI
         imzXtuZq3yUvyG2ZMIMcr4RGK5326ZxP7sfIPKhi4NcUlQCKYE9BnpDJkTdD3jYJNKfz
         TERsc5pw2Xck6LbCiOh5QhsGMNQahjga5meofKdehsvrKDMdYwwlKwOUwITjtcOsrL/Z
         pnFUQIi+Qnhqy9+/ucm/aoB2mUtIeXskn/Oso19DhNhMeYiV8Cj54YWbaV36Zz2g4p3r
         Exbg==
X-Forwarded-Encrypted: i=1; AL+hErFTGEhoJ35db5LMQnEJAWRSIjwOO8Splnb61AsOXHNEOXMWfQ8BazspemuEb8XQE+w9zi9XkVVPyAlV@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uE+0snCyxSqV133cxYGPxihMS4N44n5KZiO0XpRM7v0ha/K+FS6
	KG6mcLWYnFGgGfrIcG4crFl5cL6jOVI7SD37a/jI1KB52x1ZCDimC3AI
X-Gm-Gg: AZFdTZcyJGEyok1kWHJZE+PMNxbqvDgSDDKeVh7+I5mHVa2YJzTqC2QxrnzJ85c9rQc
	B622rnpLZnEOf/19Nj5yM3MRvTewK4P54QJDEKNvyS9ZTqKs8yhFNR4KRa+EIn8ojXtZlS7O/dJ
	+jFYJBOe9NLfIec9eu7OLDV8g2Gnv1HTpEKnaTX6kd+chZV5PiETBbIAykiKmbi9rQW3HLTYcTW
	8fXg2OwWWd7yv/oE3EGHSGQJ8u/vI2EuotVJapFbpx0+kdDBVaZSOv+i2+n3MoNiac6o5gKzqdn
	aECrnSF/TSDKnM08FhsTAXlV8KdIigBRA3r6uXq2BKmDB5HmZkaLql1FQZ8ubNspHDmdKf2VG8X
	Lm1cjxIzGaAElKJekF+f1s6UYQBUt8yqs4SEBQfZ6UHn1jWrZfILlNJiWWK2tiwUivcf7SK5NsU
	X36KLENsYunYIf1SEZUJ8TaM4x5jpslmefW57B3RMSslvOTUloHX2KE19XN8dr8H+dIYaAimSxl
	Q6m+8gMxBai28hAPVoK4fj6x1ubNeuOZU2oJzoqKiXuyg+VhD8hyXNlQczefFihovLm5fV4AGfH
	xSR8z2E0SeqJo1ml/2KStClaScWuG6m1tkEB25iaGxkkBWYeCBp+5jbfYQOUSuDwcjS+yblcF/P
	u+u+MCHS7eA==
X-Received: by 2002:a17:90b:2745:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3bbbbad0dc6mr7546747a91.63.1798128950017;
        Thu, 24 Dec 2026 08:15:50 -0800 (PST)
Received: from google.com (61-230-32-152.dynamic-ip.hinet.net. [61.230.32.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm6921773a91.1.2026.12.24.08.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:15:49 -0800 (PST)
Date: Fri, 25 Dec 2026 00:15:44 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: add "memory" clobber to arch_atomic_*_return/fetch
 asm
Message-ID: <ay1FMCgoOU9QkMaX@google.com>
References: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn>

On Mon, Dec 21, 2026 at 09:30:27AM -0000, wangyang wrote:
> Under CONFIG_RMW_INSNS, the CAS loops in arch_atomic_##op##_return() and
> arch_atomic_fetch_##op() list "+m" (*v) but omit a "memory" clobber.
> Because Linux's value-returning atomic RMW APIs act as full memory
> barriers (including compiler ordering against unrelated memory accesses
> observed from interrupt handlers), add "memory" to both clobber lists,
> matching __arch_xchg() in arch/m68k/include/asm/cmpxchg.h.
> 
> Not build- or runtime-tested on m68k hardware (verified patch context
> against current mainline).

I believe maintainers expect all patches to be tested. At the very
least, they should pass build testing, and ideally, they should be run
verified in a real environment.

Regards,
Kuan-Wei

> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/arch/m68k/include/asm/atomic.h b/arch/m68k/include/asm/atomic.h
> --- a/arch/m68k/include/asm/atomic.h
> +++ b/arch/m68k/include/asm/atomic.h
> @@ -48,7 +48,8 @@
>  			"	casl %2,%1,%0\n"			\
>  			"	jne 1b"					\
>  			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
> -			: "di" (i), "2" (arch_atomic_read(v)));		\
> +			: "di" (i), "2" (arch_atomic_read(v))		\
> +			: "memory");					\
>  	return t;							\
>  }
>  
> @@ -63,7 +64,8 @@
>  			"	casl %2,%1,%0\n"			\
>  			"	jne 1b"					\
>  			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
> -			: "di" (i), "2" (arch_atomic_read(v)));		\
> +			: "di" (i), "2" (arch_atomic_read(v))		\
> +			: "memory");					\
>  	return tmp;							\
>  }
>  
> 
> 
