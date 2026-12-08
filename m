Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734842;
	b=e3+0/ItOnoidroSRQqIsfnHEos5mrw2tgMrcnSSbv3N3qFmjF16Vt+OaWFjtNUppH003
	 1lNmUWGqXIYRSEpmcRqKH8BpB1EGI4AIcB902cf88LddTBbx7ARMSVvAfgfREmy8OtIOQ
	 ecmFEo3DCzqW4ToC6mCtAiCq0HPRonr2V4qFVKUO6NbJnP0sFmIJ75hSdbu6nK3JWT/Fm
	 zLtltcIv1/xJGJND1H89VuMw/o9Uoei1OTnu+iqhdf/GfdfE6dmucQ1Tj6zPijBDoXylC
	 DVWU6j5n02ZZi5jJDqaruP7VcRh3GxTw/FnB5zm5nFJlEPAqq60EY5acJxbP5LpIrBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
	b=XB+l/gSWWpMyPPiyLfvRtOXMqLBHJ1FFu9RVnD5FFotzcxwO8Jn8oazXh8vwFI2Gv2aM
	 u6Pl+AOkNXv5RTo+BKd11quNNfD8mV/TFmF33K2lVC7Kmv/mbnprK8quf1D+U7aTGyHZY
	 rhKYm6g3/taAT+eg96hDxyEDJxoIblCtapbmNvp4b1YJiRA6NOsDEKkAcDF077mCDc3Q0
	 WPHKY5z2FujdzuWhoIOybl2ycIMo12tPoaYP0XlFSXaAYINWok3CevI4nVdjph8+YFlgq
	 BKCFafbhKDpMC415k2gshEYx7H7gQ8+Eqd/hADOiv3C/yWc870h18KpGshDyl8Lh0Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=hCckXCbA;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD5C606A32D
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 13:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD5C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=hCckXCbA
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb61185057so25813195e9.1
        for <linux-m68k@lists.linux-m68k.org>; Tue, 08 Dec 2026 05:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796734840; x=1797339640; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=hCckXCbAiINxMi07uBSIUC3FEgNfYFasfvX9yeFrfCh51tsJmuE9YFEme/dnvO7N+3
         UxsxkzJ1lKEn3N611jP+aFFWF/nbEVXC2erEGMWvCiQBXUlAyamWmfMoE4gDqKtBw67N
         8q6P8jW+9wht9piSwzvL3UcdHUleapdZj9P0dSEzJ2sxrwSyBeIdUj8xiJmSxClK6yrB
         9tuKRIzkYdZU/fhxOCmZnKPJHioobByTTQkNKxf0Tgh8ZW5Jf/Ufp5QMV+cVhOWQ/JHv
         HLQj9c21mp9Zu8HbehDgInba0MROtwfO4IY03rm4d9FzQzFYn3yFjx4CcxLFsJkceJVZ
         fkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734840; x=1797339640;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=n71hNn6xwoHWOUMRZuUOsBiguw1VV3fzrwqvOHQKxj8DqvZzSVbhZFgNNjAyubobn6
         5ZzOaWp2VT38scO31rwUV+uL+bG04G7hDiV9/SnszWW3GpFh7CWy8z5h+nLSANvMre/m
         W3FeItwHVOiWsOxsjQW2n/8pzEieg3mSEVCGi/BnslFAa9AO2dElxRLsISERTAJdNL0j
         xw7z22FtLt21RSz6ufR0UQOP5WPZLJ2Z46JetIIdoqdEvBNF9aTX70OH1IFmKsR6hNXb
         Q4cXDQSrHipPym50eH/oRyRWjlMf0CuIqKTn4KXnOWgZSA2/9p+44GAQ6tp0QMNZ5LZL
         h3Kg==
X-Forwarded-Encrypted: i=1; AL+hErErE1ejosDl614joSw/5Re6zdbS487lx5hu8KG1RJ9Up5pZgDWa6vtk8/W0uXNNnMNoep6Y3lqroOHL@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z9vmSyFhO7YIEkFvDuaWA+rEtBtGYxCvSPJ+HSiHH3EG81HqRvZ
	04e1uamfedh1ztm3xpWVH5Y/EnXdrbIXh6gzXN8V52MwFJ87lwZ37Tc9qkGYtVPQyaE=
X-Gm-Gg: AZFdTZeovaCrBGCOghZC2RVGiBAF5ENnF1fEF3NNe1zhg7/NH0GZWVJHcdqfe3G3FPO
	BWN7u5roHt/6R4LmPF5UUsHsnGcqxB/S1S7lSiiNDezHYfBbycZTgUP8Tz3cY7MGmCEtCe1/dvW
	bhL6jiuXrjlMxrSGxm+zmgtLdSx7kyjTjwG0Vnya0+jDb2Y7kaw/uRtCJMDvQZ4lrNvbXdqxUN2
	38fR5GUeTOq7CHrzdi6lbyZabKiesuLjPKGV6IzPiPkxDkdZcedB1Fkzq5V4hplXjGqGAKG1JSy
	eJcaaXXsfnLkkFa1Q8SihYne0ae6mLJMXcX7/hgwcW+KNIWYYDMn1KgLQ35BOFShLD1OYUrPwmB
	gIbWVCzsL94qfuSnbiOiZL1tQUWcMvOTf18GO72+AOCoTq6yKQfP/GCxUKQzLPP96E4LFIDh0iB
	Uf1GXTRRe1gOa9l7VaHZm09xIOa78ORYSO+9HyR7aQsUqdHGwE8ixZ/dlVkVLBbLeGhuOGgZ1Xy
	hVgr5uWAM3iT95dAgJyrldKVvrwpE40aQCmwMYiKvl6x+4oKBBK3W0OEKZ52NZP2TKQATHix5XJ
	XH6+1C0hVNTMazrABoAK1kVJV9p9JkU4ZqDXsxxu9sQRP/SBVpyIa5xE0OrAX3pVxQpqYqCIXS5
	ZsXnpkvZEfA==
X-Received: by 2002:a05:600c:4595:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bbeb8795damr269314235e9.9.1796734838904;
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71330875e9.13.2026.12.08.05.00.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Message-ID: <92159c20-baf7-4a07-9f23-4e7835cc7edb@suse.com>
Date: Tue, 8 Dec 2026 14:00:37 +0100
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 3/7] modpost: cache section relocation mismatch state
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 9:27 PM, Lorenzo Stoakes (ARM) wrote:
> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index 75374c64b8cc..b23b2bd727a8 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c
> @@ -886,6 +886,10 @@ static const struct sectioncheck sectioncheck[] = {
>  }
>  };
>  
> +#define NR_SECTION_CHECKS	ARRAY_SIZE(sectioncheck)
> +/* A source section's class is the set of sectioncheck[] entries matching it. */
> +#define SECTION_CHECK_CLASSES	(1U << NR_SECTION_CHECKS)
> +
>  static const struct sectioncheck *section_mismatch(
>  		const char *fromsec, const char *tosec)
>  {
> [...]
> @@ -1155,12 +1159,79 @@ static void check_export_symbol(struct module *mod, struct elf_info *elf,
>  			 name);
>  }
>  
> +/* Which sectioncheck[] entries apply to a source section decides the result. */
> +static unsigned int section_check_mask(const char *fromsec)
> +{
> +	unsigned int mask = 0;
> +	int i;
> +
> +	for (i = 0; i < NR_SECTION_CHECKS; i++) {
> +		if (match(fromsec, sectioncheck[i].fromsec))
> +			mask |= 1U << i;
> +	}
> +
> +	return mask;
> +}
> +
> +static void init_mismatch_caches(struct elf_info *elf)
> +{
> +	elf->mismatch_caches = xcalloc(SECTION_CHECK_CLASSES * elf->num_sections,
> +				       sizeof(*elf->mismatch_caches));

Doesn't mismatch_caches end up rather sparse? The entries in
sectioncheck have disjoint fromsec selectors, so most of the entries in
mismatch_caches never get used.

section_mismatch() currently iterates over all entries in sectioncheck
until it finds the first problem, but it could also be changed to stop
at the first fromsec match.

> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..98c06e78db38 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -160,6 +160,17 @@ struct elf_info {
>  	Elf32_Word   *symtab_shndx_stop;
>  
>  	struct symsearch *symsearch;
> +
> +	/*
> +	 * Section mismatch caches, one per class of source section (the
> +	 * sectioncheck[] entries matching it), indexed by destination section:
> +	 *   0 - uncached.
> +	 *  -1 - no mismatch.
> +	 *  >0 - mismatch index + 1.
> +	 * mismatch_cache is the one for the section being checked.
> +	 */
> +	int *mismatch_caches;
> +	int *mismatch_cache;

mismatch_cache(s) could be declared as 'char *' to reduce their memory
usage. Potentially, this could be reduced to 2 bits per tosec by taking
advantage of the fact that the mismatch index is already encoded in the
row selected from mismatch_caches.

-- 
Thanks,
Petr
