Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892613;
	b=m+DLYtkenSgUChU4uKTzvkt/4MrHUl1W7iOw0uKnQR8hnmr27ZXboLtP7Djr7lsbmGYP
	 ow6p6JsJG0dFUhAwQFwzKNojoSNcqYXvH/JZm43j4yFIbBEraioU5sOI3nXBTTPXEsOcr
	 /8FaKgf84l4RGW3e6/zchzDzWH44rrp1jvRXnTDrBhJlP2orVJbH0N7HcKxnN7QEqWsO+
	 BYj8gu8q3O/jpZpt4xl8PLV7cZDB2nEccMhlvC2G/x7TsnGRYRm4TUXjBxlmJLcSLdH3l
	 9qsxfCUdrhHowazQqTy9ITlZmBiovLlmEp3fs2eY9k6QE7Cx9pj3wmY5X6dRQdKbU+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=m0pVQDAQh0FcYPylOjYtbKJ8+pW+wMEa7OWLTL8I3gI=;
	b=V5vD1Ns8na78Hv3oUjaI27i1+AIG8kpr8yFdE9AgeRpJvo4EcaZQ/iuyiHNHVnr85nCm
	 g9yT1k09KYaN36TH95JpSvxSUwCIwoy7FZuVx9Ri15/3vnYTL3s85JySqs1ZKXK1MZ3B4
	 x03h8clDbikoa2Ak+1q5O7NAReFcflDT1XXW82uULTUPq7/UIElV3OdsisWm8oQ+OQ6K+
	 XMEDDfnubC+iNkVYyhXIgVAgceewnl9lWTeXbyDJg6iKR8pTc1YY2CAZsja/E8NFHs4Cg
	 5oLEBAeiNeS6k9B9zWocncGXzF07mhWwo88CDImoNwNZdcyDhkOZ9bxCFL3ucM5/aWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=a3gU9qVb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300D0606A31D
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 08:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=a3gU9qVb
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4047559c88.1
        for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 00:50:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892612; cv=none;
        d=google.com; s=arc-20260327;
        b=SoluXJgmb6vVPmFDQoF0GrKBzB/svFE8MmVZc2RpDlkXqN8n8dICG1iysRPeT2RTHA
         YDfChZtoNqkDM9txbwQgE3apfBuduv+EjUt9ycjGkwy330o38HJBs62qW1Rs77d8WnOh
         BMrqGWrg4Xilp1B1x5eYHb5upHFhTn2WaxA/i30kJUJtHDL7pHGHEkexvdvy32ttX0TN
         Sk/qXsqkGteaaY6nwVJ5w9fEXiMau7ubldmy81ggGm/qYlWveWQbPlloZEOpM2arvVQ0
         4e/QgwOXzGytlyLgk6Iody283iQQPm5FfhxF+2nKUylwwkGSYXTVTRogzqhJDb/aAuhq
         H+1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=m0pVQDAQh0FcYPylOjYtbKJ8+pW+wMEa7OWLTL8I3gI=;
        fh=CSZjxI22eb0Z0Z/mfClhOjGPlQmnNkkxti2YuZtdF2w=;
        b=evpJKe/HMLni5aZifa0hyJ8xKl1ex9fWAfYvDIkvDy8JuOVUhL7DFwv3vyKQ6mm9RD
         tPAkSF14rLVZXH3phlmCzA2tbBTvRgCT+GdAyWi4XEuqYFpq2R5ub5DU1WqekOhwQyro
         /fWwjL3or8rFnOsZY0jgn+PAiDc8oEIMarbrHLZa5JSXVJnztnX6touEIl80ljz5qkZk
         vuEauXCbScdaC31EVkdyl74I8ei8I70YBoEFGq0CSGY+xvXHhIKZx5/cP6yJfgEQJJ++
         9qnKUsFKofCCdqx65Ez4P7d8H46o2Gj34gD6j6eMTl2wcvlPqPbRyoaYe0RS8z+5mund
         7hZw==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796892612; x=1797497412; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0pVQDAQh0FcYPylOjYtbKJ8+pW+wMEa7OWLTL8I3gI=;
        b=a3gU9qVb1P8OVto8oZiyt1P8aZXmzNTNuP6gH3ZG3i6/jgeupiQAHj3iiiNOOhbXYM
         6jOlfQFwSmqwHbHyGa3VOLLK8FF5cIXobFIOUgFebLut6OgOQdAetxNC2fHqGhu20v3T
         EK+5Mvv9WfhWzVsOEqX+9aXHZOtDnzpHodiqs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892612; x=1797497412;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m0pVQDAQh0FcYPylOjYtbKJ8+pW+wMEa7OWLTL8I3gI=;
        b=2z4tMmloFmruc10hPIEVw/TZvqjoAAezBA6ulE/jZSe3Kn9tBbqHL45fMpYZH70fCf
         WEZB/MEOGcR9ZkzTyHbF0N5cwNXEopwHdl8vlvPDqnzF1vvz9u2TKPagL0YELFSB3TK2
         Px1HCD2i8x81La9SoG+BRfu0vKJ0iL64PAHtCTHwHljlVb6ch9dmYyGeM2BPDXbXhZII
         SSq0Al+zUYzxLNEdK5DYbuPU8DUR1ulU8Cd0esk1+qslZ+5KgLalRGaFsiXtAQEuZTZU
         AJTEHKUT0rDNoKVWXeg2V6gMZTkam6bBKZfTJ0o2z313idaYt1d+3BT35q1eAXqObgW+
         6sow==
X-Forwarded-Encrypted: i=1; AL+hErE0O5BruPk0lG1PKs/g82N+ZDSQ3cpSqCVBP9+qNMRA0p4+4QvJnYMnbCXsTaviieOPaSeh5MJYBpSq@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z9QRCwIqRcOGOKyvsULWpoeHkRXiR9PJj5Kp+TubbffvvCpuY6i
	yXKujCsu9SCcCWSRL7iMeXQh/KZajmcakvlXSpcwfg4EEH9usoXTNQYv4A8HSNDqTMj7qe/wzDC
	Em8wpXIv7fL6ggXP+jl7qD6MtoTlm2yO3lhSdfZmaKQ==
X-Gm-Gg: AZFdTZeUTYRAaHQjl4OePYQSD/Z3dbYuKbvgPuu8t2SX3BYSlBZpxo2N6Es+PGU25z2
	FONJLOK+dfHT8Hj2PUr2tOR07VU7pWmHsLUJMLLN78LDhNMf10Baf29hsJiTa45NkZwPc9XXYCP
	0lk3K7l0z86XQH9CXUrOOwptylhRZ4S6UwKOplvuUv8uwIWIATEDyyBGmT86N1W0uIgdGIrvVc6
	zEytParh/Poarp08nyOrXAW13fAt/MlRDWbPJpi06EFCQSw4eq0+FjSETEgCevn2XBkVN14axiN
	0XTsQDfyZFA6JKt8JjupB6jzs2VsiWJEohXH5sr2UbGTaXgivswCn4IpwX4/Ffcz2A4+1OVWeQT
	PWsUGebv2Ufs+43V10rhLjO+U09JqC8mQQB9PrA==
X-Received: by 2002:a05:701a:ccd7:10b0:17a:e684:b497 with SMTP id
 a92af1059eb24-1b5fe7017f7mr4773281c88.5.1796892611828; Thu, 10 Dec 2026
 00:50:11 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209094848.3559699-1-daniel@0x0f.com> <cf5e922f-c1e8-4cfa-bb6b-749425ae9384@gmail.com>
In-Reply-To: <cf5e922f-c1e8-4cfa-bb6b-749425ae9384@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 10 Dec 2026 17:50:00 +0900
X-Gm-Features: Aa3M54rAeRATEaLmiN1szNyfJlznUmhQzL1ThR8jrMNemJdWYQ32-Kg1zoAmkJI
Message-ID: <CAFr9PXm37fT_rY-b-SZymdHVz2iu0gy5UmoaNVkt3M1=QywR2Q@mail.gmail.com>
Subject: Re: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in syscall_get_arguments()
To: Michael Schmitz <schmitzmic@gmail.com>
Cc: visitorckw@gmail.com, geert@linux-m68k.org, 
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Michael,

On Thu, 10 Dec 2026 at 09:17, Michael Schmitz <schmitzmic@gmail.com> wrote:
> > I sort of understand what its saying but then I'm not sure
> > how it was working up until now?
> >
> > Kuan-Wei & Michael, does this make any sense to you?
>
> Makes sense - the documentation I was working from when implementing
> m68k seccomp support did not have a lot of detail, and looking at other
> arch code left me no wiser on whether to include orig_d0 in the
> parameter list or not.
>
> The testcase code I used in development would have made the same
> incorrect assumption so this might have canceled out?
>
> As Geert mentioned, this was spotted earlier this year but with no reply
> to my followup questions and no way for me to test this, I forgot about it.

Thanks for clearing it up. So it seems like it should be fixed.
I guess I'll make the fixes suggested by Kuan-Wei and send a v2.

The only other issue it found while testing the BPF JIT was with an
SMP 040 machine.
That can be fixed when mainline gets SMP support. ;)

Cheers,

Daniel
