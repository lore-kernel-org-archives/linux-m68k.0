Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838921;
	b=FUtitgtuxg2AM33kXo0SQoy3ceWrbmzQvR9ogpRVbxlQIV36MHPhLaffI0+G1mEsBRUh
	 zfAdR7Ch/X/TqWobqgZwkHXibFdowIGikcF+AvwYLvlI9cWFDrx7XZYSKUPrH34IL/6Qx
	 rlWpqbYRZsx+puVcdLy2sLe4G2sgHaFnSgT9aYgPYBNNfEsmUHMlj7Q6/z8eaRYSBiJ1n
	 1xcXh0XxbsYkZGmP3r+nF0k9xkA4rZp9tkCDgQZnqxqPW1vtdlUFFmqvOvoYX8DN4PrMN
	 VAcDjUEcWBui/VpNMMCUyDKJFhmYusn4tt8SLx4Ei/w8RlZtSs04OLhTHLQq/KEAAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o6GDB43ebotyI3ASIsewM8AbhA7/qYMrfAfE31jmBJ8=;
	b=jmF4etFu7LK721NWGu0H9kUnbrGYNBWo83lyWXdRLMpbRYHPcyaDeJsM9v/xVfqgizc/
	 tdIR+whr0RyTNkw+Jlicxotw9+4UazU0QEwYpmzFs3PkaBZGe5l8gWywWlx7ySddVWnJp
	 9NGdmN83NOwmgkuq67gIn1pZ9gbyfYtuxy9VoPCKooMm+2zSunhcF0TmA8NxsfFufnPOq
	 As+QvJg8wTOSce8OCjr2GmcF9kNIUCHZIB8ma2Q+kISAmqfvuAiQXH74gONB4cTLntX/7
	 32DmxevuJYbq250IbPjsoJN6ff+mgynBD01YACct5S7V46IIxvDsUYUrO92mxfHP8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pao7r647;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B45606A323
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 17:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B45606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pao7r647
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so556090a91.0
        for <linux-m68k@lists.linux-m68k.org>; Wed, 09 Dec 2026 09:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838921; x=1797443721; darn=lists.linux-m68k.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o6GDB43ebotyI3ASIsewM8AbhA7/qYMrfAfE31jmBJ8=;
        b=pao7r647EpyJ9CkZ8vWYZXSo2PEp2ae1fgClwhHSZLFpjcjQskf2wy+9yeqpHIUtQJ
         kkQXWgaSu7/kvNNPcG0G6snizBbu4KTnt1MrxhvAGi+WDXbjmA5hPshLYJ/BBJyEmQTx
         IQkWbDk1SX3SpYI28GkiEOOVs1sRRCZck196nNtns3Jf9YtwycY93x9gJuCiC1hPqUSj
         ruVEQ6BB50l3uX8DgOysEb7tEIGM4BEZ5N0XkAntaeGgkfov5U12dZRDJ2xzFTzdbbPr
         F0rlugRzWmhdM+V2OiNGVXgnOCR/C0yzWu4vrL87OHB1tGEerOJvARSayEdqUHjvCcDI
         6nXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838921; x=1797443721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o6GDB43ebotyI3ASIsewM8AbhA7/qYMrfAfE31jmBJ8=;
        b=G3s/PnlpF0rrPWMxd7FhLKHhxUwe4uuA6Rkx3ltnvs5JQfnsLAvLdJM9W1HOavd0sX
         U2s6f1bGXB6xRQYWdZEpo6tKV4WbzUCwGqNECX9nYAD2MNAwgxFdrOwvE6pcCvHSJvl1
         9BOe6YVmJszoFXEo9V4/S7U1cIDRARpW0mwFjKkQ1TVJEV87gUwlerPcQ1B+1SQ+uj0q
         bLboF9aMmqps4kpz1EWElW70aw9BDyWJmb3Or9VQ4T0ivpeF1tj3sD9bN1cS8V6q6ncy
         BUW5FI09TagemzGXQXIJf27Fh1v2qGR9N+uAq3Llo9qJ41SA5p9c1qQb862NmxMG+iIJ
         f50g==
X-Forwarded-Encrypted: i=1; AL+hErFAKSaoVBvDXvnE2+Cts766LtV9ioTrmnaB2WRZnniIrjdbQqZSREIS75HahzF6f+LjEepQGQ1KROFQ@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEJ+NPVsIuLX+EF8DHHSxYjQxv4vKRCrm1B2vWP3u+tg+7V095q
	Fen3SKots5GkSbGpr6UoV8THAVUBuwNoFNwQ5Knqz1aTn9XM+esHl9sN
X-Gm-Gg: AZFdTZcr51YRRKtUAq3bGmSeXyR0nXh4rp/4gt37VuoArjrCFYnL1P8m3Gj98FXACex
	9mEUQcUyfJXqjBCvMkG9oxjwVGNJ/V1oVcIQuQGxxrTmFH1AWBAWJPhEj040QqDOzXXdT8X1DXG
	Qhgov1bubLFIqNpWyFJKL/6X4GH+XIQVAzErbs3UKPeTY05PKzrYFGvwJtySWVXhgnpP4r5ulsW
	s4reAIV4lmTzkaVzkxgc1Cdbicn9jyKV7wAxJlrUDG9uDWr/V3q0dZrGWd3X1RnXIAITjTBEYsB
	G4R+nMXkGGikSNn0oMbFg+p6LqY5pMEmOBjSYCTf+NW7eooSWow02sd4Cp9cUaFOiKkvLBFx1VX
	f0he58UrT64mjFZB7756EKKTVOLJgLdVJhGjC3Wm626ycTnkaW+Esecwb62Kw4uj9wjk+I1RC+x
	8Folihh20rgBdDC+A3Fz2nk/HSqwr6BdFFL7V72pcCaWTCc+iRAi1PJzEuMVE+KIHEw0h3fSCuV
	+hLb4SCrgOUfLNKG0bSZcFQxWBQoXVqDyNX+xs8NBvCmH2UM0N1FPLNaARj0H5YOMCssA7KCFkA
	lzjRoFYmavEqWy3uNuTL0Rzc6CGUgOM=
X-Received: by 2002:a17:90b:55c7:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b86f6dacf7mr3483362a91.27.1796838920601;
        Wed, 09 Dec 2026 09:55:20 -0800 (PST)
Received: from google.com ([118.150.148.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d1e1eabsm269255a91.4.2026.12.09.09.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:55:20 -0800 (PST)
Date: Thu, 10 Dec 2026 01:55:15 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: schmitzmic@gmail.com, geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in
 syscall_get_arguments()
Message-ID: <axmWA0i-STPd8PYJ@google.com>
References: <20261209094848.3559699-1-daniel@0x0f.com>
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
In-Reply-To: <20261209094848.3559699-1-daniel@0x0f.com>

Hi Daniel,

On Wed, Dec 09, 2026 at 06:48:48PM +0900, Daniel Palmer wrote:
> syscall_get_arguments() is meant to return the six arguments of the
> system call, the first in args[0].  The m68k version puts the syscall
> number (orig_d0) in args[0] and the first five arguments in args[1..5],
> so a seccomp filter sees every argument one slot late and never sees the
> sixth: a filter checking seccomp_data.args[0] gets the syscall number.
> 
> This turned up while testing the m68k BPF JIT: a seccomp filter
> matching kill()'s pid in seccomp_data.args[0] never matched, and the
> pid was in args[1].  A filter that requires all six arguments to hold
> known values fails without this change and passes with it on an
> MVME147 (68030), an A4000 (68060) and QEMU's virt machine.
> 
> The arguments are in d1-d5 and a0, which follow each other in pt_regs,
> so copy all six. syscall_set_arguments() has the same layout in
> reverse; nothing calls it on m68k yet (PTRACE_SET_SYSCALL_INFO needs
> HAVE_ARCH_TRACEHOOK), but fix it to match.
> 
> Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> ---
> 
> ** The commit message and patch are 100% LLM generated **
> 
> My setup was testing Kuan-Wei's m68k BPF JIT on all of the
> m68k machines it has access to and found this.
> 
> I sort of understand what its saying but then I'm not sure
> how it was working up until now?
> 
> Kuan-Wei & Michael, does this make any sense to you?

Yes, this makes sense. Thanks for the testing.

I grepped for syscall_get_arguments() and found that all the other
callers depend on HAVE_ARCH_TRACEHOOK, HAVE_ARCH_AUDITSYSCALL, or
HAVE_SYSCALL_TRACEPOINTS, none of which are enabled on m68k. So seccomp
is the only user on m68k, and even if someone uses seccomp, they
probably only filter by syscall number rather than syscall arguments.

> 
> Thanks!
> 
> Daniel
> 
>  arch/m68k/include/asm/syscall.h | 11 +++--------
>  1 file changed, 3 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
> index bf84b160c2eb..ca184c76ef32 100644
> --- a/arch/m68k/include/asm/syscall.h
> +++ b/arch/m68k/include/asm/syscall.h
> @@ -52,20 +52,15 @@ static inline void syscall_get_arguments(struct task_struct *task,
>  					 struct pt_regs *regs,
>  					 unsigned long *args)
>  {
> -	args[0] = regs->orig_d0;
> -	args++;
> -
> -	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
> +	/* d1-d5 and a0, which follow each other in pt_regs */
> +	memcpy(args, &regs->d1, 6 * sizeof(args[0]));

One small suggestion: it might be cleaner to assign the six fields
directly instead of using memcpy() across struct members, to avoid
potential FORTIFY_SOURCE warnings like riscv hit in commit
1413708f990c [1]:

	args[0] = regs->d1;
	args[1] = regs->d2;
	args[2] = regs->d3;
	args[3] = regs->d4;
	args[4] = regs->d5;
	args[5] = regs->a0;

[1]: https://git.kernel.org/torvalds/c/1413708f990c

Regards,
Kuan-Wei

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
> +	memcpy(&regs->d1, args, 6 * sizeof(args[0]));
>  }
>  
>  static inline int syscall_get_arch(struct task_struct *task)
> -- 
> 2.55.0
> 
