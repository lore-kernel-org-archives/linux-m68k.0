Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588030;
	b=VHnkrgXdLEUWcsw+myw4Pp/v6HkPVDuv1/pZnDtwR/0QELlXMmRwX1jd1PUHGHwPc0P0
	 SIAvG9DYEE7JZnjiSF0L72lKYdwIyvRiougxiMTxuEgl9uBKAxnewwnUjrRtSGxjO3PVj
	 XTz7Oxr925IMWrZeDyVIa1sl02BekNP9EzxMBJVwwGyQQSJO0xuZD/YA57yNkN3/jMaNV
	 S8CcOCWGTWPmPk8YFZT0oA54KRMej5AZpBjeHcXbwyIPa58LOQzNEvWExpEMi+PPUqV3g
	 VbVerRfrHu1reYDoN1Z61MLDAS/5TzqeA6zelk3V74YChmwnr3n2XYlqcCwp97jnvXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588030;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=IFumU1WvN60uCfgZwPL7bbHhYTHbGy0QB0zfmB0Gve8=;
	b=TZjAPpbjiCOOfKR6U/Uy4JHzEhDhX/4MsRGV740p+2IPHZGzyC+qaycV0Yb3seyBiaOy
	 a8nE/TZUVcb15P2rpQTwE7C+78/lOv1VJ1TsNmnpHEwSWOnRSGQThVElwTcgxvNUxj+A2
	 nD0zjOObik2uQuG5u0rXG+nO1Jr/TfWoCpkkVb4+PnqC5zMLfdKy+ho2dnG380lI7Nv+i
	 kZhmbk8YX2Ubd0b81TQnM56Y1H6kRrBEvxBUaEPNTE4zU5Fmt/fE4U0+wVa9YHjRkIydS
	 2Uwo2MPc4lDn07C0xwuq1odHjsQO7pI+CYHByBbyZKjzlFYn90IZnziUEz90+hjs4Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C0E606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 20:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C0E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so488141e0c.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:13:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588029; x=1797192829;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IFumU1WvN60uCfgZwPL7bbHhYTHbGy0QB0zfmB0Gve8=;
        b=MiCXF8ky0rBU9Dyc9wRrcmoKM6MQUeW3dy+/HoADNfyRbt7XulG3ko77Dbv7NqeA7U
         oEJTqJryY/57vx04RV7/Ec2wlyIvws5/3yG4omfT1G2lGBEW7KHAe/eL2FEydQBhb+dK
         NxXSuh9J0irhEOnuPReQ9CYJQQ3tQ5ryCTHuOUrEtRvJXhO3cYB5IUgFGfwv2LLhB/Cf
         gfjyLJ3eQdLBVIoK5D2sWiXQU+X+xQlz5CdT7Wh4j+Y2fTq2qTp1gBMqZwwvSishJo7K
         WM19L/L20GjxgdcfMEmV01jRAvM8kWVXHgZZJbguapvXC6/+jdIrYuUuzALoincsjStG
         JmRg==
X-Forwarded-Encrypted: i=1; AL+hErEA0Pff1aISEk/nKfdqTXDU5T/LFMV4iRkeSyc+E4fWADg+GEEKL9l1beE7UOTuARae7TkKgcCo7Mj2@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uFp1s0xGSQFl8CmAdI/P/coJ/3wsM+oQqPTapVSQH+HKPI9xdDx
	naS1sPt9LBFiEMANgPxKbvvvvQv6DZDC1aoz/9Jl5/s/LGBRHZLbwMRGa5b9Rt3+
X-Gm-Gg: AZFdTZeyRnPF7ADxU+uoDq2csCdUaE6zjDMIQNY1wIyqEyvkGH5dTY/svnwsVsPrVrW
	mmWwHPgbVEUjqnSKF7RBPcoe+LsRSpuzJmtYDGlB5nW8FdAnIcsv+081aVIyQNqeaXYc6ID+PKO
	7psLXvBEQEPiRnUwClEhrsL3hVDrGVTd8ivChG2NC86JDuOnQWExr0/do/8J05d+KCcpGcN1SJN
	+Xpbe5Ull+vqcf1h7wKqT5WY4YnI5U3eSZ11KSBfROh8aT+aYf8Euhe0tR+ZlHVeCEwIR9667MZ
	aR3KbesgKqN39hF773MUC4LIXs4wMkny6tUwEvygFiOcYBwM7POuLVSEvWLCwVWnvGD0PnqqBHh
	E+7K4VAvyptew+9Fw+XdKSd7mMMjTnpGueNe2FnQLzlAUM1Q7uOCEtgV91F15YQfiB5vKlcwGLM
	8RLMu4r8Mat6k2eOOQ+rmgL3HRyfoBh9S2b3IN9mJr4TpsDviWuHN2+lNw+zqtYehxz/0sRCStw
	pfV2zmf9LTeN8jDUnIR6rgEWEm4gU5xUkylLOGuHsbKaZE7HQ+by+TMEOAIhh3ksigZR5FtbeZ5
	bfe7pjO/xAc8YgOyVP9q3zVWpzPBgOucaASLChq8riOEY3vrJn73jsiVVhDMxfDYqEHNeWiqeY1
	molt9AyrSaVnxREU=
X-Received: by 2002:a05:6122:8f87:b0:5ec:d5e1:ee47 with SMTP id 71dfb90a1353d-5f01d0ed4a6mr8318443e0c.5.1796588029354;
        Sun, 06 Dec 2026 12:13:49 -0800 (PST)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com. [209.85.221.170])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d0ed295sm5331853e0c.0.2026.12.06.12.13.48
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:13:49 -0800 (PST)
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f02042fd22so1234599e0c.2
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:13:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2NjXzUjVI22BGZVNspoKT/5wXm22sGGYk1lAaWzxey7AwbM0o3s1P597xnNfzPZ1K9O6iB+fYpIfe@lists.linux-m68k.org
X-Received: by 2002:a05:6122:8b87:b0:5f0:18c7:6dff with SMTP id
 71dfb90a1353d-5f01d10d068mr7813253e0c.13.1796588028749; Sun, 06 Dec 2026
 12:13:48 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-5-daniel@0x0f.com>
In-Reply-To: <20261119123558.2108296-5-daniel@0x0f.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:13:38 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXEjbxPJ84tcvYQtwZgUEqCkoKuO-uN9c+SgFGCq0Z04A@mail.gmail.com>
X-Gm-Features: Aa3M54pI-U1wORFs0DWOdDv58paRuEGqxVRdlko7GI-H7hkb3ZVeJHN4BzgCXjc
Message-ID: <CAMuHMdXEjbxPJ84tcvYQtwZgUEqCkoKuO-uN9c+SgFGCq0Z04A@mail.gmail.com>
Subject: Re: [PATCH 4/4] m68k: show the 68060's PCR in /proc/cpuinfo
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,

On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> Add the revision information etc from the PCR to /proc/cpuinfo.
> This is useful to confirm the 68060 you have is actually the
> revision written on the chip.
>
> My Amiga A4000 with a full 68060, revision 6 looks like this:
>
>   CPU:          68060
>   MMU:          68060
>   FPU:          68060
>   Clocking:     49.3MHz
>   BogoMips:     98.71
>   Calibration:  493568 loops
>   PCR:          0x04300601 (ID 0x0430, revision 6, superscalar)
>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks for your patch!

> --- a/arch/m68k/kernel/setup_mm.c
> +++ b/arch/m68k/kernel/setup_mm.c
> @@ -451,6 +451,16 @@ static int show_cpuinfo(struct seq_file *m, void *v)
>                    clockfreq/1000000,(clockfreq/100000)%10,
>                    loops_per_jiffy/(500000/HZ),(loops_per_jiffy/(5000/HZ))%100,
>                    loops_per_jiffy);
> +       if (CPU_IS_060) {
> +               u32 pcr = m68060_get_pcr();
> +               u32 id = FIELD_GET(M68060_PCR_ID, pcr);
> +
> +               seq_printf(m, "PCR:\t\t0x%08x (ID 0x%04x%s, revision %u%s%s)\n",
> +                          pcr, id, id == M68060_PCR_ID_68LC060 ? " LC/EC" : "",
> +                          (unsigned int)FIELD_GET(M68060_PCR_REVISION, pcr),

You could avoid the cast by introducing "u32 rev" above, also restoring
symmetry with id.

> +                          pcr & M68060_PCR_ESS ? ", superscalar" : "",
> +                          pcr & M68060_PCR_I14 ? ", I14 workaround" : "");
> +       }
>         return 0;
>  }

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
