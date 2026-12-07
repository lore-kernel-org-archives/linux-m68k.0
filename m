Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796636659;
	b=MYFE0Q3bDtw9m2vzlRj6SRrxKpzzBa/8uZoi75OqTZin3qCY34Ydoz9xpndFwc4j0XsM
	 cQf8Z3cKECqUdGvlBFv3WpAnpePkvhOGPvE7GLZ8i6mmd0EmrnTd1zxoL+8a0pfq121kD
	 wZ+om/ragMCosPNzMp66gEZDmDqc9xHBeGwjJd3wDV5JCNCQSS9ofMDg+NjTlLLrhEZlC
	 3MyEZuoy2xdhuvbFwqKUobI3UhIEwvyr3+hrbtZyr66EfcIiGrHoCnXL2nfB0jRlPEK2j
	 NhTLpKR0w2qELP3YMGVIH9yJR4rlpxAY3HY9859Ki9m4NSK/9TcSJjTyOdzUKPtuBDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
	b=2x5BIX0hEqTs5HQflFjw0DqjGPrJXxT2yYexN6Q01ZD1sJ/gL5iE7lxZLj++kdX2m8ED
	 6WfvPq/wmCm8PT0RfNXIwiYgBFBTdN2l1fZiLupk1ZLSfLjtUKQ24iSpP0bUjjWc+4Jgo
	 2bO2jGy1xmGh/CV/0xa7MfkpqHMrn3J72Y4JeYYLfESd76P6xJOqd7tu0oBaQ8FlRtSii
	 IseJd4erlvWLbIyhq2xATFkDuVffIVLnGgMcdoT7+MX2dge3Kh9d3oAMwHYG+MQS7o2QB
	 IyF9O+ytq8+fJiAAnQnSgkn+kPbZBkodUjRjyt70vQV6VTBu9Sw1Ms+NkwIXTfF/1Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwf0Hf6P;
	arc=fail smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908C5606A31D
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 09:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwf0Hf6P
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c525b413cceso498253166b.1
        for <linux-m68k@lists.linux-m68k.org>; Mon, 07 Dec 2026 01:44:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796636658; cv=none;
        d=google.com; s=arc-20260327;
        b=KHIIC4eZpr8i41lWZ9JvBEUzUQ/PLWxdiDj9ggAL5fyhEoQEki3iJBjdvx4jp2at9g
         Y7pu1P2jkhoSe6qw8UUb1PRRay80iXM+/2HCUcETwBcK+A/UHV/7wsuhhHdSvAqzCbpu
         460kRCYlNdwWUOJBhpyl8mleALt8A68kcNssvFjfTb5OWSBuol8Tuz8aatiJP/tZmdgE
         OmwYW5zPiulp+wccqgLzF/u+vGqr48FQTReAd1QhPz9/Kvo6OvPKaJypcNUyhUND2mC5
         n9NZUGvVEcio1SYeDHN++QrrdYdb4iJFxrp2ZmwkNYvRd+puw2GM5+621RqFCw8qXX3n
         ztYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        fh=KTh5ohk505zMN+kR3gqsRNeHgeak1Mf/ZaCdTILKE2Y=;
        b=g4RNUtj6qmwQjNDozkLC1fwh5AEiuCX4yt+zPy0YyUdN3XFKBi2QA4Q32G2ZroyEek
         kCOmbyOAT7pNX1YBzwwYRCZm/F2rTgzs+l5JIwLNxEzElq8b90k1YKPBbEToui/ccM8R
         fqfTUFLLdmMO7pYGykxv+n5m+ozXtQVeDyUjKzDe6pKB7EvvyYNjEqp4CyG4nVsSHuk8
         u4j3iWvK8i7qBX86bpNFEBppy7sKm4MCzN50RanOIVvpVHHDOFWy0UgKB7PGogl6+9jc
         ouckrjsUQce8uGe4xI7cbbuyPait2RPVcPNL/C5P74PCTn+mAbpEfs1WmM3CZW4gcEnJ
         XtmQ==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636658; x=1797241458; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        b=mwf0Hf6PoLP/YJ1v/XNiB8fXJkRvtg+haEh8teaEYJmVbdO7A00bVH/zIh7J9BEWl9
         WUCAkuFUCzCDtMZI78EaUbc4BfhHLiYhyAV2SJLs2tDflfBh71wiakmlf1o9RgBY7S1F
         ANMaR/QDmyaTKpAfndGJ8f53Gt5Ji5z9NEc0jkCYSYR38EivUJcmpvdujO47fdmG0yub
         uqtX/d/ABqiFq5bFi+UR1hyYcqoNEaRrjBsLTKWKCPtSf+xByRTspXPzRdP3rr1Ybd5m
         cPOtAJQz7Rip2apHi26PVo1df8HKoFe1NULMXDMmtz0WkhiDHtohlF5LBshxpPJnArYu
         WcoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636658; x=1797241458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        b=CBby6U4gGcSKeskS3+6yrjG5LRFSnPtJP1CRablMhgBGvrkMsBioBPVeJx5rGm0KNX
         8tcy001wvfStEkADjTuKEGXWNfEVROcgxtq9iNo6n+BJpDR15B2a4q86IRCK+BGrFIc6
         oQyoG2LMlLQsl3VjIkZyMVaIx0IP7B4OaBmLnz4mSYPacJFWx7kauPw6um3vHoUVAuK0
         Kgu10QKn8nBZYNDDteAuuJCVTt0NEXc65rrqlGNLtJpV8Zwt+V2N4M9EBO5B/+jw1ain
         7VIPftqdKTSNncsqhvWs0fgPCgcoAEjGGzYiQ3b8am4hwlXDBw/J1y/CYOEFS5ZAD7Lu
         9htA==
X-Forwarded-Encrypted: i=1; AL+hErFeobXnMRyNGAfAFvhmHJDQiH/Fs2bccvtaXGwJQLaKvgwuChPUOhwnPPuNWi+a5cbTDxp3WJNkNXb2@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z+fP40t4fbCTQBvkIr/ynfJvpp8dU3Pb0sR2tXjkKo2bktI16QL
	MQuUvDe0UTxMz7x3oQ3Qoc11dQ5hYBLZdiHODVntGE8dTa7F1ctcOM4Pm5Gd+K71v5sgTFW8vp4
	E1NgsWwLXpMKnY8MuwLwGGE+kMtqNJlw=
X-Gm-Gg: AZFdTZe8kAS10Dz0BWYhnHwCvo/Ploh8GF0rXWnI3RofKfMFHCJR0wIo7ciLTDWO68p
	aODUATaY3ToymDQqIKpME9j5M7n3OZiDIU6J1PWCruDexEFaWNpfxEehAuEGhFq3xGH/KjtMtaR
	Kofr1OaIBXmas2Yrv/8M7IuWPjjEypX3IQOtvAbby1FtbCYkrEXiSzX5DKIJ9dIXMW2g4JT0Vef
	3xSrsAzMRESEJFPsJ0BhB8HqOYlSvfQUl3zzsaomNikVlDw5sDNqyEk7YMmfTMY681ks4uk2TNq
	JNiH9WAh4WR3nvFhBDcRKFRUDrsmaWRjkRkI0qcdCYXGVmnDKzGe6WLhG8UmzdfPh16iFd0gZtL
	aGsV9MfcAYd+Zf6iCgdUqK7QpjEmGqsbt0KuXAUQBH+bWQZVXrJF/gRuA2X23O4oL3/QlrI++Q3
	hhLzVVT2p5CvlPKJPjHq7VwL9ufwt0s9dQSXyYBPyMFurf
X-Received: by 2002:a17:907:926:b0:c54:e214:d303 with SMTP id
 a640c23a62f3a-c54e214d470mr273494166b.31.1796636657770; Mon, 07 Dec 2026
 01:44:17 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com> <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
In-Reply-To: <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 10:44:05 +0100
X-Gm-Features: Aa3M54rBWqGu8SHir7yTTxWZvauPbmKsBo6eC9ey4cU2Yef1o83a9woKyHX91Xg
Message-ID: <CA+=Fv5RYvo-QYc5i=nhyiJ3j_6Hpa8SiyE7pz6AcZ4rzyOWcOQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Thorsten Blum <blum@kernel.org>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert, Arnd, Thorsten,

On Mon, Dec 7, 2026 at 10:36=E2=80=AFAM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:
>
> Hi Magnus,
>
> On Mon, Dec 7, 2026, at 00:27, Magnus Lindholm wrote:
> > I found two things to fix:
> >
> > - SERIAL_8250_DETECT_IRQ depends on SERIAL_8250_LEGACY, but the new
> >   symbol is SERIAL_8250_ISA. After correcting that, I also built the
> >   full Alpha kernel and modules with IRQ autodetection enabled.
>
> Indeed.
>
> > - I'd make SERIAL_8250_ISA depend on SERIAL_8250 and keep the existing
> >   #ifdef CONFIG_SERIAL_8250 in jailhouse.c. With the posted patch,
> >   built-in jailhouse.o references serial8250_set_isa_configurator()
> >   even when the 8250 driver is modular or disabled.
>
> Indeed. I got SERIAL_8250_ISA=3Dy with SERIAL_8250=3Dn.
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds

From the Alpha side, I like moving the table into the 8250 driver.
My Alpha defconfig has SERIAL_8250_PNP=3Dy, and the compiled table for
ttyS0 through ttyS3 was byte-for-byte unchanged with Arnd's patch.
Thorsten's shared constants would fit in both the common table and
the Alpha Super I/O code. Would that combination work for you both?

Given the possible change from ttyS4 to ttyS1 on x86_64, I'd keep the
current probing default when moving the table. We could then consider
changing that default in a separate patch.

Regards,
Magnus
