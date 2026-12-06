Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582470;
	b=d/pxNWdwiGWwmCkeEk5Efy1YHiquQfg5YPnC+Kv8/8YmPVoPDMr379agKLTbdsWj838x
	 7API/Ee8yD+0p2fwGL6DuXMK+87kXN7TzoK7cpJyfHq8/GHTddsp8lF61T9XXqDrNDIIK
	 g/Uf/BxCYW2EW8NcLGtBuwIqtnNvKxuzvFRCA4Q0oFAhKA6xcF8K9R9PJdZPZyfdeqezA
	 P57tUVlAiqrF6gAgNjBO9D3/DG7CDniOzVkk9JPVN+UBmwGM2MkMyUTVIHjm/U2r2myxL
	 Uq1uiVcF9U6IFV+fgxXi5spx+MFUpdjohYtsbTTKKdhHvpPC803ozzRi+1nbG0AP/Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582470;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=kpu3WKyNI6X7R//BZIv3zQUBT5OWdqSmfG/cSGB22hw=;
	b=NaD+vTqCIH9GGzc35QWqx0D2PZ0ArUD3qHQBcwmOvSn59N9bgCm+gVlZGYyWtgvQ0y0U
	 /qgo+BIFsovGWCQwskT5Z+qHR1+k9bkY1lktOAv9Nu5LbOqD1LlX4FxMy5clOXfrBGxQq
	 lgjJeokJjnPyvJTb8LcLJbBbFIk+eJsLd6Dr8jK/k1m9cc29MeMWjmOpYm5d2u4emv+ji
	 VyDazWsqRgQNaJxCRA1qMPpb/ZvA9BnKb9irrIDCkZg207ccnNdByEujGHW7RqM/G9NhW
	 6snOf7mL4/4xANwC1lbQ0Z7fcSKwxsduvh8jiC7YpDN8UVnW/cvuDT5fmNfWzCnv8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B164606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 18:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B164606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso1516288e0c.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 10:41:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582469; x=1797187269;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kpu3WKyNI6X7R//BZIv3zQUBT5OWdqSmfG/cSGB22hw=;
        b=VMAwzkWH2voLKBYanf6+NoS0kF3QkqZh8xeLcC4ahuaTBJ+mgFErxFEBy9URhHAnPv
         dgcRgm23UGZU8xsdy8R8egxNESVaSM6VWi6ftMtB4wa6udwejaTsrjDgz2JCwGZGIjiD
         C6rV5NoYrzKAlCP0z+RvT8ujqBW95KzMOBhCJHEsAHOeBzQ4O4vxKppucJ31AeL+AQoy
         VEBfJdxh1PcmI4FaUXsPDO7HeGOvnQnyKkPed/gDczJDzqg+emXTxqFgvHxA4/+57M0W
         +0KMFYtb8Y6uMEAsQ64u9wHuUv+YXEMwBfnC5aNLjz1slXVugemhENf+Y5vdDiUyW3bJ
         iVTA==
X-Forwarded-Encrypted: i=1; AL+hErExTFhQfkSRRy9AWigYMGmi7Et7QNX9Vth5YdRP4TlAc+yrx7nd+HzfuV/bFMpR7SXaHjngN062QFhF@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uFpRZd2EUT+N1QQN+JeU35lTVWm3xPL6xzFaQMShHd1QuGABJRK
	2prsZuIE3TNaaittvv/BVfod1FsIsQ3wEFagE+DbCIxxMdVZkXQ7npJeC2GX6hJ2
X-Gm-Gg: AZFdTZfGWlp8DNVNfGSiRwlDBIF0Ny9bdQEVubMG7VwaxBRBS5jdVZC+rfULPs8/XOp
	+NtiKcQ2Z5uvk8umpHMvx/xhc9kTV5I3j5fbi3bzfceWwkH4x0uTYdi1KP4r1MJGfYHnUiwgUlL
	yl669DwIPH7eouB9NF47i5d/+Hwsl18cfo1yNuxxepPoUlwyAOygT9OdKhAlNor2L5Pm8QlzcHj
	rOCBnLPeTI4yqvljvybsgyF+mIzqDI3XMsbi/iNfuGVOR0NoRUHk2W7KDQT4lm2RdKRVOrhnT4U
	SP7yaAlK6JAuq/5fE5nHNVB5cglOpkRY9rsfEl311dUCBA+cH8BgdE2Qsv/LfaICVpuhreQGSbM
	C+S7mLOyu9brWKk1h35FXo9MFzuszEGq7zZPZXlmig1K183XR3WVpZDRggvE3eu6PPiayx20sDF
	sZzMhn0AvW36/KSw7WdwnISa7yIpiiw39P1LBBjCkk7LG15kKwuYNXOFS/2LWaXAIcwx+CLXRGC
	d+IYJ+6pP4cFnTYIPv/kEebiwPPSHWRFo0HtljU+ELbJiNGsQfPXinaALEChZiVesLM2nufsDdY
	kK+7K2wVZiYbII+RbloVUY9sfYZPOnNzWBMwMtYN58RfDlKgzwknpmgGMTRHlOqutyZIym7l7RI
	P4IhXJ+5y2mo=
X-Received: by 2002:a05:6122:4d81:b0:5f0:1b49:dfb2 with SMTP id 71dfb90a1353d-5f01cfa71d9mr7923035e0c.8.1796582469084;
        Sun, 06 Dec 2026 10:41:09 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d50987dsm5221503e0c.15.2026.12.06.10.41.08
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:41:08 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7a6e560f580so1812609137.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 10:41:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9CCs2YGoM8nzEt+1aSes4dXvc2DNXQlB3Ix0rX6T69PBnUKYlVSORlCOEnZUuO7YzIdyoKWmYtyTO@lists.linux-m68k.org
X-Received: by 2002:a05:6102:4408:b0:7cc:2712:caf2 with SMTP id
 ada2fe7eead31-7daec7ed319mr7127107137.23.1796582468773; Sun, 06 Dec 2026
 10:41:08 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-fix_deadcode_elimination_for_tt_ram-v1-1-a6aa8e7cb90c@gmx.net>
In-Reply-To: <20261113-fix_deadcode_elimination_for_tt_ram-v1-1-a6aa8e7cb90c@gmx.net>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 19:40:56 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUhme0o7TAGxuyWq7=vQozAUNEsKP5gex0bJp5TtskZww@mail.gmail.com>
X-Gm-Features: Aa3M54qFdrPV6ei_nnfOp8e8vtJHhNWvvX6kTSRpvOdGhE_eqespSzLIfC7jtP0
Message-ID: <CAMuHMdUhme0o7TAGxuyWq7=vQozAUNEsKP5gex0bJp5TtskZww@mail.gmail.com>
Subject: Re: [PATCH] m68k: Preserve fixups during dead code elimination
To: czietz@gmx.net
Cc: Sam Creasey <sammy@sammy.net>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 14 Nov 2026 at 10:16, Christian Zietz via B4 Relay
<devnull+czietz.gmx.net@kernel.org> wrote:
> From: Christian Zietz <czietz@gmx.net>
>
> A kernel built with CONFIG_LD_DEAD_CODE_DATA_ELIMINATION=y panics when
> loaded into TT-RAM (starting at address 0x01000000) on Atari. This is
> due to the .m68k_fixup section being removed by the linker's dead code
> elimination. Thus, the kernel is not fixed up for the TT-RAM address.
>
> KEEP() ensures the fixups are always kept in the kernel binary.
>
> Tested on an Atari TT and under Hatari emulation.
>
> Fixes: 4fbdd56edf1f ("m68k: Enable dead code elimination")
> Signed-off-by: Christian Zietz <czietz@gmx.net>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
