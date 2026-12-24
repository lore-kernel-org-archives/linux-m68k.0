Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798112191;
	b=pFEWjVd18xQsUUm7Piz9SSy+W4lXk0/5d7yuia8rK26j48rTt+kfyniA0Vgm6tpReBdc
	 dETbuDkltMfS5uxPoRtB16lle5aNCGgwOg3ZSit9C4g65ex78YI9vNc7CqXpLQOAazv1g
	 S/Z6X9Pj7KjwBhN07F4v8I19oEXF6Y7otPIUitFtnwh6g4bg2mo6+qNaWpmZOyL++PQDS
	 jpOObh3i3N5DZAz0Zf74H4NsLGh4wY+2ha5uu9rM3gelkUOWjIwRFODGJ3DPr2DrNYTgu
	 CFQvDBi83Bgiw0eMC3xVpIxmeRYQwzk5Nqvw/suq1V1nCe1rKLW+PxUlMigXFrXhT8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J//3ws1z9IAfWaEH1DSkTWqD5SeYQIQvCAOZsdxGcEA=;
	b=VUhKE+uhaRQ4lG+RS74taLeEbgwmVALCamak7NyMVuX0nKWP8fLr5pHMMk5MjCyZ5v7t
	 VtCsBal3BnV5KTJBWw1ytd+4fZXxVlkrY7Kr6ogH/AtGcYQy1KjBUdFx55wJyyo7fgN9b
	 G2jri1eWBN7MV+sgxU4CnENgA6ismCZv6iOjLy3/t7WvQTAqY24+4hXi0KQGzoTdRwL01
	 QNO302xR+GSlHoOpLjJtkOU+iYzoyqEqy+dUyAWQS0H5X9vzFZ86Mb0PqQgcLicBrdLG8
	 XMrqmBweRgOGjv+TGp+si975VGvsEj0FTaTB6pkmeR0HoksDBuusqrpRDcwNlNZncrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=bWekPQTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98110606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 24 Dec 2026 11:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98110606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=bWekPQTO
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1cd844d8719so557992c88.1
        for <linux-m68k@lists.linux-m68k.org>; Thu, 24 Dec 2026 03:36:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798112189; cv=none;
        d=google.com; s=arc-20260327;
        b=pPno2JehgFS6gxjlhnfVWi28o28XbN2TddsE/Nxqj2XuTBvBIW1CcthpmC2zCH3Fs4
         OR/lNxbtQb0FYfdVuxn3jBDThEHVO4emTcCbKQhEsGgwQPUQhzh3MQCcgG1SVCxZ3z3M
         mVTmJFzKeGKF4cFZ9So5SUEjKAhBP6W/LHyUW/7Ht2IY1+Tk/+Qy/SYiUjQEfVF6d2md
         0KKGeBVNkVOEuAhvP/6kp6mt0HPkGZIFIhDpeEUnMSedkdFyAAKKOuuZ/taF4JI20Hyz
         K4cIYmMyhg7aQVh9ATNpz8QjEW6QSutAKFLKvHmSZonVoH1OKRRnWre6J+2t+7UYG7QZ
         A+Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J//3ws1z9IAfWaEH1DSkTWqD5SeYQIQvCAOZsdxGcEA=;
        fh=/AcR5m5gSUl0h+Mp4AEx/stlwjIKNlUflYUgv8J6U8c=;
        b=CEqQKtwwAsT85fjU7NAEeztfNn+ZHSRi/a3UC3T+L49edPLkcyHT07Q4t87/OcUhlj
         /8EsSxyP8hRp5oFoihs1WsBm8Lvz1EQjgR4zpVvUJ2INu/pCH2N+i1ESWwfi0RWlgFGp
         glGjFQYlD6c62FeLIvrovTlpo7Frmgklnfn4966LZJSnv85PpRbrsPiYvFGmGkJF968t
         +IwJZeYCOIdKiI56NF2eH7barXQurtVy5bWUZR1kDu+iXLCkyygLlqYXHgX/bE4nfEkS
         058pQgmGWGzknH+c0tlqK9+3iZqebefdW90UZNUGIX4zwU8rrdo4TsjiPn7NFz99oxNH
         f61A==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798112189; x=1798716989; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J//3ws1z9IAfWaEH1DSkTWqD5SeYQIQvCAOZsdxGcEA=;
        b=bWekPQTOO9vGsb8V4KnPt5xg44d0z6E3fbHYeo3+tw9gbLE7zAtH/OkuiXjtVWdkGP
         A3oahdEVXGf4clX3JuUSBufUNhmE/kgd6G5qwiHrw98L7b2jedLR8TYkYEU3XViHE/CM
         DlJXtX/nztvjCeRoIXnkqzXXRjGPYiYfNE6Aw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112189; x=1798716989;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J//3ws1z9IAfWaEH1DSkTWqD5SeYQIQvCAOZsdxGcEA=;
        b=o/cO4Nwp0VZT2C/+PN9RHSqoz4x+J4WLH7PNf+E5lprJ1pCzTA3rDDHmFtcfKdHOPN
         a4gZvPa0/bwQbntfJsQJQ/5cSHeqqCo9Ok8pv5OeCTP0sROc4DkFFbNwA53Gz03EEifZ
         oohHLBvH8QzyaLtref+PjzKfvrq5OXdnYq0arL6vgoc0pVfTfLVCrFm7MUvD3wBQUDLX
         5IHJmcy35SEn5p4bqsZDUvztzjxqdlZkT9W+h8q056seaZrWRvTDOj+p5mmKOkSL1tvX
         4Sry1j0NljJjVB9JU6Pu5TCGdDQXpo0IHjfIaX6kjq+kPfnYNZzcWDMMw1utav/Xzmn8
         RdSQ==
X-Forwarded-Encrypted: i=1; AL+hErFYdmMbmnl9PMtdd953sjTYXudnJKlYslGgjWjNcX+1Vs3BtmwIlX/IkkoUockybzujGeC2200MLwKV@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGn/tao6IdWhR46qqlCIiKvTOXsy9C/C88mViOdI7aZmRgw7FBq
	DWPBMFs69W35YNzlJ1RYNBRpkcauZ3TUEYcR8O7is72EXxrURhOaCMspl2RoJOcRp9Jw61Fjc5U
	PaZu/D1TgMoBg5sXPl8K185ydAU0T7l/gm+YPh9p0wQ==
X-Gm-Gg: AZFdTZdAvYAsfCqt7LjtdCJKns8+C/33LkgYGTxThRCjqhziC/fXuy0uHPRuJ2QUeUN
	I2FL9Hw2AkUniuQObGTIaCCeCBfzeqIpFcWc8BJbh0q4rDexr4fVMWBavtC1RRyzsjp4gJPudba
	T5Hhn44zUbBmLUiTPaLt5cpEmtLQ8sFMuQ++LBfHGHFMjnXt30HvM5JepNccH0vVfacijKH6C26
	1di0PthIpFdooUbp9CAT4V4Vhi6tQgAC7Wbyz4SQSg/OlTw3IdYHIYttul6PMvu1B544VVM4z6y
	0Jl3Wvr8o7B8ALasrgSsNg1lW8YsUYEGvwHHspXAZp4pMzk26ML8Wd+VkFml+cfRZgtsVSxrNDd
	+ml7vEpjx3Y0iMrGezZXJrZcahXCNJlU+s7ueZ8Xq/5aoOJiTtWioguKpIOHHk7TPA0hEA7Qxe0
	i7E2hjzoRe9f2RKoAqLA==
X-Received: by 2002:a05:7023:c9e2:20b0:1b2:46ca:242e with SMTP id
 a92af1059eb24-1c9b6883f1amr7822850c88.14.1798112189476; Thu, 24 Dec 2026
 03:36:29 -0800 (PST)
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
 <CAFr9PXkOpYNFOk9r88QNK4ZQcdTReBqgTDcFKy_erEmX5O1J=g@mail.gmail.com> <CADCc0NSo+tYiQ3mm_Ba1_uTsq9YWdPeDLDgrZ++=r1y8FyitqA@mail.gmail.com>
In-Reply-To: <CADCc0NSo+tYiQ3mm_Ba1_uTsq9YWdPeDLDgrZ++=r1y8FyitqA@mail.gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 20:36:16 +0900
X-Gm-Features: Aa3M54piqVfVtMxJ7crIM0WY8IhzIT2SEuVnEu1WYwBgYaME_z5eVbE6S5oChSo
Message-ID: <CAFr9PX=vaXEUiLZrHBxgr5AE2ZT_w7SKFLwJG3+LW41W0pkc4Q@mail.gmail.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
To: Olivier De Smet <olivier.2.smet@gmail.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Olivier,

On Tue, 22 Dec 2026 at 17:11, Olivier De Smet <olivier.2.smet@gmail.com> wrote:
> Great, thanks a lot for testing on real hardware. Could you reply to
> the patch with your Tested-by, so the netdev maintainers see it?

Sashiko has some feedback. I think that should be checked, fixed up
and then I'll test the v2 version and give a tested-by.
Your patch seems to work but this driver has a few existing each and
poking one bit of it might cause unexpected issues in some other bit
of it.

> > Doing that it found a second race and spat out a patch to fix it:
> [...]
>
> The analysis looks right to me: an interrupt between setting OWN and
> incrementing tx_new makes lance_tx() walk an empty ring and clear
> TINT, and with only two TX descriptors that frame's slot stays busy
> until the next TX interrupt. Taking devlock before the hand-off closes
> it, and dev_consume_skb_any() is fine with interrupts off.
>
> Will you send it as a separate patch? I will run it in the emulator
> on top of mine (same load, high CPU speed) and reply with a Tested-by.

If you send a v2 maybe you can just roll it into there. Alternatively,
since I was worried about the existing issues in the driver I had
fable review the driver and it seems to have a few more patches.
So, maybe I could send your patch, the patch for the second race and
the new ones as a series to fix all of the existing issues in one go?

Cheers,

Daniel
