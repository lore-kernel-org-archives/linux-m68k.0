Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584444;
	b=QjZ8trLGYZ0hAjdSdXXcjp5xPBVjLoJH8H8G2aUnf8Ig6g2PHAw1W1kSTglY2wqmrdoR
	 shlnon4z5OwB75WqAZz8rDXS9AbY3dcd7/kC2q5uLE441QMQb7FMcKLNAG3R+dj2NRdvd
	 mCnu4rs+MLJnepoMrnFDhI6LzD5wpzy84EKWXsFM+g9gzl2o6ALWnj7h7thrZWWobS31k
	 mLEgPoEGLrnytZgWyZoQvqz9l6fCa+0S11xb6SrSjXSPF4s7oe8r3m0p3eepZtRKHwWMe
	 BxT4aXl6N/apOYkxprEhFQSweJksH/1GX4LMYWNeWx+kVztNdI6vr529HomcHhFIj1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584444;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=U7r6rNdq04OEqeXkgRXyUuKy0Pa+qLTU8CJOrh2XfPQ=;
	b=scE6WC8hiqjOVl4gqoMoiGVVT+Fuyw2tKyIGcupUMxwz8j1MMCyNq0q+g9ZSb9GzWI1+
	 9b82d5GQquXzpTctKPTQx1hcMEz+gVk3FwocUkh7dxAUp9MtFYThbLNYb2Jyke+Wi5Zxt
	 Kw7RX/Vr8q2TaeXD6VRwbuQ8t85n/rPR9EIAU6pxGip1GtoUhC1FUFaiLjxFbXHVBjyYV
	 NjSrS0IQJm8YwyW5AgMJFpNDfO50jrPKDxS4Ahhf4zQNgUF+9oOWQOJEbI+3pGp30wGmG
	 WOor8XLXxXxO7cPs9baLlk1EaLcwH0yNQ3oMEO6UvW2RRNwmWP3md1qIJILES/CLh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68404606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68404606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-98c7798ce74so515551241.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:14:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584443; x=1797189243;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U7r6rNdq04OEqeXkgRXyUuKy0Pa+qLTU8CJOrh2XfPQ=;
        b=j8eVfFF9iDbyP9H5E/aFBAXGX4cpMmaPsRpYmkEPVonXbFwp+3dmuFcHwEE+1S7DWO
         dD2mhOhurY4ckpW5nuOBkK1VAb6SH/mnK1HPUd/CZxYQ531iJRvV0mjbAlWlAbEelhKF
         tA26DnLD0Jj+vjn0Wys0INV+d8RBUQI5PnwI3xCN44TbiOgs8HkIk3enUdTRkLewe/q7
         4eC3BZEnO7ToxHG38Z05emlehlUFA3v+JzHKcztXcjbPKlpK+zpESl8Ryxz8rsmnxzei
         qD+TMb2fmOf9tscQgq602IqV4XmMF6OIHHhTvw2m0YhrZG8TdgNiKE3fijee+yFEEMyZ
         MiHA==
X-Forwarded-Encrypted: i=1; AL+hErFXqDGJ6sjlimaq0TJSEs3b+Rv61+e0QiSrSEAZKtsQTrspNObofHDGTPUsxymi3g9LrQUJbd+j3Ikw@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uE7l9k1w4+0KRXGWO91TVl9WDfVk11BhMQ+cgsMnAG1twyTZ+YX
	2fWfFok2byglBQFGZsAlFLQ5YGPFeyFIvmlVWv4KGePUiJ9xKxPXy0FS+Dxy9Oyn
X-Gm-Gg: AZFdTZeCDNuBzVr1d8GxCAxnGVWsYK2jyetGSrVfkcyb/Vy9dIX6usRI+8PZDNON55T
	xa8tdsN2urhZM7KAVvqJSU0g3H/QPAap6JMzaUWSTbgfmYYnM+BNr+FO1Nz9Wvz1G+Www0v1iyy
	ScZU3s27BzMIO1dnpZc2ZzZzO6F9hPgDKkSwZhkIzsRi/ynyzuA83HGFNadLTJFCFZCynA7wba+
	W67aGH8BZXE44FIJrZAcbLh9nZE6n8PU81YKYhAsN5hcwKWGis/69oMzq0IoLuLmeNjeyyJO3PJ
	bGCQZDsD0mfDQCX4jVzcJtuWQkhT18kD6GrY+dMRT8f6YG1ldKHCyBQiGa136++bNDRnKuUejVx
	yPxrGMzgeCGEOfd4YqoL5z0x20a0S4r92n+xVdEJNkH3vYBNGaWDCCqzF2vKICsoNPH8FXAE98C
	PDxXiBZ1IhsCWC7Oi2c3HioQzEUPt56YlY5qTQQJHlzapHb9dsCvyDLFaRiMZaLjhg+f1hUJ9VJ
	Xtw6pq30MI76X29gllk+zw12+qYuysSIi3aaqbELE3KSXjHnh3MAjWHDqvVD3ca46Gfuw3lA6kz
	x28dHfWIDr8woXD9abt0ybPyEkUkelml0JVhl0Hy+tgfWOJWvhv95UMtFezD8n3hbA==
X-Received: by 2002:a05:6102:5047:b0:7da:dbbb:2e3a with SMTP id ada2fe7eead31-7daec7bafe6mr6549486137.17.1796584443362;
        Sun, 06 Dec 2026 11:14:03 -0800 (PST)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com. [209.85.222.52])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96977ecsm4806911137.4.2026.12.06.11.14.02
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:14:03 -0800 (PST)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so520263241.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:14:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGND58XNKOqclWYqkqjpWuN1rgTQxBFbsvOauzCutM3E5zmIMQBk864DNwmkKKhYa9PxRfZJZU1xTIC@lists.linux-m68k.org
X-Received: by 2002:a05:6102:a19a:10b0:7db:1890:ba72 with SMTP id
 ada2fe7eead31-7db1890c03cmr761676137.14.1796584442724; Sun, 06 Dec 2026
 11:14:02 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106233105.281683-2-blum@kernel.org>
In-Reply-To: <20261106233105.281683-2-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:13:50 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUCtrTDd5vHr2mEDiQ=HAtqT7HUYtMAj1WvQjQWA9Miig@mail.gmail.com>
X-Gm-Features: Aa3M54rv-UzaikGZDKvja-fZkjXmEkUjusAxmuu_rxdYvgMsti5pyfvyZyUftiE
Message-ID: <CAMuHMdUCtrTDd5vHr2mEDiQ=HAtqT7HUYtMAj1WvQjQWA9Miig@mail.gmail.com>
Subject: Re: [PATCH] m68k: atari: Use strscpy() in atari_switches_setup()
To: Thorsten Blum <blum@kernel.org>
Cc: Michael Schmitz <schmitzmic@gmail.com>, Miro Kropacek <miro.kropacek@gmail.com>, 
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 7 Nov 2026 at 00:31, Thorsten Blum <blum@kernel.org> wrote:
> strcpy() has been deprecated [1] because it performs no bounds checking
> on the destination buffer, which can lead to buffer overflows.
>
> While the current code works correctly, replace strcpy() with strscpy()
> to bound the copy to the size of the switches buffer.
>
> Link: https://www.kernel.org/doc/html/latest/process/deprecated.html#strcpy [1]
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
