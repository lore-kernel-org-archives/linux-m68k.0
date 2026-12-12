Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072656;
	b=euFyAg3Nhrj/YlaTAg8R2Jjx0WCuFoiN3SgGAOC0NHCjSle5nxc+pPPSzTKWoyvlyhjn
	 pMrVrIDhr7gsDXMgUn3rtWpyHgx4Qh1kjvnHDo/b//CYljCw9jugjnumEgdp8+rLHONkU
	 EuJxS1l/8WfXqSyyHDYpxcgrayvsSd8rccLUFO5PwveGi4YenS02pLLxWNqqLYORbU1m9
	 T7H+fq4lTW72qisE9zDb0eJGEzzuhIBYYT9GSpOkSUY3r4n17jlLbZbvA9glBEXwhVrl0
	 XyIfcewqbuizcNcFxkQ2HGkUmNqwEX0Gw0C3xMF3wPMu0YBv881Gty7WsjvpyRQNecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YtIFekH3FirSlajK2zKpNOJyaRzsathf4Q4B/4D7Jdg=;
	b=H1XzexKG262+TVoFeA/wxwlUYc6DneEkBY1bUJWUrBmROMH8FPwAN9kT4PS3tqmR6i0e
	 6lHUXwqsBeyuqeBLHDwI5y9naL5L7wyYH5wijaP9u7fR+b79CFxbCSBd76sJvNyWpl/zR
	 EfxEwR6A/5ysAG6brqaoGm/FDN3ITRnm7qlR4D/m9Prz9cY7CONAxadhxfTsOy1Pusj3v
	 vYuKl2bJPSxdOLeQuINWvHXePf1zeU2DhexXgEyn4Y9ixBKUV0BOM9tLjCfGcIUnihfQJ
	 1/IdxJX2CEyOTpQPF+rly/vgC4F8Sc/Tpd4RAA3FxQ862KZFB0ffVKCnIvMK4d/T5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1yaXvY0;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C71606A31D
	for <linux-m68k@lists.linux-m68k.org>; Sat, 12 Dec 2026 10:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1yaXvY0
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so861839a91.2
        for <linux-m68k@lists.linux-m68k.org>; Sat, 12 Dec 2026 02:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072655; x=1797677455; darn=lists.linux-m68k.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YtIFekH3FirSlajK2zKpNOJyaRzsathf4Q4B/4D7Jdg=;
        b=N1yaXvY0EfgVrns8Hjx5whcHHs3zUzvrFC6U/WLEj7pnooHdttymhRlYyJNeYylJAc
         lIkPYIGJjWZOOqH3mpTLgP/bitsvvAG4tN2naTHD216r2K2CAQu+ezeI3jxmXg1T2DSY
         DYDp5PCSjVpgeyx/vOhJudbouo9QNVoTTiLmstWtMv0o54fH+9zcOpsHqS9ZEMd7qqTL
         3+Vvae5JL2BLqq35GdWem6l8E3wFO9YQF+3CtDsZbukvfNa8j/KQ3s5bj6l9gS1tFCRP
         UnxaBwlNYXvvCGXzNGHI/H65DdkC7FSB32F30BGXzMX1qi9sYhCxQ0lQdG5YgZLYFKe3
         9G+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072655; x=1797677455;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YtIFekH3FirSlajK2zKpNOJyaRzsathf4Q4B/4D7Jdg=;
        b=MqQJbGdRo5xM+4I79zHJiuM2Afylp+ZAkTcv0eUCACQyUE0/GiHw2imO+h2+6yDUD0
         fiUBnzyWSKiZeKifLYBp813sqaWsfKW29vRT/uMiu1tUJT83TfD7K5nJhODhGI1DdrqF
         DU88IkEuI/2aHAY+IEPy/kn8W+tPfjMF9NOoe0K9EFglfKXEHzE51PaZSWqkS4SXhJj3
         9W8OK8LHjpYikudaY1kUKEWtYGdJll+7iiBhG1cK5ZGJJySNZTtGhQR59qfl3nLoNrCx
         dj/3urtdvDQeSB+AhKMG+e2HfCwFcFP/RFhbez3A2FcGuq436UpxjyZj6Z65p++WpvHu
         4zow==
X-Forwarded-Encrypted: i=1; AL+hErHP7z8ZDvGeNzklIVA8lYiBHpM3w1leGHvOrFGk4f0Mgt6yBOadCx+7go+1IyvxWAnteVKz+/Rt+aVK@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uExy8RIEoazT3BEK8yrzWFO7jCZOSoxMylrsEocB+hv7vT37M+l
	Td4u4BAJz7a7P0rK1CDyrgGkpfYrMwsJr8E1/0/FZi54MuzWOLnLn1d/
X-Gm-Gg: AZFdTZdxVfNgJf5Li6wX6WEq3Q4LgDfFTiL6Jszn7A+BTsEAUh5FQT3CfKsJXh7tN2b
	GWQrk5mPYHM2Ebc4lejyyiEuCCkIo7xBGjr0NTrtwsHa4sDqajVsFf5tptOYlNR0UzGxb4wkq5I
	2xa1UdXhY6KTu1a4wvTSCiV6pF2L6K3fNd3ts5qstH70oVSEDT40/lEnfg4jg7rn9tpTXbHh9XC
	r782uUjrqlF39Z7acHzI7nz4/NPSBIRqjHcgf55mTydHROa/AlH4BXZHE5Ekyxz3HQ4kY9eWvD6
	uBTzHUiHFGmogEQasxEcM0FLTyq2Pmb+LdU5Fo4EPRL6incfTk5GGYYeVfZlp49cpJts+S2K1eC
	SdlLFPj5QHakiTmMvQ/5rEm/7/5XRRLZ770THD8jhf8FDahKV+va5wOKWvkoewfjGZLR6toamLt
	zy0XsR+aGPzZnfX34upB4wG6r+32iGCWcLxQB8yFNNzlOHhp18E6aoCozWiKViCzj1ys+xwDCJF
	jXwNrCRhTrQy3lgzc8NRh7cxxXlyLSaVHT/d3ut2LodYX9tFZlDf3+/1ucdRjs6Bp12qNCb0L1a
	EDZDlMnqjaZ0AlDRateEo9x+0l1TjOFAwqT4SJcY3nin5PPCGzpwqJE7vzVrJ6VdLALrBWkWkAJ
	Hp5y6zO4dAVNrtns06eLs/HfNjQWi
X-Received: by 2002:a17:90b:58f0:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b8ea0104e6mr321842a91.54.1797072655212;
        Sat, 12 Dec 2026 02:50:55 -0800 (PST)
Received: from google.com (2001-b011-e00e-51a5-21e7-bee2-4daa-4413.dynamic-ip6.hinet.net. [2001:b011:e00e:51a5:21e7:bee2:4daa:4413])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c5f66esm3287703a12.7.2026.12.12.02.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:50:54 -0800 (PST)
Date: Sat, 12 Dec 2026 18:50:50 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org, schmitzmic@gmail.com,
	sunyiqixm@gmail.com
Subject: Re: [PATCH] m68k: Fetch all six syscall arguments in
 syscall_get_arguments()
Message-ID: <ax0nChUT07xI6SOm@google.com>
References: <20261212021124.3869518-1-daniel@0x0f.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212021124.3869518-1-daniel@0x0f.com>

On Sat, Dec 12, 2026 at 11:11:24AM +0900, Daniel Palmer wrote:
> syscall_get_arguments() is meant to return the six arguments of the
> system call, the first in args[0].  The m68k version puts the syscall
> number (orig_d0) in args[0] and the first five arguments in args[1..5],
> so a seccomp filter sees every argument one slot late and never sees the
> sixth: a filter checking seccomp_data.args[0] gets the syscall number.
> 
> This turned up while testing the m68k BPF JIT: a seccomp filter
> matching kill()'s pid in seccomp_data.args[0] never matched, and the
> pid was in args[1].  A filter that requires all six arguments to hold
> known values fails without this change.
> 
> Fix up the order in which the arguments are copied to/from registers.
> 
> Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
> Reported-by: Yiqi Sun <sunyiqixm@gmail.com>
> Link: https://lore.kernel.org/20260529094023.1428008-1-sunyiqixm@gmail.com
> Suggested-by: Kuan-Wei Chiu <visitorckw@gmail.com>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>

Regards,
Kuan-Wei

> ---
> 
> This is a follow up to: https://lore.kernel.org/linux-m68k/20261209094848.3559699-1-daniel@0x0f.com/
> 
> I trimmed down the LLM's commit message a bit and changed the way
> the registers are copied to the way suggested by Kuan-Wei.
> 
> 
>  arch/m68k/include/asm/syscall.h | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
> index bf84b160c2eb..8a71a6cc2ac4 100644
> --- a/arch/m68k/include/asm/syscall.h
> +++ b/arch/m68k/include/asm/syscall.h
> @@ -52,20 +52,24 @@ static inline void syscall_get_arguments(struct task_struct *task,
>  					 struct pt_regs *regs,
>  					 unsigned long *args)
>  {
> -	args[0] = regs->orig_d0;
> -	args++;
> -
> -	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
> +	args[0] = regs->d1;
> +	args[1] = regs->d2;
> +	args[2] = regs->d3;
> +	args[3] = regs->d4;
> +	args[4] = regs->d5;
> +	args[5] = regs->a0;
>  }
>  
>  static inline void syscall_set_arguments(struct task_struct *task,
>  					 struct pt_regs *regs,
>  					 unsigned long *args)
>  {
> -	regs->orig_d0 = args[0];
> -	args++;
> -
> -	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
> +	regs->d1 = args[0];
> +	regs->d2 = args[1];
> +	regs->d3 = args[2];
> +	regs->d4 = args[3];
> +	regs->d5 = args[4];
> +	regs->a0 = args[5];
>  }
>  
>  static inline int syscall_get_arch(struct task_struct *task)
> -- 
> 2.55.0
> 
