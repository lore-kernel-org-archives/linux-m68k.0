Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587566;
	b=zFutWP804+4zO1nHwO/huaK1laBgOp0thgkk+I+1VSJwjapGWezSAs7LDG2PJDU8goci
	 /REU4GSpvEcJrRqYgBxSnQ0AfOHFK+tTdUAXPXxr1DseJwiXCV/5Vtlu1y8BDWecBBmQr
	 bUSp/PYwBMLPPjJMEF87vmZTaw+NfXNpJLrCHcsuF50rzbSXeBxSLMt8T98JzTp4/gAId
	 yM+MVJAzpNgZa9ejEM+YpV7tRMzEeH4XXrWFs+FOrV33RD4se5hj8bC10oHA+WDcpuVMm
	 Dlk4jgYoJnvmzvvF8TyriVzcZT206CMg8JiMwaYJGp0nx7n8ryA72+CtV8ErpO+mw6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587566;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=trIzvuPG0QVVpwLUxvZQyZbUM097roWd/tOMHDeMTTE=;
	b=GQLJnVq+w/h/9CG5pEWNo+SalJILP2831nI24TTkjiIDG0jr3ACuQtaAE+nGf5jzwRGW
	 RjWJVV8PYo1kjyKglq0LpX3105HRjUuzMYU+LlmOSr+tMkGEnaITSKYEeNWqGbCtqkPuI
	 SU5SJYKt4Q7hayCTjSvhrwRH7Um+HPkYtswX9s45KNNIbtO4pvyH1fjjdDD+5NA3bznKN
	 3n8CB2gGL++mfGGfOgvz4kUltXJZyNhCfC/P0KLZKmVTyijWI1Y/FArN93pyHoszxWlV4
	 quQuArHsmzLv0IpaxOHoypUogaMHUx+esoPgekT2bXQFMDnhgiV4mK7Zrntv/Ev6l4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C29606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 20:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C29606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so730141e0c.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:06:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587565; x=1797192365;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=trIzvuPG0QVVpwLUxvZQyZbUM097roWd/tOMHDeMTTE=;
        b=C1F5PdythpMmubZCBfiEJAaQag4zviqht14QBiReWhv+0B7gYA790vKFeZQOA4D79S
         Y1BuJO46IZgayNY/cUESdZx8QOJCQ2rgnotBx0CYYBqOrqEhn2wL3SPiyveWap4K/bVH
         ychuePJbyphcTHK0BoLC+6e25HzPAKFFAdFQVLbr5um28AbmUVS4h5wiyTm1wusar9yE
         cs7NZQD9xNmb7/6ZliM77mP8a+EOOBjKk9TUc46PX+ZVSbJ5JfrvURboYkggdjz8NVv1
         4ZcQKWJM4wD7H6PvOjMhHB+4rIWt5eTLUI6rofKFMArH4LutlFKpIvMQfs+9Q8TYSeUZ
         Dh4w==
X-Forwarded-Encrypted: i=1; AL+hErF4e7afNdngY60W7/Gc2DlrewaEk+ANhi1hdPobawDosNJG07iA/+X7XdWXiTwCH0Up85TDHtJMOd4l@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGMH2aqKn9+0m4tiefCoaiFpidi2QjXD+R/COpWRVt433yJPwCk
	wPNI0DqD9L1f6YJA/X7OP/3jfoVgksCPX5d+0TjkKZh3W4TK0YJRfZ8wAwgLfirT
X-Gm-Gg: AZFdTZcoZPYWLiBB7CyBIH0ldP09oaLL8kjUO1PfYkmNq38B6pa9rfLNc0HHDy8Wyrl
	vMprtUW7nbNqcXwioPadTPw3pSLYXjP8ob3npP0mE3y56DCnsuJAccU6qmKXrp/Mo2fMFrP8cCU
	+XWpgtm18y+Fa9hVmAugFw9zaBpYU5apGzE73VE9psSQXCLa384tDTa0Ew9CFB/cp/92Go42dhR
	33VWEuwwCICvRCnI0MXBRbOY+hivm6zoGxzSceC549Yjjhf9jzKuXLvBMYHxW6TGRFtq4FHO/Zw
	/MZIGWxCLtrq7cCsfi4eDpknojmCQSG8dZbojPlk6UolEGRJi+u28idiqAi/Gs7C/AjABd8/v2N
	xyyposoeG8yTEN5V4Z7NNkB5xs7kf5s+r/WLZUy6sporuOcvC7ZbIQIQgsWHX2HclLW6ad+RAR1
	ZuCkibtX1i2Fr0cVbMvHWU7iMJInhVWMrA1S9SvT0TNM+9k6Er6iWVAHezys05rBBlSXyjfOchr
	dtBssafA4OgRNs1JYji+Kh5WtEALjcgu1osKe9Vt5WGUjfWs5jICc3Llfct31jf7csul4l0r0cj
	MG4pW3ao5vAZTimFyfUjq9pcQsMsvRwPzmKSpgGvy3HI0j47MuOF5eTyealIIe16KnPqyuxXf7O
	JFu4EL+tPvNE=
X-Received: by 2002:a05:6122:4697:b0:5ea:d14a:ef8f with SMTP id 71dfb90a1353d-5f01cf94c08mr6898230e0c.4.1796587564569;
        Sun, 06 Dec 2026 12:06:04 -0800 (PST)
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com. [209.85.222.45])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf678sm5118353e0c.9.2026.12.06.12.06.04
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:06:04 -0800 (PST)
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so526435241.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:06:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVJr9ob1HIU/iLoKk8Vg5W+tPEwjWIxyJ+8rOdEOONm5GMiJ1/tE54ZQWjOSsLPnciewwSWaMJD8Ai@lists.linux-m68k.org
X-Received: by 2002:a05:6102:3f90:b0:7d2:d65f:b479 with SMTP id
 ada2fe7eead31-7daec85e85amr6742492137.28.1796587563904; Sun, 06 Dec 2026
 12:06:03 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-3-daniel@0x0f.com>
In-Reply-To: <20261119123558.2108296-3-daniel@0x0f.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:05:52 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVbpMMVhu+_fydfdh=TykrU02mYq5Mbe0OwhxWPS-XqPA@mail.gmail.com>
X-Gm-Features: Aa3M54pbhYssnQqHaEjwCL76yInomkN40k_NglsxdO20RStVgXhV8Cu563kFCBw
Message-ID: <CAMuHMdVbpMMVhu+_fydfdh=TykrU02mYq5Mbe0OwhxWPS-XqPA@mail.gmail.com>
Subject: Re: [PATCH 2/4] m68k: Add and use defines for 68060 PCR register
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,

On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> Add some defines for the various bits in the 68060s
> PCR register and then remove the magic numbers in the
> places that use them.
>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks for your patch!

> --- /dev/null
> +++ b/arch/m68k/include/asm/m68060.h
> @@ -0,0 +1,15 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _ASM_M68K_M68060_H
> +#define _ASM_M68K_M68060_H
> +
> +/* From MC68060 User's Manual (section 3.2.2.5) */
> +#define M68060_PCR_ID          0xffff0000

Please use e.g. "GENMASK(31, 16)"  ...

> +#define M68060_PCR_ID_68060    0x0430
> +#define M68060_PCR_ID_68LC060  0x0431          /* LC or EC */
> +#define M68060_PCR_REVISION    0x0000ff00
> +#define M68060_PCR_EDEBUG      0x00000080      /* internal state on idle bus cycles */

... and e.g. "BIT(7)" . The documentation has "Bit 31--16", too.

> +#define M68060_PCR_I14         0x00000020      /* Reserved: errata I14 workaround */
> +#define M68060_PCR_DFP         0x00000002      /* disable the FPU */
> +#define M68060_PCR_ESS         0x00000001      /* enable superscalar dispatch */

The rest LGTM.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
