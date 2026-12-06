Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586232;
	b=rPUNvVflIcIWcYGRKMR4Oe/Ntex8Q83pICpn0foEKGqsek7tNd6XJLn+yJWyOxb6SgPd
	 /T5YryBJHzCeAeaBtYDdP/HVEjlc6wBFFMNI+0cELcHvdA/c+f8DSQaeVFxsutUwMOIgG
	 tOqXxuOHfrTAzNEgUN17DtaI6bjkrm78KXvUumZg+hTR1+wM4Kj/CjxecahZ1dpxi50W4
	 ON59b/lLNNdsNOgbqj+a5OXwxLn19/wewUlg2yTYpOTWmjRpCRv7lnmsDzIkugg54mEMv
	 c78APPcwsIqAHP4ocT+Rb8265aBQCSKVq8Sp/HEviUHzaTJ+uqDmpq+Y1syQ3iUn45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586232;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=NGuLqfS7ZDGHgL6v9VU9TG0exAi5KUo2DnZtwvVQTME=;
	b=tfDhMD9HNO3cmcIkugPzMspsxtQREQTxykej6kd1tYlU1OSG0dG6hZpsWn3ybnziVRei
	 qnk2qVA2ANA+4yNSN7L91EPLmj057Ow7qvZpKJZUZaSHcFHxl77cgvfCt45SO7EcmyZWB
	 VRZKW5PSg8q7JStDz7Up+V3jpkdwBNhn+LxoAlyj4DrL4pjvtiYU9+jv2Cv77SXfkRYRd
	 1FIsNv7204h5fxzKWvQsG7+2R9c4D1wyRHQgNeVZ7eDK/mhnXFeyrC1i6Bj1heCPzFc2e
	 k7GbSKIlSIn7amClCRRcz0q1xfjOyQ79AS4ncwrJ6dG79UOYjnHQIpUndkWNhnm7pRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA7B606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9906034086cso571653241.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:43:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796586231; x=1797191031;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NGuLqfS7ZDGHgL6v9VU9TG0exAi5KUo2DnZtwvVQTME=;
        b=hhq+qqjA3mBIYnWtp2QRDsfWHbeqSnxeV2NLcsAhZvk2zu33AwQt+ZsLXYuIs3HjhI
         xneeQsGXpInue9fJM1yC3qu5CGVx6d+LXWQ8rSJCfHClAqeg9VEB66PdGkoOywhPk+C8
         pXpeaRDxKMJCS7wUurN/1qa/sy4JnjbeMmtfoI6ady87Izr2MqYPmEg4aijpZgHg0sfg
         gpogsZGJTBEZf4wAG0MbrlAQWjDw5UEnnakJmaHCdQ/HtTl/wrZc6uilxoV/ocZrCK8V
         f/okmB7m0jiIrIEXi+YilFY/KV5eF6p0NhcxIHiSfhJTum4MlMfnwTsbrdPIA3rGzbn0
         g9Gw==
X-Gm-Message-State: AB4q+uEOs6rzG/K1wnf/imCVzgcUWPA1Oy9orhS/SKcWVZMjLQBInuxb
	VANzh7bGZjrDWF5CDx/zJKPiT0EOglfGqryS1zomeMWq9pZutCq2y8E8oqBKl5Pa
X-Gm-Gg: AZFdTZfZaE/qwKSnhdwttssAJpqgvatVBLHuyyPGeXgIYxxv1QznUgntEQrokUPQ9ge
	lej13ZetfJpvRO2exoD22zOgCY2M0XvYd40w6fIHE4wQ/TrEeNNVEGjvLx0m3/xMVw5isCyaKDS
	XBh70W2ugzjsE6nnc9RLUeXxt06C/CrOns+DofIuaL5nt7yFOgKiNYXb8P5m3Ia1V/fgbEAbVTW
	3oXCGLNZKTrIEDZgzREVKMUkoFqxrVhW+X7/e8xHJzg3JDOlrolwMG+m/3jOiY93TB7DKtOtCyo
	LnSjtRIPd68pDyrXmImC5SsAOm2R9YAnHJUCT74FjeF5z4H5mVsgCDFx7oVqn0Q3HUCxp1HMoRo
	hvwrAJ7QMMW1rBIz/f+RbolpfNaHonV6mvhgIESESLjovy4UWBTJl2Ha40Utl3ZYX3W3O3Dlwjg
	YlQUE/ZJ02BDmoyomEXFItH5DbiXfeheWs8WJviWnS2t2JTeA7QBmFkHbdvCSK1Uf/pr7aL+Kkf
	C5VNP/2G+rBHGSNArMmYGsi80zHSSKZ98G140nHeEXL+NSvxG+Jz5fL4Xv4ojlYVPjmon0HSeeV
	Z9cKY6vMJwGnULHtnVeTyM3uOWXVRhAow+iRluT9vJSdyJSs4WFvnmBGaoOTeeodAg==
X-Received: by 2002:a05:6102:a47:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7daec54683bmr7343867137.5.1796586230843;
        Sun, 06 Dec 2026 11:43:50 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dd2de9sm4052801241.12.2026.12.06.11.43.50
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:43:50 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so707525137.2
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:43:50 -0800 (PST)
X-Received: by 2002:a05:6102:290c:b0:7a1:f980:e934 with SMTP id
 ada2fe7eead31-7daec773610mr6507155137.16.1796586230506; Sun, 06 Dec 2026
 11:43:50 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113143731.167962-1-graeme.harker@gmail.com>
In-Reply-To: <20261113143731.167962-1-graeme.harker@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:43:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX5apA51+C5NxPHSBA4e+iQzoky38y7o8jrohkgSxVRrA@mail.gmail.com>
X-Gm-Features: Aa3M54qxCjrPcEqMndZHOgzXv4xnARdgNjW4cfOJJb1zDIhd6L-K8wqUDSpxJXY
Message-ID: <CAMuHMdX5apA51+C5NxPHSBA4e+iQzoky38y7o8jrohkgSxVRrA@mail.gmail.com>
Subject: Re: [PATCH] m68k: irq: Fix irq numbering in m68k_setup_user_interrupt()
To: Graeme Harker <graeme.harker@gmail.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
	tsbogend@alpha.franken.de
Content-Type: text/plain; charset="UTF-8"

On Fri, 13 Nov 2026 at 15:37, Graeme Harker <graeme.harker@gmail.com> wrote:
> m68k_setup_user_interrupt() is meant to set up the user vector
> interrupts IRQ_USER to IRQ_USER + cnt - 1, as its BUG_ON() check
> assumes.  Since the change to irq_set_chip_and_handler(), however, it
> sets up interrupts 0 to cnt - 1 instead, having lost the IRQ_USER
> offset on the way.
>
> The VME boards pass a count of 192, so the user vector interrupts they
> use are still covered.  Sun-3 passes 128 but requests IRQ_USER + 127,
> interrupt 135, which has been left without a chip, so its vec255
> handler has failed to register ever since.  All of them have also had
> user_irq_chip put on the autovector interrupts 1 to 7.  A machine with
> only a few user vectors, such as one with a single vectored interrupt
> source and cnt = 1, is left with its interrupt on handle_bad_irq().
>
> Restore the offset.  Only tested on a machine that calls this with
> cnt = 1; the VME, Sun-3, Atari and Apollo callers have not been
> tested.
>
> Fixes: 378f7ca6aa22 ("m68k/irq: Vector ints need a valid interrupt handler")
> Signed-off-by: Graeme Harker <graeme.harker@gmail.com>
> Assisted-by: Claude:claude-opus-5.5

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
