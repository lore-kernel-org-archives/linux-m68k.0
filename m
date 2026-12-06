Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588695;
	b=l5WGBGa3XKOZjG/NWjMezinFBLzW0o/8WJj3FGqAMv0YGQfglwH3U8ri7DLi6GdHvwuv
	 8iNdu9IzDh0DblRheYOqxJHxJt/inQDZKv00vj6y+/3Op4iThigSL93YKtnuHlV11PSXB
	 /HUJh++sE2GRtUbA+Ew24WO9kqRduhPjVNF2+WFTkaPx4TatQbi7UdZd5ce9XJVxnrZEK
	 eXJv5X7q6yjNrU/LZj+qS8ZcZwvRjBOzrzhLW8NwuNXwa5ofloxfcPJ7f0099ZDATmV32
	 CAubemHmDvyef89rNkMYDqa+hpr0cJR90BqOj1YVI2CDmrT6p34VF8bj5C82jSBAZJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588695;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=t/XtdlvN7Wa7mqy7M+UlrfGsH63zqeG7+7eIUq9g/vE=;
	b=Jk2zReqV5Nuw2+3KqE1QtBkThp2gswweiwYs2nlDxsmxwAOK9jXrWmvq4G59i0oBn8Ex
	 51QT5fdRmh70Qvf2Xyr44fKhE3S0WdCNSI9/NYsjQV7vhw4ex1JYjNk7ZCfRgEGUJWpS4
	 S1BgagonSApBUItZNOhE57xYGjID7Auavjzw778W7RRpr9mJopzTmY0nHMy9Re0hQUK3V
	 dwDIO8HEYObA9f4mBY8dHyzQ948ES2kVbSzTUWb1jM4fy4twJFBINk47n7PSl2FvCD3XO
	 6NHXD6yUX20+B3wnEGxHqPfvzGYVgF1SdU1UyzhhKN/PNKqDwsZIyrcI/Za33cOCc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C802606A33B
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 20:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C802606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so1584957241.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:24:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588694; x=1797193494;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t/XtdlvN7Wa7mqy7M+UlrfGsH63zqeG7+7eIUq9g/vE=;
        b=LuI3Riid7vlD7RE6Wia9P0bG6EAe7BwFREWgJyMRsb5BiH84B9/ZuJXc+FVEncmKmk
         GH6iU5gw1iNH3g/QsU/MnXFzxLWYLg9/FWpaNRzcYpYJBIS9xEMH0xv7SLvCibcCz1kq
         FgFcl/rLlmbn3KZnRVIUnf6zSOkGvfTxZDZaZfVz2CXA+QP8rQEuunkUCgWG83A/zu2y
         /me/+QLAQoTfv5scCRv+dArqgYGbJYnM66GTHmuGiOLUV45oW+lQGurIZG68thRnxaTd
         CXL0K4YzLA+Fdl+/mN6mEh/QXMyKePqVewHRtJgcys4F2gkdlA4TC1MRi62a+/micNsF
         B3UQ==
X-Forwarded-Encrypted: i=1; AL+hErGK+voT1bsdB3dDLrxGSMaKJ1qFPX69kZ6AeBHnVx/XPf3gNJMHGcOfbK5rFXRXVGTt970ugh4qN1BT@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEFDu0lksU0aedUR57FF5BfddKDnRlAEg4BQRCwJMkdvLpa0NzB
	aQ35TPLnjSUvJpljcBS8BU8TzIsUBX6b0I44ieGGpA7zK7Di+mTrNwBZwToRAqa4
X-Gm-Gg: AZFdTZeyiCiV9I7ZIHpZUMXtOKeN5MShV1uHO0EObLxBNvpX6IO3erSe1qLulxTrYdg
	wLdOfATRVDztt7HJZ00ohwfy9DB5P9WFP9PnLyRTj5DVIbyB8hJ1O0Z8VxEUEE1qp7lkjmXhZ2E
	k9G2jF1PXwKb7jquR49IuIDkH7h7O41W0ycMYYKsQ8cUrfV0AnZy5eyItctZUoU7j1JchWNsF+I
	QTm6vVyXl6x6eeSnAesNXvXnSOwQGz+dK1Kf1XVsBv1TukeUDNo8Y11hnQseihXswAp7etBm8/1
	THf1Kvp4FoMhd8dKL2KQU/AhZxV7D1pB7OcKoWRtvVRTpSdGvJwuTWMg31pIsQqebD4wdJvWPaL
	NlGjFAEPlOVXr2fV73kvZNbDVSBui8rAud/AQ2rHwUr/VdApgf6KmpFKtSl+dtF5sScjGZ0q9Gr
	vw263JGJnjWEDdtE+/S3TKUlbBjUUw+uZyyEG7MVTlWBaiX3ZfOy/HHtaB1Uecd3JLwJkEItUii
	gUhy/lyX/Xo6rvB3CE9xv53E2r/b9xUphAKxdL6bVA8/CYneaJ01Xzr6j3Y7D7xHjDVv+CBQahK
	aztrX/K3KQHqY/3gg08xvZVt471xIAC68tDcjdN4yY18+NOAN2h89PA62wPpxxOHe6jc1Q==
X-Received: by 2002:a05:6102:2c01:b0:7a1:f7d2:e82a with SMTP id ada2fe7eead31-7daec89620fmr7502987137.35.1796588694483;
        Sun, 06 Dec 2026 12:24:54 -0800 (PST)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com. [209.85.221.170])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97498c9sm4616272137.7.2026.12.06.12.24.54
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:24:54 -0800 (PST)
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so490944e0c.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:24:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGwu708HxEmBE8M7c6EuXQeqti05iJdnGthZtnxNDf8CZNkMmsDqwx8+TEg3JkQZOGTOeDAhRZMI6gw@lists.linux-m68k.org
X-Received: by 2002:a05:6122:431a:b0:5ea:9ec6:72b1 with SMTP id
 71dfb90a1353d-5f01d1756femr8243891e0c.23.1796588693875; Sun, 06 Dec 2026
 12:24:53 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111163735.227286-1-p.pisati@gmail.com>
In-Reply-To: <20261111163735.227286-1-p.pisati@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:24:42 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU8FDeKGPXT6npYPpZCMa+fwqVzE32TMYVjpuJFRTn_tA@mail.gmail.com>
X-Gm-Features: Aa3M54rK0EYgwdx2KmoQ4FAVKdyBdtDcGAzFLAurAdwFVOlFQPJeD33dgWAqjJ4
Message-ID: <CAMuHMdU8FDeKGPXT6npYPpZCMa+fwqVzE32TMYVjpuJFRTn_tA@mail.gmail.com>
Subject: Re: [PATCH v1 0/7] zorro: add a CS-Lab Warp 1260 MFD
To: Paolo Pisati <p.pisati@gmail.com>, Lee Jones <lee@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	linux-m68k@lists.linux-m68k.org, linux-ide@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Paolo,

On Wed, 11 Nov 2026 at 17:37, Paolo Pisati <p.pisati@gmail.com> wrote:
> The CS-Lab Warp 1260 is an A1200 trapdoor multifunction accelerator: it
> contains a 68060, an FPGA, an ARM co-processor and several sub-devices
> hanging off them. The 68k drives the IDE interface and the RTG display
> controller directly, through the FPGA; the ARM owns most of the rest -
> USB, SD card, WiFi, audio, the Kickstart slots, the CPU clock, fan
> control and the board telemetry - and the 68k reaches it through a
> dual-port RAM mailbox.
>
> pata_cswarp, merged in 7.4-rc1, binds the board's Zorro device for the
> IDE window alone. This series puts an mfd parent on the device
> instead, hands the IDE window to pata_cswarp as a cell, and uses the
> mailbox for a first set of board functions, exposed as sysfs
> attributes on the Zorro device:
>
>   1-3  the mfd parent, pata_cswarp as its first cell, defconfig
>   4    the dual-port RAM command channel and the board identity
>   5-7  voltages and temperatures, fan duty cycle, Kickstart slot
>        selection
>
> The layout - an mfd parent in drivers/zorro/ handing cells to the
> function drivers - is modelled on Geert's Zorro MFD experiments [1],
> which were the inspiration for this series.

Thanks for your series!

> The RFC [2] got no replies, so its questions still stand:
>
> - Geert, does this fit where you wanted to take the Zorro MFD work?

Yes, looks nice.

>   Should the parent stay in drivers/zorro/, as in your experiments,
>   or move to drivers/mfd/? Lee, I have Cc'd you for this one.

I had expected drivers/mfd/, but apparently there are already lots
of "select MFD_CORE" outside that directory.

Lee?

> - Would you rather see the voltages, temperatures and fan in hwmon
>   than as plain sysfs attributes?

Yes please: sysfs is only a last resort. So please use hwmon or IIO.

> - Writing kickslot makes the ARM reset the machine on the spot. Is a
>   sysfs attribute acceptable for that?

Not really.

I haven't looked into the full details of the code yet, but perhaps
the mbox and remoteproc subsystems might be helpful?

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
