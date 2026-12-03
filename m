Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335387;
	b=Ij6cSq4atF1m9DDjo9zqTP4MXoDSL4FxLGPN1R9z+LqIR1RwxC3F5Y3UZDT3/iDzEu14
	 AnrJG5NYm3nuDc98X+xuOjMRL0mt7GdryeBQa0dDYFRyOAvYwERiCsgc3GCBmZZIHdf9h
	 8HlAqFSB4YrSI1g3NOxe1cPvYgW+MVZx2KZjM5jr8ppZwXKtoYga7j7pSNxwKGUrMFCfV
	 KjWN6eK6MhU6T7U452vPKuB5h4wbWFqLz920ItN1TEr16aTn8OXZYaEUiOrTYobsLzM3N
	 ITLY/pl58lwiVRT0U7s9R5wI81ePVyVQkmxxbfN/CYNYhjObgQafXX2YKgFhsS4mWdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GS5iM4zk9bLa/BFARL8MDNwMycvqGPwmjOB4VaJ77H0=;
	b=OI3vmlHhzGMZO4KxUUkbIsigKNZcithoz80JqwlBdakyCDv4w9IbEK0TkuRZBJm34vqw
	 aTpmBeFXtPz6sH1UIwvoiltB6nFB3KWp/r/U3HWyJcEYhcKogk+OVoL2uhfO2c9SLy3SV
	 SL7B6GKQkhuGFIWmN1d27cyHGi1zWzS32VCFZtRu7oeW0GbSTvTfFtd4Nsmj7NbV91LMI
	 5zy5xhY294s2DsB04t/GwVFDpuT0BK2uuyrqu675lUl+5ge6B1MZPWhiIybWieuCbnBwe
	 Gn6wEOCJakHmAcgY+/KwvgpjYNpJfu6QbVZyybh6/51K4xO/N+j3AOSlyvwj/NLMlhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6nbdPva;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED80606A32C
	for <linux-m68k@lists.linux-m68k.org>; Thu,  3 Dec 2026 22:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED80606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6nbdPva
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e04eda5aso2090057b3.1
        for <linux-m68k@lists.linux-m68k.org>; Thu, 03 Dec 2026 14:03:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335386; cv=none;
        d=google.com; s=arc-20260327;
        b=Ga8T5hHa+LVFvWG1P4GQSljKwO8aZyTuSX3X83wz569paelisy+APBt6fBnnp9tSfV
         JZUEI0ReTmYklVFQcfIaYSAxJtsCloxR1N9la+J4WYqbWeP7dPmt2CRK48Q9ttCfbD/S
         X/Zi8NZGFTr0V60BhT+4bUjTfNhsT0CqIgOxyhyfxxlgAEzVgZaccCNO6DtVDeKxZkg7
         oQIXP124zGSVkpgthoihpkdqoAmebBwCyE2zZ7rPJ35xAao4hWSQTeOBX/tGAjM75fNE
         mEaGDD1Spxf19g7e1E79+yCIFeHOW9nK/XTiXJhc75KQ/yZX7qLEcfkBdo87+z7sNlS1
         LgFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GS5iM4zk9bLa/BFARL8MDNwMycvqGPwmjOB4VaJ77H0=;
        fh=izwxL/9s42iJMoxnR8gFol7URuniIk+wz18CmMTtTwo=;
        b=Ua2GzY/0DnOpXfxY6bRTa7fgrpXS20R8+7OcX+Ykfhe7YfkLjLiXVA8VNE1DT+AGXk
         60Efim1XqIdWx+qPkuElcGY0UsZBKaWrTrHgzYS66v90J4Wto2NLv0tGNGH6Ym9HN58b
         jBwD1Wht1ol/TdYd/xx2aYknugHiyQMMlC9vgkVczm9Z0crDwlaOfHj4i87O2cunR33A
         s42043bsXJmv0VwzIzrBsd3QpplPNvM+ljyIkNq2t8hGyApaf/lCUMKEiNvW70KvthD2
         hqAbs+KJiyMuTR9cTwwkJFNgNmDk4mPAei8RG8P5s/PIsp7BuJ+XuDwnNLdwgfAOpSHq
         m2Mw==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335386; x=1796940186; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GS5iM4zk9bLa/BFARL8MDNwMycvqGPwmjOB4VaJ77H0=;
        b=A6nbdPvaT3dLo0N/W6FkPjIVyng3/4t+bd3mhS4S1bh+j5UYfcKOyB4cw4Wf8A2niT
         cubJ+Ic9DNDrkJ32gNrg66mf5Nteir2Bl/xbF+48lhQMu/0Lj1uo/kPdOxyGcrwvkgLu
         hZ6xOLvgjALCJ3DwnU+9LwFpTvdeRiHCAQwjpAFnsg5shkqGavEqcef6MenmFP91tRBu
         aBIxgASqL9pws4B/K8m3UVnF80wzEdKGhbjGi7yNToezwHBryevMLVpl40rYwkJi4IVb
         56A1D+6WwjNBoXYNfiqGlks5kSptA8Kxegn8zLCQ2W0T5xLLv+AtbqSSWZ3Fytu49wED
         YfCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335386; x=1796940186;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS5iM4zk9bLa/BFARL8MDNwMycvqGPwmjOB4VaJ77H0=;
        b=cer7BqoJPWJ5wjN/H6tzWiPt/jevUZDX6697X6tRtkiJRlIMsG/RRRmUY73IJP0qb0
         JN+4c0+cU5+3ChjDF51hZ9I1dmEn9+3y0VllFLpgo1nGgBwoQnC41dy/h/yyYYdoDbhB
         iQ93HrP5rraoFLEfe+juPqBCIsSIRC0TR8rnBIjONDZCk9GuLiWFzCxl85C3zFWecsa8
         DKxCHtX0HaMo4DUeFW8U5GcsTq2VxJDHF44lCP8wqwZNY20L8qn/BPvps3q233xuREas
         ygivl/fPLPxEwR3W7lX05oke7It4Mj3u5nzp1tz0VBNH1rwz8ppcnzYoHf+9/E03m+js
         NY8Q==
X-Forwarded-Encrypted: i=1; AL+hErGtGzFI/F0y/hi1sTlNN5wGFx6shkihVzFtMpsnQV7ALbfd5JaHQYBKbkWnSeR56xUwkZ6Z7OsUQDit@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z9oHvuIzGEAnT9HzTehSzaccl+Xuo6kqcDMGEmXTOb3xxqRw+ld
	LAL2s6EKRF1B06fuTtxIxf0m4XUjPZZpFSbOBe/q4cWrienRSd7i+zWbZFs9lwMcQfUX6lVnQAk
	5NN9HB2565jlB3DKOPC2dsN96fE7kBas=
X-Gm-Gg: AZFdTZdlBnmJPCWU8152Sa7fRY+JyUuMluo/ZHBbYJwyKjigxSHSVHQUGZaI5r75Ou8
	+z/w0nJAn73DZiEZQNMfh/5mSJbxoryXpy10MBD4fwVu4Z47byL0XCBc29m8CGw2rPeayLEPUk3
	+Mr0fTq45V/gHxsUOTi3OzAqqP9GkX3Ja/nYfp1wWsN0gL9HOChc2MMnTaOzz1xj56Ndx6xqKai
	JaEM1+SH8ZNvnwrJ3uZ02JFb6fpuMQR+Vk7+PEMuPD8MMYlpa74so7xisBFFSmn5SrFb85IZrcI
	qg82iV03bfvjd0/k4YzlsQ+ECflxDvRfC5YcX/xEbTdW/YkdsTHoYEgbU5LQ7p50E32xUjTEZ4y
	iNee1w4QgTze7KD+nmU/jz+SEwYpVo9fhBVTl
X-Received: by 2002:a05:690c:d8f:b0:8b4:f24d:b6f1 with SMTP id
 00721157ae682-8b66065f920mr1848277b3.16.1796335386320; Thu, 03 Dec 2026
 14:03:06 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com> <CAFr9PXmM_9BOnzrswXShPJwvcBtsxA4ZaXFHeE4K7t+4NFsq+w@mail.gmail.com>
In-Reply-To: <CAFr9PXmM_9BOnzrswXShPJwvcBtsxA4ZaXFHeE4K7t+4NFsq+w@mail.gmail.com>
From: Artem Novak <artem122novak@gmail.com>
Date: Thu, 3 Dec 2026 16:02:55 -0600
X-Gm-Features: Aa3M54pcQeBHfHJ971p0RsdtT06V1sehSwpZ_1nxYysmdxalF0w7uxH4NGlmH1k
Message-ID: <CAPufuhZgsPMbQm+SEMG0qbwpM7Y1b4B-pSJrGTYvNx56eN8ZOw@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Daniel Palmer <daniel@0x0f.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Finn Thain <fthain@linux-m68k.org>, 
	linux-kernel@vger.kernel.org, linux-m68k@lists.linux-m68k.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel,

> I think I even sent patches to add lz4 a while back, some of my m68k
> machines are booting from lz4 kernels...

I'll look into those patches and the existing m68k
LZ4 boot support before proceeding with v2.

Best regards,
Artem

On Thu, Dec 3, 2026 at 4:16=E2=80=AFAM Daniel Palmer <daniel@0x0f.com> wrot=
e:
>
> Hi Artem,
>
> On Wed, 2 Dec 2026 at 16:32, Artem Novak <artem122novak@gmail.com> wrote:
> >
> > Add an optional vmlinux.zst target for building Zstandard-compressed
> > m68k kernel images.
>
> My comment is basically the same as what Finn already said but if you
> are going to add another compression format to m68k make it lz4.
> Anything else is not going to decompress fast enough to make it worth
> loading a compressed kernel from disk or network and decompressing it.
> lz4 also has an advantage over gzip in that it's not a complete
> nightmare to do on demand IO for the compressed data.
> With lz4 you have a block size and can fetch a block, decompress it
> until all blocks are decompressed without much effort.
>
>
> Thanks,
>
> Daniel
