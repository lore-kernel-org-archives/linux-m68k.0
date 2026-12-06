Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574795;
	b=QNz7Ic9TsjH/DqpbWpedK8bKzoOSPvCT9OV5Yt5uDe35lVyrlLWpMkUJQopKuU1+vCYU
	 X4vzxDD+ivmO/bcno+XycVAY0van/AHhQmoeu6Bg1af0MoCWJ+noa2Amc9yXQlHj+5nv5
	 viEHDDJTWM8l6hgSX70/Tb87ILXrtDl5YZJWhhTQH74RCh3cFXg9JbV2vk9dhfrm9z2UV
	 l0W33LuIeUSN47uT/7N5yyodbpnQSRCgehY7IRvzpmOkng9E78XL9QHlMlOE8lafdHKcS
	 APPDTM084Ednyj7qYGw+geTbzKYdFHQKWAflBGvlRTavhxFRUyX4ydHOEdLoZiF3wKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574795;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=lir8I9xObvyi5ybDTV9/grUp+alOPpIIkbDhL5p9Dgs=;
	b=b3Ne6ryhg64zc6CvQz1pW3PE+LmRbxbrPfjBzBB/+r4tlmhZR/eroSf9BrJ/KvA/sEsk
	 lBuYA/T2q3JRYaCFz7kk0y8xPKZyIORM8LjP/LV+IGLbLtWEB+tVt8Ueif9YpdUW6OYIP
	 VZa10JPWRWf9vilAt9z+mcBYm4BV2+ajk0LV6PufTJ+ikS6OWb/5bxVmS0vU+PZZ5PbDZ
	 71VJ63t9lO8oslFK7e0YdBbu3wiQ5jYv0BNMrtHCBSx0qAgmKFN3tkQlizCYyLAzENstw
	 bUQkvM07f4H963PsroCyfuF/aB/jqA4Cyf8eAcRsAs74ARwySqLFXIZxwAc5+U1v3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73B1606A31F
	for <linux-m68k@vger.kernel.org>; Sun,  6 Dec 2026 16:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so21715e0c.1
        for <linux-m68k@vger.kernel.org>; Sun, 06 Dec 2026 08:33:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574794; x=1797179594;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lir8I9xObvyi5ybDTV9/grUp+alOPpIIkbDhL5p9Dgs=;
        b=aCUuB3ljm7DT74WFY9ULtX1lYubcAdfSNBBge0fLmGNvHYhOi6ue3+RPSQGrhHtLPD
         lC+Q6xd5M9lU56J6J/9PvC124JP8jWCeJ3ficy8WlLsFAPdzEJmSLP/OK/7wFB11mUgl
         bHQD26YW/mJbU80Z2FXkrhPSOxg1R/ZPbZyQlUXD40sMMekG0nTMXhNInrspCzx88PlB
         7igur+H0O+Jq0L+7Ei6i7rnHfK4TIoW5LC98hLwDLmVySSQRmwfpQRhr8EWyFacosaKB
         XLRjPLy0B6bvdqYz99IIKnvDemjB/MuAEtDqGxoI7r3qJa9smbAZToy+knCOMlPEfaXF
         vp4w==
X-Forwarded-Encrypted: i=1; AL+hErFNg2dk2wHUkOOAaZR3Z1PG3o3/I8vx4ql9bkXzbCshMy83Uujc5KtPtrO+9oyVfbXvwR2As7rweCne@vger.kernel.org
X-Gm-Message-State: APuU4Z+z+77Z4tHZXgH4eVQr6YH8H26KY+QgBztbOeaST6WCira4om/v
	W+6Xo17ZZkyfvY+JaWXD8XbOpqonfZ3hwixy9HH4GPbiUFV0X1U52HHGotJ0RRCa
X-Gm-Gg: AZFdTZdyn9BgOl7xiak9UR2OQ4w2MYD40jRi8n9QZhMJzEAM5sosd6PW/kLxpssFkWh
	VwX319nxLIu9plI5TxCVLmdVaiEMe3lAuPW/HukwlD3lr7DKJZWssIgmItKMIO9sRcFHPa49lNk
	ERwUezM5Vm4r2/cffzL+LTbXMcNzFoGmYcdC1MVoSsyya2hPMFBkJMUaUoxt7zb3FLySIX7ayPm
	HA8RL6LVEJFMudY5aiDava2iGo8UIRbykTMbe4uAuJ0/mgJKI0Gd6SDj7nntj1FzLzy5n4XWndj
	J1oO3dvrel2JSrtATAZtA+iYEi3Gijs5mgwHSI3/nbdmND6kLJuw5KXdyQVggIJC8xg+LQzCeSU
	TbWK6yNyIZfGjFXL6+Hvqffc4l3XyYGj70AM3sbEiU6IGwPYrIfhg4Zg3IgTeUVToP+aBp+bsci
	zKy9ZNE/SAgpEmc1lviqfHhrjTq43LVzvmDgbwxxhd75yTMXo/wB5km/Gcw3yd+lKuwnnUClkUk
	8GNqhbgebYb5iONtY0C3TC5bgRz+oQZIv0UcsWi4jyceag5BnXIcsE3TKAPI90wvZgL0s+hV0g7
	tymrw5u3nbyDKB9sWYdWQByZpzolU5V8g3rU1oG1gXzESud2IQuhwi1JfmBnoWVbQTMjXuxNCem
	5qXUtmFdPrks=
X-Received: by 2002:a05:6122:2889:b0:5f0:3a4c:dc1a with SMTP id 71dfb90a1353d-5f03a4cec2amr725737e0c.17.1796574793734;
        Sun, 06 Dec 2026 08:33:13 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf5d0sm4738356e0c.8.2026.12.06.08.33.13
        for <linux-m68k@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 08:33:13 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7cc91ddf447so767589137.2
        for <linux-m68k@vger.kernel.org>; Sun, 06 Dec 2026 08:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0lpuTr+bnMDuushaVCQMyn6NsjQJYZjZnQKYCmm2zlyUKsd7G8Hl81UPGswF0uqIfm1y1y9i9gJKA@vger.kernel.org
X-Received: by 2002:a05:6102:5345:b0:7c0:1d48:b2a2 with SMTP id
 ada2fe7eead31-7daec89e984mr6534672137.31.1796574793089; Sun, 06 Dec 2026
 08:33:13 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201164021.1170152-1-linux-dev@morknet.de>
 <99f5d4890e592841187d73efeb7f4fa5@gmail.com> <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
In-Reply-To: <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 17:33:02 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
X-Gm-Features: Aa3M54roNVGlB7dzD8HAbrGXXDdUpE9NEVRI7blX7wNsu6qQeri_D96ezDBAMDc
Message-ID: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, 
	linux-m68k@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Debian m68k <debian-68k@lists.debian.org>
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Wed, 2 Dec 2026 at 16:53, Steffen A. Mork <linux-dev@morknet.de> wrote:
> Am 01.12.26 um 23:10 schrieb Dmitry Torokhov:
> > Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
> > console keymaps working, and Roman Zippel pushed back against switching
> > to standard Linux keycodes when this came up again in 2007:
> >
> > https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com
> >
> > It has been the driver's behavior for 20 years now and changing it will
> > break setups still using existing Amiga keymaps. Unless Geert wants this
> > change, we should leave the driver alone.

> IMO we should rethink the 20 year old behaviour since there is no
> scancode mapping in evdev and X11. So X and espacially xterm is unusable
> with the actual amikbd.c

Unfortunately currently I am not in a position to test this.
This definitely needs synchronization with the distro people, as
recovering from broken keymaps is never fun.

BTW, which X server are you using?

AFAIK there is no more support for non-packed frame buffers in recent
Xorg releases.  XF68_FBDev was removed ages ago.
Same for KDrive/Xfbdev, which gained non-packed frame buffer support
just before its early retirement.

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
