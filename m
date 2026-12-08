Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727913;
	b=zaLRhRWLoSL/eglsOoeaLgPc4Izo1Gr9jWiEFhtAzfizGQRhZp5CZ6yL9CQ6CglFSkel
	 vTVgcDR/7pRUuYAIuHA/bs6m75c08ue8P/KSSKAWJ5Qg0XwwjqZm0+/dpO/c+OtG/GUvE
	 rLFRKxbsdjP7hVqf9M7oblDUYm3fuq0PKA//8Zyt1fllS3/Sl4+Io/xScEHyep2xiGoEM
	 6Nwn+3y2yRQNm+wxs/TH3QSdZLGxNuCPTBtQCgCshMB5XQ2WwpFq2bP4eaFQVqax/dNAG
	 BOSkOiAZDfeD1RZka6u02klVOSi6MSikzfywvHThS1QjLbGXL/MkuxtQjyXTkMKlSDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
	b=162vyi6eHi6Il6GzYTQWGUYPp/XMCxUwmqw1r9uOSVLkVqAyxkVJ1E6R8xoMClRs3EiQ
	 ZObxWF2tMCXxB5Qup98rWbPEhkDSup3CeCYKrnIgLdh7T/1ojwaxgD7QveV3n+vC7WpfH
	 i9GidMGbZOKtZ2ZVKGafyOfwpyiqUYrqH86Yd1RYdahfto9S23aDo0sqCStPdt28Npp25
	 OPglh8HxMemfr5tvyUqAK0XrXpToGrNXQiLqh926Iu7YV+F6n6TJXn0v31El1OlCSIcJq
	 4iHYbPYa/wbCOkilrKsL8DPorvto7qI+0h8m5j0lJ/GxTWws6aitp749Ek2jPnjVURA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCQ7OrS1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714B0606A33A
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 11:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714B0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCQ7OrS1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso41858425e9.3
        for <linux-m68k@lists.linux-m68k.org>; Tue, 08 Dec 2026 03:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727912; x=1797332712; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
        b=jCQ7OrS1oVCoih2K4z9c5VIdWwQ5KqOjkFw6tA1Z0G7/mdN8wXdS62X+qVUdutfig6
         zgPtO0ByjHoSQEFKC4GmV+Wpyd1U69E5PniCHYNWTCZl4sJaZfWAw7NIvmE/PQLIUkQr
         qlCSlVHbxzxnbDkrxhNmD3CEoUPyjgaLmIE5VWuV2J2l+z6FeCa54Z+DPZBeEqrJdVU9
         M0IKrsYv3hlEiiyxdjTD80Cxb2b1ZVh+E11M8GC7LcraWaq6xD+dRoEmLsNN2cCQQs0q
         fAlz5eGT9UdICa0LXLNWJlB6kfBHSeyqeQaQySc/YSA714riJCN7/fIN6HqX1/rmMSW9
         Kw0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727912; x=1797332712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
        b=tg4q6x6TcXVIofIgaRu7MMNuA6NNp5b5Xv4CYeZogyviGTC7YThoVoswVL469MenQw
         n2JYrkMyP29igpQXu8yER6m3UXi5iK217YpWWErjZHyDfOp3nY1s4JvFtfsApCfgrA+Z
         0cQMquHuOdvIapsW3pB07s4+ZA4JJjYVL/8x8w1covIVRoyRiGN1AIsGx+ORIn8vmNDt
         4l7lQBgcW3TwsDEVJgvSc88xOPX/Hc4+KERtSZdkz6lAWCXdar7s0Wba4uuHYUluarda
         1javO40QGsQuYiwzT5mwwe8PQAMt5GocI0ChsRUz21M0n8kRiD1OyKs+lKoI3kJJ2T2U
         dzwg==
X-Forwarded-Encrypted: i=1; AL+hErHzny29kbsyWqrdmURBLlpiL8GInGZ3FqafzZsG2h+PncB+JMlzdanjpV9zZ1+Z8GIZk2Ixbbt3I1W3@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z/Os0lZYY71nTeTvLlMWtxTSn0GFWCtYOjGuFDEaZmtknnuflkP
	O0USQW/FUL2/y9r2ovkCHtJ7IEsRjmBJlWxAo8ywGVdpONqghKUgDKb4
X-Gm-Gg: AZFdTZe0RUGQfEpveQpEy0TLZwO7qXGToB4HH8w5oLIdTgUrld6gAkKF28zLHIYu82R
	uRgi4rAXUaSXwsmzDe/VK6lLcUcFwmUpGOw6h/fB8McC1DWfO5vZqA7kI+gZmYxZ7YGAu289pyH
	8g4sAGi0rEBluBiIZJAnsbsnNAm3vfV/lvsCxA6gLh6mnBT5z/Zsl32qCTCQgVuP8wcq3KFY1jS
	VrY2TdbvMDFjrwNMIiAAfR0ccW0HHLWYLY/uE35nZ0TBMniPQgP/HmRtDtGvjVOz47WNRyH7J8d
	xYnFR3vKW5iQvpRWSWpEVGXiijKqVznVM0LEyGlMT1NlF+oQyO8237Pwz3tNCNLh3NbY2/Ux6Z7
	XsWnVwWYPjWq3NoKv+cGLR67Z6jz6Yn4cwEN0bk9RagRLhQUkgY+KokjJEe1cFLv5CxPKgaPdW0
	mWOshWdO6Xi/vST2vmpz+1SblbXm+yph4aLO3JuSDuTRKmxg5TugVjcw2qA+LjQfm/XabItOfpz
	+zpQfzIC3oAiHeCiGnnwL4MP5OK24XFBkQU6hEs/CqIUkRhrfQdsaOYTKU7G6+35k04ceSPofPr
	ddktEgACXALms71YO9VCEnBiU1ShXEDldbdHwGKG7mjDw5ZYx7tRtzYenJFVywEt
X-Received: by 2002:a05:600c:1d1f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bbeb850fb4mr262350855e9.9.1796727911681;
        Tue, 08 Dec 2026 03:05:11 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm45296395e9.2.2026.12.08.03.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:11 -0800 (PST)
Date: Tue, 8 Dec 2026 11:05:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Graeme Harker" <graeme.harker@gmail.com>, "Finn Thain"
 <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Wolfram Sang"
 <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and
 ndelay()
Message-ID: <20261208110510.5f99370c@pumpkin>
In-Reply-To: <db8bc56e-4bb5-451f-9e84-461f02bc57c4@app.fastmail.com>
References: <20261207183029.02ba4658@pumpkin>
	<20261207193340.1754503-1-graeme.harker@gmail.com>
	<b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
	<20261208091303.7b0dd369@pumpkin>
	<db8bc56e-4bb5-451f-9e84-461f02bc57c4@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 08 Dec 2026 10:43:38 +0100
"Geert Uytterhoeven" <geert@linux-m68k.org> wrote:

> Hi David,
>=20
> On Tue, Dec 8, 2026, at 10:13, David Laight wrote:
> > On Tue, 08 Dec 2026 09:26:15 +0100
> > "Geert Uytterhoeven" <geert@linux-m68k.org> wrote: =20
> >> I2C:
> >>=20
> >>     drivers/i2c/i2c-core-base.c:#define RECOVERY_NDELAY             50=
00
> >>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY);
> >>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY / 2);
> >>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_ND=
ELAY);
> >>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_ND=
ELAY / 2);
> >>     drivers/i2c/i2c-core-base.c:            ndelay(RECOVERY_NDELAY / 2=
);
> >>=20
> >> 5000 is rather large here. As this is just used for recovery, I am
> >> wondering if using mdelay() and increasing to 6 ms would make sense.
> >> But most m68k machines do not have I2C. =20
> >
> > Aren't you mixing us and ms here? =20
>=20
> Oops, skipped too many digit triplets; udelay() and 6 =C2=B5s indeed.

How about:

#define ndelay(ns) \
	(statically_true(!((ns) % 1000) || (ns) >=3D 2500) ? udelay(DIV_ROUNDUP(ns=
, 1000)) : ndelay(ns))

No one should care about the extra delay - it could always happen
(and probably does).
I do remember some system (forgotten what) where the delay loop wasn't
actually calibrated properly at all.
It was all fine because the function call took far longer than any of
the requested delays.

David

>=20
> Gr{oetje,eeting}s,
>=20
>                                                 Geert
>=20
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>=20
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds

