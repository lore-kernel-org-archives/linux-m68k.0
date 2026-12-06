Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587036;
	b=wtUnZh7a8t3os+bl8gpZnhZ9QA8Dp3yY41tmrHACPzoDeYsbFGSmQ/eLQ1QWfdIBGBFk
	 MWC2NKo4JZUIkCgQ1zBB/VgNIuKjycbou16IhoV35ltUMbXMjLibFqRDmrldO19tXm307
	 4FTpmsrdNlwv8KNzY1BoPqwea4dv1bCAy2P+cjdofPrpVUdgNTTH1gz1CL46SuRVNXN2L
	 Hy0SIWh7o6phojnmUUwPEwwklzFw89W+GQQ4AZzGtSDN2GGEoqRHcpfCLp2eGdH8RmPLq
	 GrfYp6zMa388NICd3mPxFFaJu1MPnq5+BI721hLdMsV4JZIiH1HdcoFS5GV7MqV0ppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587036;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=jcCuquLWrzOFKkQM/VEArHErqXMb2gvxEJjCHjL/Vtw=;
	b=MmNXmtOKWQiexmCyzdwBlseL/3tFFVznemCqzYddMdSNzM8DqqnZL+ISIm7N2cYssR87
	 qIloQBbG88erZdRZ5c+NUt8cSXnx/harYN36Jmd8YdPJWsNwiP5dbvfkZfFqJx6uJx/vO
	 Yh6Iq6+Tp2hkwcm+37jh4hREOTDp4xWezOTVx542t3OhOvP2Bsts3Xge8GgVK31ckc/Ek
	 YCp1fpSXLn5wtoVyagCcVG9rUBkdS/kayn+j7hw4mX/mvyXtn792wraqUJn3wbW8uyZ62
	 zT8MuubP6vmN3M2xEb7Ab1tCejFg3GEFC06H3pKwigYj7ee/WYQH4FpbfUyYFGdSiSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A441606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A441606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-77bf892b496so829506137.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:57:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587035; x=1797191835;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcCuquLWrzOFKkQM/VEArHErqXMb2gvxEJjCHjL/Vtw=;
        b=kY/XBSVjARg8QcYlnVEFg6yqKpxD0jnkrrNP+0AK2/RAZ1fIv2JUOWTUesjIubHi6O
         Evi6dXn8fG6YUk4CK/eWKj1wRiOX70DoxL1BZgALQp19533DpsljFiqlPUtXxIlz3EOZ
         wT4IpJCmJtkmUVInkPWV+rWl48lxQ8JiWjm+IKHJlmBaTdwpbPnTdTd02cyr38O2ctkD
         cJrmPZZNcZ7dKOMegB1e7R60dAvpRm7M371VOL5YxdEdyP6SPBvNY/GMzu2E8v0vtkQZ
         OFtFdJ1DOGWbqCOvwgoBQ2F2iPs22u13CEceUu3kZW76WvzvlvEWJSqwU4hqy2CLEKa/
         e5MA==
X-Forwarded-Encrypted: i=1; AL+hErGfeKQAnykFTGsHGstPzEDCxok3u6slApPYTll/sue2+01aME9rPrQgs2u6CA1yqCDw+6luyTcuzQfY@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHGH26cNWR34TQaV+yo0kG4+09N11bz+qTc3Wkz3v2/offKWSH7
	H3b9XQmJYLKuaOozl5a042ISkJik0a9W//dF9kerQiKeos8AMVgq2q1zpIoTTlTy
X-Gm-Gg: AZFdTZd8Nz7OePp4qV5ybJPuEN4KxmOl0DdZCwrKihr10muX8rHzt3ecs6EJ0Nx5iJF
	HXorA0iU8lqtI9zyTlED85sAJqyAddA2akzzAEcgPEx7v9yxqiky+2VHIToW9Ave/E/QypKhJgw
	X76TA0SG/HZkoTxpXsW7v9SA4MS2yNqc1lNs+rKPePtZ+ov08M4V8WuH3UnQ1TsWwzM3VFDUTlf
	eJzTBoSlRUEtWrKrPrDiEMzbk+VBDt2drZZJ6RkPVxhr1YQwEIuF9ugFYQ1SCvP6cwcLRo8C2GK
	ArxssQwxqzVcjB6lEvYEktIiHaeNGQi14qaBq24ZtQUiepV68Zx6tRd652erZB/6McIzk51upI/
	Y5qijDR7dmw0ro/aPMydtkSsGnHnirxKYtSwzMxGs7cCoGFlFqU3drcsmsEdVCoIHjg+EwVqLuQ
	6Ch0S+r24ijJjDGLMcFo5kf4NanBg41rT30R/5EXDIlMYk0C5lYkgZ4kG2yjYwiqhY3rWdRZvdu
	Z7XnbjeSAT/gDKbLD5QfqBRnySTuhJ54wQ910PiBwCkY12uT0cIe9beYI8EVtsL1kwglzAbtje9
	+wV+ecdHKTrBwtzR2vPAAKKNaNkLjQN//Ahe8z6a1ECiP3TimpK5wI4xWdx7jpFyPQ==
X-Received: by 2002:a67:e116:0:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db1b356705mr967149137.20.1796587035143;
        Sun, 06 Dec 2026 11:57:15 -0800 (PST)
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com. [209.85.217.43])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db9134sm4017437241.7.2026.12.06.11.57.14
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:57:14 -0800 (PST)
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7d88baba78dso799260137.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:57:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFQxp2d/aZ0ystilbms6q/FJ1HS56NghPzNfiQMjPZaX4nkplGTeC5xh0svehrH+eiousSl4+LOmvxZ@lists.linux-m68k.org
X-Received: by 2002:a05:6102:2c14:b0:7cc:26e4:1943 with SMTP id
 ada2fe7eead31-7daec8a2fd6mr7212721137.28.1796587034575; Sun, 06 Dec 2026
 11:57:14 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-2-daniel@0x0f.com>
In-Reply-To: <20261119123558.2108296-2-daniel@0x0f.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:57:03 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
X-Gm-Features: Aa3M54rcAXMw0rZwJffwbSy-glAQXMAm3qcmRaUI7NEVxgJlq7sgP6qfEfYqQVA
Message-ID: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
Subject: Re: [PATCH 1/4] m68k: Add and use wrapper for FPU inline asm
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,

On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> The assembler will refuse to assemble instructions that aren't
> supported on the current "chip". This includes the FPU instructions.
>
> For inline asm blocks that need to use chip specific instructions
> we manually set chip to the one needed to get the assembler to take
> the instructions and since chip propagates to all of the following
> inline asm blocks in the same source file we set it to generic "68k"
> after the instructions.
>
> The problem with this is that in a kernel built for only the 68040 or
> 68060 "68k" doesn't allow for the FPU instructions. Currently if the
> above pattern happens earlier in the same file (maybe via an include)
> chip will be set to 68k and FPU instructions will fail to assemble.
>
> FPU instructions are a bit of pain because we also need to consider
> coldfire. Coldfire doesn't want the same chip as classic m68k.
>
> Add FPU_ASM() to wrap FPU instruction inline asm and do the right
> chip dance for classic m68k and coldfire, and use it in signal.c
> where the fsave/frestore were duplicated for coldfire.
>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks for your patch!

> --- a/arch/m68k/include/asm/fpu.h
> +++ b/arch/m68k/include/asm/fpu.h
> @@ -21,4 +21,10 @@
>  #define FPSTATESIZE (0)
>  #endif
>
> +#ifdef CONFIG_COLDFIRE
> +#define FPU_ASM(insns) insns
> +#else
> +#define FPU_ASM(insns) ".chip 68k/68881\n\t" insns "\n\t.chip 68k"
> +#endif

Yeah, an alternative would be to provide static inline functions.
Easy for fsave() and frestore(), but much harder for fmovem*...

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Greg: are you happy with this?

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
