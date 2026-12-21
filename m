Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868633;
	b=AsStpUF1lASO5Rz+ekuY/warMU/Q7a1HEHZpIvmcvTTj/Az3yJHEQis9ySZslAhSgabs
	 v/gipUycWNJwveVyYuxwwEZLE57MdvphxKwnmxY0LthU8ARt4iEEYC1l2TbUBSxlYzgwY
	 sXUeULhgOOXy+pueQXAZFpOAMqMbf518VQk4ozHkF67tpMvEo1WmsJFJGx0p0L5A+NHDx
	 WpxKfvpQIXiV7mT3Pw/yudfGN1nSdAMvhsMsp9U78BYyPAI+XsGkg3XdFRRy2JtDK5BWx
	 ZnRLZsMBvsQ4BeiWsPTtEljNJYVnYFX5j7eHql3KrppQIkDvHsAq0bPPsUlJ+OZrOnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JKr20XrMLGPE/WV/BcpXSc9ecUCRYYDPk0rjpMTxXsw=;
	b=4bnn2UO9MFJxDg5SQX/fC9JhM10lhVCFPImaEDLom4TueSOmGdjm2K9dDfplx21hQLgG
	 f9GxZJrmakPEmjmAW7HLoG4yM4DQ33bhSRtGYRaBn2NhQDuHH4vuE43DYFCLo6EcJCrtX
	 czlayjt5ef6rVoIthxQTVgqo4yr3tVKppecaer3lvUkmjg3Ppim+aeg3KpLas+krfoizl
	 cDqC4hw5WXsyQBWLz4aVQ2j54nHnKGJzHV3QqBFERIGdFITt+P02qzlPSr1YicXUyqV/3
	 e9VfBToDZY0/rWpqenfj+CKlUZseqNvlmyIAz0sBi4xFCD3cKmS7Vgu+G1cw7Peiu+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=irDHv0Dg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BA9606A31A
	for <linux-m68k@lists.linux-m68k.org>; Mon, 21 Dec 2026 15:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04BA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=irDHv0Dg
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so3072166c88.0
        for <linux-m68k@lists.linux-m68k.org>; Mon, 21 Dec 2026 07:57:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868632; cv=none;
        d=google.com; s=arc-20260327;
        b=ZbYfP/f8gdR9VbPn2kCcQKYZAkEgr2dDYcoVK41W+rLaGzJn2Wuz5QnaevZQHDp1n7
         A4SQJ9c2RhuPXjc+5qu3RiSBnrWyDp9pbWfFwRopOxxwnyd/PCkwrtfAXvcrfA130Ptc
         OdIrTjazXV+l8dhtJMUv2YzpM8d1fXFfcBWdPCRR6lgMVHVZ19X+BxWTSrzS8Qhv+q7q
         HsChlvuWvsrSXiYiMoHaZxAEb1OZcPx/tA6bD2q4kh0ffvESHNXS5ZXO/gOBHd/TKG4W
         1zupgMkR6XwfPOOyUXW4xS70gPdQQXnbcoo3u+KtPHxnA5WTDw8lDNEzGvOBtdxRTgpg
         muMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JKr20XrMLGPE/WV/BcpXSc9ecUCRYYDPk0rjpMTxXsw=;
        fh=sKIUs+x5V80ZStFUdB9ii1ty9XQl3fe655BLCqHDq2w=;
        b=otMBhSKyFSoguv+9freTjWWDWOJ6MTwUa8s+0C4G+Y93/AjC9XcxaGmDC4caYkqo8h
         ztlf7QrEO3RWTjqWwavvcgh4HdgvNVB6lZk9YOauBwaQ7wXV5WY1ES0zHTnBHVjJOZaD
         XFt1WnPuy+XEwfsZ5j/WfqBbv1cm6W634sotZcuAbhbfVU8lBcW3TtDZEM6I6wt/45wz
         2G7nkag6L455J4orS9xg4sdVHKtpNcnUrphin1M0SqkN2Yrbx78dsuyIDfbrzE+B0DUl
         r8dRtDfgHZeLzA62Kd2HpEShq/rHJhyTNm4sULw992oAK1frC3akMQcIBSm2HyqPet7o
         KYjw==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797868632; x=1798473432; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKr20XrMLGPE/WV/BcpXSc9ecUCRYYDPk0rjpMTxXsw=;
        b=irDHv0Dg+eHtgHqsgNfWyWdvI/1Oii72+m9m49/CULs7rSU4Tc8OIw16NfG0C1PGXm
         gn1grTEFI2sTeywAy6b1KB63Y6d92dIfK9dHGN043GV94RrQtJuttH01B5mhYY3mt1zx
         7Ai66qvOlLisRoPLqw5UPXvhsaGT/1bT3JHhE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868632; x=1798473432;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JKr20XrMLGPE/WV/BcpXSc9ecUCRYYDPk0rjpMTxXsw=;
        b=1wuE/bkeDBCS4I61YS1vhV/e6CfH45geYCJ46UARsDmxxO2rGtfO0q6oAoc4F2Ltga
         7SrEm8TBe42iqIFfyO2TSNp0kOD/SZ2a8yWKooioANMUDOB45u5UStAy2WuO63La6shY
         eonJICv//YzeUNG6OMS4UcS6fEhsungoBoUAIBV+TebKrcN2KbTjLmUamgILjNP9Pv/T
         AbbdFaUObnBCVPEyC1E8HHxkX3RC0kBs05WzGl2xmEYmkWA5l43w1X76hnkRV7+yiCX4
         jk2FJ1FjUwG9Wmdh50ChcubBC4934IRNo8qXqbHZK2xM84IobIvyHESVowNQpjQErpfl
         FllQ==
X-Forwarded-Encrypted: i=1; AL+hErGsVuAntZpCysIWRsSu7EhkqvRZWUEYJ/vpKqdcfNLQh70QG4En7bANFobAm40mmluIuD6hZErAVe2F@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHM8WD0969HDtTlQX9l1O8aSBp/dY1iNsbNNiIeELzsQMy1eLW5
	AJjwrR8XMTZ+80rqCCPvTDLd2F9oPQXiqnbo7NsVmsBkTbzX47xeg6AyV8YNEE7iyFD5N1/maI2
	WjXarftCD6rPm2JCtGvHHsBnF8h+ByNpxlY6jFJDSaQ==
X-Gm-Gg: AZFdTZdFWKPuVJFw2VsV6Q284i3ypzA/5Ber+KTwoxqzIfGRe3GZK/BZgQZRPDewf60
	/TUjNl9FxbE0+etSpVXh+o1Xaso/cD+n6ZmpY0NLRmvi97fcOeJilR0l4yvosZbkQIlcKpHSXGp
	uMOt3StOVI6Oyibv3soqiLH3V7mMBq9lH8O+ZUZwDp1beGrLaO1PRMDQNGgZTCrmukckypevuv9
	1umBWATC1qIg4Ruga0Lemct9MRR/s+JeSyBvXUAeB0FghDwpWtF7Ql4nZkkQVAnc+ILfEuF82O+
	qZs9tvyuIVyYobgfI2D5X8Cc54fg/6kVPnOzkjvUnNIJciiTDIzOHbn0i235SLHvDet8m6ljwrT
	yTtsredB/Cv5fi6qD9XuJZm+XsVa6mKG5e7QnwD3+AIHUD9W8L9gcVH5965zI8Mm2z3B0bBKTaB
	OUL0poY/hWZzlqyX92
X-Received: by 2002:a05:701a:cc0c:10b0:1c4:6b9b:82fc with SMTP id
 a92af1059eb24-1c46b9b8842mr4093572c88.32.1797868631720; Mon, 21 Dec 2026
 07:57:11 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221153550.50992-1-olivier.2.smet@gmail.com>
In-Reply-To: <20261221153550.50992-1-olivier.2.smet@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 22 Dec 2026 00:57:00 +0900
X-Gm-Features: Aa3M54oRsD2SNAeAgcrTvQu4Hka5hgYK84Q95ZlHEP7_2aDoFLDQFs7zKrTMfNg
Message-ID: <CAFr9PXkBx=Dz=FFP=RMADsA1W1Ppp8tquPqYJNJ2KRG1PDETog@mail.gmail.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
To: Olivier De Smet <olivier.2.smet@gmail.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Olivier,

On Tue, 22 Dec 2026 at 00:39, Olivier De Smet <olivier.2.smet@gmail.com> wrote:
> Seen on the MVME147 (GoMvme147 emulator), where a remote shell stalled
> for several seconds, for example while running dmesg over telnet. The
> code is shared by the other 7990 users (hplance). Not tested on real
> hardware.

I will test this on a real MVME147 but I can't remember seeing this
issue. Maybe it's not possible on the real hardware.

> Emulator at https://github.com/OulanB/GoMvme147

I have a working mvme147 machine for QEMU too but it needs a lot of
patches to work.
If you could add emulating multiple mvme147s on the same vme backplane
that would be fun. :)

Cheers,

Daniel
