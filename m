Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843426;
	b=w0/vTq0DrWwzs8rJ44aa8YtAU2lCefAQZ+u1hCY1G13+kPCcYNnO4Qdg3jsuYMd/ifCy
	 AQcfgpMRaUmtpAaTkGWev5oWRYFmrqo9z1a+/ECj0YlKuqzDbOwzyg+tJQosU6P6yVV/W
	 8bsYwyJciZqExN0kIroORQ6r+A8R3O4c86+C8YZ8s4C5MeOps5OlxXgNjZyabAE+FTPIn
	 SxnfhJzKtjCRfQODUD3zEesFyvTNH7qFSYYBOP3YYKe9u5ckpJ8oPOOhmeyAqdDm6NjY/
	 Bz1qOnUq1Snvqi5v1jmTwO9V8GmtQY4z8avtEqrDRY0bORVjrjbK90wgJzlETRqi+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2so056GdTe2VTX107BCGKOhwo0+OmSbUWwZkf+iksGg=;
	b=MIKs8p0uRUkXYkZbuNlCzPvGGNslQt18vB7LaDIL/77fDxk4KjCHX8u+xScoOIZimnqP
	 L5XwUCFy3jLXvnloQD/JtIcwpoX33t+aPfhq6czYOovU+9Iy0gVTqDn8swFOxGS22MbnN
	 us0ByY8Gtz0jREzSsmb71IGILQ3bFOKZH0M3pDpNrqQvZg7VNz/bGRZiKkBUcJMgZ6ZM6
	 +DNN+Z2NZPIkRsKtaRocIh2hmgYRX0wEh3mQufP5AHbGsxhonInsciGdwwZp0JXTRZsjK
	 HIe9wXewMgFsiaMx9h42tgahOJ3bkIwpJiVZ7hzXzHsMLMbYM22thL/TA5zkL/C2ueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP6fAkoH;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B029A606A330
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 19:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B029A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP6fAkoH
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e07f81c279so924302b3a.1
        for <linux-m68k@lists.linux-m68k.org>; Wed, 09 Dec 2026 11:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843425; x=1797448225; darn=lists.linux-m68k.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2so056GdTe2VTX107BCGKOhwo0+OmSbUWwZkf+iksGg=;
        b=EP6fAkoHOiXx6SXmxmma9KzoZ0sQ1IOP+V6ZwSijGWRQqHvWbvujR67YtGEZVYqAfV
         hSyONxFwSSp0V64RQgAdFQG4s26c+7gJOrnmNUXIQQn2eRC1Xl9ZPWojrnz0JQp0NNLR
         MRNWc82JWTppl4qQzijfFQsIeMcbhJZTsJcWpK7QqfnrylR3W2xKNTUDqscx7+94cjk6
         owcwtFe54PwgCg92ts1Mkg82chRijv4keeTdMMZMFjoZWvJmaGjcSDtML2z28rUDWLyT
         1hsTVHWOSJX1dnaUN7hkcH64dtCpKPu8eF1DWAXmpCFm+Jqo2OjTr043Z6s/vX4ByoUI
         0BFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843425; x=1797448225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2so056GdTe2VTX107BCGKOhwo0+OmSbUWwZkf+iksGg=;
        b=CPDjuPTd6Zl4t91EzK/D1GEaQWPEzVZM7O2VRxjo6R2Ez3S8I7K5ZDlSbpIwCfBtDA
         6NwB2GSB7IRfYgDbx0wkm3l1waCpFwnoUqUDAH6soPVOFaZx0rVBdHNuR/8HCq53Q7Te
         dxTEmjs/UKZ5whZ9GuLXW49weALvVdTIONJy7ZpmQbhy29FDgJwudGX/iKeFFtTPPpHy
         QJGf4BEvx0z71D+UJxFN9UQ/JHJ60R3B5Q9VNvU6xA52XJLPxaBIGOvBtAXS0absdm+1
         KBBbHQP33yrNL6Lf4tS6ywgriDmSGFSmAyKy3fTx/y320o61SP9dYrxbAPeVWqydpmC1
         mFtg==
X-Forwarded-Encrypted: i=1; AL+hErGZdEg+wC6oTo2/rrhHrcwwE9e1Z/QTt68Dj/R9cfqsDat4BP0LhnJVxIwRTOTIXiFhQZKY67X5NEuE@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGFPjKrcTh/UcBkmJxMm2djlmqgrPQ+E2wpvsOppuEdZse05ox0
	x2pLQYj97RcFGv2Vz9YXXLIaBG7yje+iSjA1ucgjQBDiAX/hOqmup5tP
X-Gm-Gg: AZFdTZcKnt8cXjYA3l7yBKuuxSTumurlOttlQuG9/whGZS5YEjN2kXpcEPv32sonR/e
	YaKkXY1kHfWLERKcmqKWSoR5y3Omh/LaEFxrBDmHWJ/b5hFEuj6pP113wopjb4rQ4/C8QouMgDg
	dhHbvkVOpr5gVs0fpQvx7i0IDXo2oibFbxvzM+xAtJ13gVcl23uf0ZRMnBj9QPskOo+UVVkpy44
	YjyRqAKkXyWR/BVka2Cbug0oAJtZ3FmyHLxkqpgk3SVytX2JMnt62JGZfOJUNO1ge7GfW86dmc5
	aAS2xsgb1HuTLQSQo91W+xoV3TzFKsOMF8njRdgC7WTCNYRhXX9sVa0Omh5re+svbWQbuHSg7Pc
	sYvwZkAou+NGhFyM5Zre7d3UHxC0AMni3Q6JzuDsmcOQPiM79Z6MRT7VkKEw9MxFA9egYoiAZZi
	irsg5fb8EPYjwzPPHWarHKOmhSvWqnSal5HtxO2LdYcaTSvkP0/7Jvc8d51fNFqAyKYsxXxH0u1
	2bFuQcNatd4zHgrN6uDaTZtHd032CvuB9yo/zg0/vw+MvhMar4Z4FSEOUyHeeJaTUp/l2KNzTXh
	MY+3eMlRJvx71xIJc8njfNwx6d/q7g==
X-Received: by 2002:a05:6a00:140d:b0:878:34d7:697b with SMTP id d2e1a72fcca58-8e5000aa19fmr4032973b3a.41.1796843424803;
        Wed, 09 Dec 2026 11:10:24 -0800 (PST)
Received: from google.com ([118.150.148.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e653220303sm399662b3a.17.2026.12.09.11.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:10:24 -0800 (PST)
Date: Thu, 10 Dec 2026 03:10:20 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Thorsten Blum <blum@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Philip Blundell <philb@gnu.org>, Joshua Thompson <funaho@jurai.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Michael Schmitz <schmitzmic@gmail.com>,
	Miro Kropacek <miro.kropacek@gmail.com>,
	linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 1/2] m68k: Return bool from *_parse_bootinfo()
Message-ID: <axmnnKi7p5eu897f@google.com>
References: <20261207133100.360566-3-blum@kernel.org>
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
In-Reply-To: <20261207133100.360566-3-blum@kernel.org>

Hi Thorsten,

On Mon, Dec 07, 2026 at 02:30:47PM +0100, Thorsten Blum wrote:
> Change the return type of the machine-specific bootinfo parsers from int
> to bool and update the local "unknown" variables accordingly.
> 
> Also simplify the VME parsers and remove redundant extern keywords from
> the bootinfo parser declarations.
> 
> No functional change.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Thanks for the cleanup.

One thing that feels a bit off to me is keeping the inverted meaning
after switching to bool.

With int, returning 0 for handled and non zero for unknown is fine,
since that matches the usual error code style. With bool though,
returning true for unknown and false for handled feels backwards.
For example, q40_parse_bootinfo() returning true looks like it accepts
everything at first glance, and the VME parsers end up using negated
checks.

Would it make more sense to flip the return value so true means the tag
was handled, or just leave the return type as int?

Other than that, the conversion itself looks right

Regards,
Kuan-Wei

> ---
>  arch/m68k/amiga/config.c       |  6 +++---
>  arch/m68k/apollo/config.c      |  6 +++---
>  arch/m68k/atari/config.c       |  6 +++---
>  arch/m68k/bvme6000/config.c    |  7 ++-----
>  arch/m68k/hp300/config.c       |  6 +++---
>  arch/m68k/include/asm/config.h | 22 ++++++++++++----------
>  arch/m68k/kernel/setup_mm.c    |  4 ++--
>  arch/m68k/mac/config.c         |  6 +++---
>  arch/m68k/mvme147/config.c     |  7 ++-----
>  arch/m68k/mvme16x/config.c     |  7 ++-----
>  arch/m68k/q40/config.c         |  4 ++--
>  arch/m68k/virt/config.c        |  6 +++---
>  12 files changed, 40 insertions(+), 47 deletions(-)
> 
> diff --git a/arch/m68k/amiga/config.c b/arch/m68k/amiga/config.c
> index 6e89e7f7e98b..41132bd23ff3 100644
> --- a/arch/m68k/amiga/config.c
> +++ b/arch/m68k/amiga/config.c
> @@ -138,9 +138,9 @@ static struct resource ram_resource[NUM_MEMINFO];
>       *  Parse an Amiga-specific record in the bootinfo
>       */
>  
> -int __init amiga_parse_bootinfo(const struct bi_record *record)
> +bool __init amiga_parse_bootinfo(const struct bi_record *record)
>  {
> -	int unknown = 0;
> +	bool unknown = false;
>  	const void *data = record->data;
>  
>  	switch (be16_to_cpu(record->tag)) {
> @@ -197,7 +197,7 @@ int __init amiga_parse_bootinfo(const struct bi_record *record)
>  		break;
>  
>  	default:
> -		unknown = 1;
> +		unknown = true;
>  	}
>  	return unknown;
>  }
> diff --git a/arch/m68k/apollo/config.c b/arch/m68k/apollo/config.c
> index e324c5f671de..dae7aed4bf2c 100644
> --- a/arch/m68k/apollo/config.c
> +++ b/arch/m68k/apollo/config.c
> @@ -42,9 +42,9 @@ static const char *apollo_models[] = {
>  	[APOLLO_DN4500-APOLLO_DN3000] = "DN4500 (Roadrunner)"
>  };
>  
> -int __init apollo_parse_bootinfo(const struct bi_record *record)
> +bool __init apollo_parse_bootinfo(const struct bi_record *record)
>  {
> -	int unknown = 0;
> +	bool unknown = false;
>  	const void *data = record->data;
>  
>  	switch (be16_to_cpu(record->tag)) {
> @@ -53,7 +53,7 @@ int __init apollo_parse_bootinfo(const struct bi_record *record)
>  		break;
>  
>  	default:
> -		 unknown=1;
> +		unknown = true;
>  	}
>  
>  	return unknown;
> diff --git a/arch/m68k/atari/config.c b/arch/m68k/atari/config.c
> index bdafc86241b7..3928dda1b13c 100644
> --- a/arch/m68k/atari/config.c
> +++ b/arch/m68k/atari/config.c
> @@ -118,9 +118,9 @@ static int __init scc_test(volatile char *ctla)
>       *  Parse an Atari-specific record in the bootinfo
>       */
>  
> -int __init atari_parse_bootinfo(const struct bi_record *record)
> +bool __init atari_parse_bootinfo(const struct bi_record *record)
>  {
> -	int unknown = 0;
> +	bool unknown = false;
>  	const void *data = record->data;
>  
>  	switch (be16_to_cpu(record->tag)) {
> @@ -131,7 +131,7 @@ int __init atari_parse_bootinfo(const struct bi_record *record)
>  		atari_mch_type = be32_to_cpup(data);
>  		break;
>  	default:
> -		unknown = 1;
> +		unknown = true;
>  		break;
>  	}
>  	return unknown;
> diff --git a/arch/m68k/bvme6000/config.c b/arch/m68k/bvme6000/config.c
> index 8a2ee69a09f6..0aa920bf3a72 100644
> --- a/arch/m68k/bvme6000/config.c
> +++ b/arch/m68k/bvme6000/config.c
> @@ -41,12 +41,9 @@ extern void bvme6000_reset (void);
>  void bvme6000_set_vectors (void);
>  
>  
> -int __init bvme6000_parse_bootinfo(const struct bi_record *bi)
> +bool __init bvme6000_parse_bootinfo(const struct bi_record *bi)
>  {
> -	if (be16_to_cpu(bi->tag) == BI_VME_TYPE)
> -		return 0;
> -	else
> -		return 1;
> +	return be16_to_cpu(bi->tag) != BI_VME_TYPE;
>  }
>  
>  void bvme6000_reset(void)
> diff --git a/arch/m68k/hp300/config.c b/arch/m68k/hp300/config.c
> index 1a2739852351..49077046c278 100644
> --- a/arch/m68k/hp300/config.c
> +++ b/arch/m68k/hp300/config.c
> @@ -69,9 +69,9 @@ static char hp300_model_name[13] = "HP9000/";
>  
>  extern void hp300_reset(void);
>  
> -int __init hp300_parse_bootinfo(const struct bi_record *record)
> +bool __init hp300_parse_bootinfo(const struct bi_record *record)
>  {
> -	int unknown = 0;
> +	bool unknown = false;
>  	const void *data = record->data;
>  
>  	switch (be16_to_cpu(record->tag)) {
> @@ -88,7 +88,7 @@ int __init hp300_parse_bootinfo(const struct bi_record *record)
>  		break;
>  
>  	default:
> -		unknown = 1;
> +		unknown = true;
>  	}
>  
>  	return unknown;
> diff --git a/arch/m68k/include/asm/config.h b/arch/m68k/include/asm/config.h
> index 9bb888ab5009..9296cdc3b1de 100644
> --- a/arch/m68k/include/asm/config.h
> +++ b/arch/m68k/include/asm/config.h
> @@ -8,16 +8,18 @@
>  #ifndef _M68K_CONFIG_H
>  #define _M68K_CONFIG_H
>  
> -extern int amiga_parse_bootinfo(const struct bi_record *record);
> -extern int apollo_parse_bootinfo(const struct bi_record *record);
> -extern int atari_parse_bootinfo(const struct bi_record *record);
> -extern int bvme6000_parse_bootinfo(const struct bi_record *record);
> -extern int hp300_parse_bootinfo(const struct bi_record *record);
> -extern int mac_parse_bootinfo(const struct bi_record *record);
> -extern int mvme147_parse_bootinfo(const struct bi_record *record);
> -extern int mvme16x_parse_bootinfo(const struct bi_record *record);
> -extern int q40_parse_bootinfo(const struct bi_record *record);
> -extern int virt_parse_bootinfo(const struct bi_record *record);
> +#include <linux/types.h>
> +
> +bool amiga_parse_bootinfo(const struct bi_record *record);
> +bool apollo_parse_bootinfo(const struct bi_record *record);
> +bool atari_parse_bootinfo(const struct bi_record *record);
> +bool bvme6000_parse_bootinfo(const struct bi_record *record);
> +bool hp300_parse_bootinfo(const struct bi_record *record);
> +bool mac_parse_bootinfo(const struct bi_record *record);
> +bool mvme147_parse_bootinfo(const struct bi_record *record);
> +bool mvme16x_parse_bootinfo(const struct bi_record *record);
> +bool q40_parse_bootinfo(const struct bi_record *record);
> +bool virt_parse_bootinfo(const struct bi_record *record);
>  
>  extern void config_amiga(void);
>  extern void config_apollo(void);
> diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
> index c7e8de0d34bb..e6cfa6554e3c 100644
> --- a/arch/m68k/kernel/setup_mm.c
> +++ b/arch/m68k/kernel/setup_mm.c
> @@ -113,7 +113,7 @@ static void __init m68k_parse_bootinfo(const struct bi_record *record)
>  	uint16_t tag;
>  
>  	while ((tag = be16_to_cpu(record->tag)) != BI_LAST) {
> -		int unknown = 0;
> +		bool unknown = false;
>  		const void *data = record->data;
>  		uint16_t size = be16_to_cpu(record->size);
>  
> @@ -183,7 +183,7 @@ static void __init m68k_parse_bootinfo(const struct bi_record *record)
>  			else if (MACH_IS_VIRT)
>  				unknown = virt_parse_bootinfo(record);
>  			else
> -				unknown = 1;
> +				unknown = true;
>  		}
>  		if (unknown)
>  			pr_warn("%s: unknown tag 0x%04x ignored\n", __func__,
> diff --git a/arch/m68k/mac/config.c b/arch/m68k/mac/config.c
> index b745cf20a71f..5cc1115eaa12 100644
> --- a/arch/m68k/mac/config.c
> +++ b/arch/m68k/mac/config.c
> @@ -69,9 +69,9 @@ static void __init mac_sched_init(void)
>   * Parse a Macintosh-specific record in the bootinfo
>   */
>  
> -int __init mac_parse_bootinfo(const struct bi_record *record)
> +bool __init mac_parse_bootinfo(const struct bi_record *record)
>  {
> -	int unknown = 0;
> +	bool unknown = false;
>  	const void *data = record->data;
>  
>  	switch (be16_to_cpu(record->tag)) {
> @@ -114,7 +114,7 @@ int __init mac_parse_bootinfo(const struct bi_record *record)
>  		mac_bi_data.rombase = be32_to_cpup(data);
>  		break;
>  	default:
> -		unknown = 1;
> +		unknown = true;
>  		break;
>  	}
>  	return unknown;
> diff --git a/arch/m68k/mvme147/config.c b/arch/m68k/mvme147/config.c
> index 3054d3857efa..e30faaae7a52 100644
> --- a/arch/m68k/mvme147/config.c
> +++ b/arch/m68k/mvme147/config.c
> @@ -40,13 +40,10 @@ static void __init mvme147_sched_init(void);
>  extern void mvme147_reset (void);
>  
>  
> -int __init mvme147_parse_bootinfo(const struct bi_record *bi)
> +bool __init mvme147_parse_bootinfo(const struct bi_record *bi)
>  {
>  	uint16_t tag = be16_to_cpu(bi->tag);
> -	if (tag == BI_VME_TYPE || tag == BI_VME_BRDINFO)
> -		return 0;
> -	else
> -		return 1;
> +	return tag != BI_VME_TYPE && tag != BI_VME_BRDINFO;
>  }
>  
>  void mvme147_reset(void)
> diff --git a/arch/m68k/mvme16x/config.c b/arch/m68k/mvme16x/config.c
> index 99768fe8da73..c7dcdb5dbd66 100644
> --- a/arch/m68k/mvme16x/config.c
> +++ b/arch/m68k/mvme16x/config.c
> @@ -48,13 +48,10 @@ unsigned short mvme16x_config;
>  EXPORT_SYMBOL(mvme16x_config);
>  
>  
> -int __init mvme16x_parse_bootinfo(const struct bi_record *bi)
> +bool __init mvme16x_parse_bootinfo(const struct bi_record *bi)
>  {
>  	uint16_t tag = be16_to_cpu(bi->tag);
> -	if (tag == BI_VME_TYPE || tag == BI_VME_BRDINFO)
> -		return 0;
> -	else
> -		return 1;
> +	return tag != BI_VME_TYPE && tag != BI_VME_BRDINFO;
>  }
>  
>  void mvme16x_reset(void)
> diff --git a/arch/m68k/q40/config.c b/arch/m68k/q40/config.c
> index ed59a742baae..6377819691ab 100644
> --- a/arch/m68k/q40/config.c
> +++ b/arch/m68k/q40/config.c
> @@ -165,9 +165,9 @@ void __init config_q40(void)
>  }
>  
>  
> -int __init q40_parse_bootinfo(const struct bi_record *rec)
> +bool __init q40_parse_bootinfo(const struct bi_record *rec)
>  {
> -	return 1;
> +	return true;
>  }
>  
>  /*
> diff --git a/arch/m68k/virt/config.c b/arch/m68k/virt/config.c
> index b338e2a8da6a..cdb3558acee3 100644
> --- a/arch/m68k/virt/config.c
> +++ b/arch/m68k/virt/config.c
> @@ -30,9 +30,9 @@ static void virt_reset(void)
>   * Parse a virtual-m68k-specific record in the bootinfo
>   */
>  
> -int __init virt_parse_bootinfo(const struct bi_record *record)
> +bool __init virt_parse_bootinfo(const struct bi_record *record)
>  {
> -	int unknown = 0;
> +	bool unknown = false;
>  	const void *data = record->data;
>  
>  	switch (be16_to_cpu(record->tag)) {
> @@ -65,7 +65,7 @@ int __init virt_parse_bootinfo(const struct bi_record *record)
>  		virt_bi_data.virtio.irq = be32_to_cpup(data);
>  		break;
>  	default:
> -		unknown = 1;
> +		unknown = true;
>  		break;
>  	}
>  	return unknown;
