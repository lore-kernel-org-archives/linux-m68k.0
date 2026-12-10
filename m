Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861836;
	b=zLRzxlupHBUAKiZVVRLwWRehhhnv4N3BXUuooZ7bl3EuFdmGfmZGZYjEWT8je52XpCI0
	 34KS7FHYBLCQdZDhzYL+XhqGFOGQ1SJ83JvAndhXWmb7gCxAulgp8Tdb57jEkQe8dt+75
	 qmwaW910hCQeeZy4pnJ7zDpFjgHOYEFKup9Zk08xb3BNHZdiSTAYp1jueOrfQwlmJ9abL
	 9FHPxUYtem0q6LCQm7yulZ74QuHvPinOCTE5xn2l1egxwD2SeSw0ldSdQns9nMjyiRPSi
	 OrDjYEcR2icjHo/ocuYNe7TaZuyn3GVuYHzW+7soMruVG9onoUdzg3zBN/cetFOHQkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8G+Wb15ED7FGEENotYUjVyuwOyt2+9utfa1Lqu1ZynQ=;
	b=xJZtGpxtbqpCJm3gYg5pzhJled8jZt9QVJgU/bcmTRauN9Y9jKmVO6Qh5o4bAcLouyig
	 qIqis9lK4hq5TjD1pGRPzDvJ5o/uYnWzHNHhXicAyMNaG3EBSti1P6/ei1y+glolGoxA6
	 zuBMCZiNXXiW2gTKUJoYl9Ic0ZAOp1EHNHgKNUZW6WpIXLLDQXrSV4YjJpSQAdmw0njHW
	 4z+qqxBj786TQMGD7RLQniT7m+t9VGJcxgncF8Dox0kJFhOxbuotjHa+B6XRQI+xOMGxZ
	 lqhzslwszdjGrHXA73X2LEOu+gV0MTBPO54vztuVPTu994AR9nnRIMTKeoXfpj5JM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ubkpmx/U";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487E8606A33C
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 00:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487E8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ubkpmx/U
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1277358c88.0
        for <linux-m68k@lists.linux-m68k.org>; Wed, 09 Dec 2026 16:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861834; x=1797466634; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8G+Wb15ED7FGEENotYUjVyuwOyt2+9utfa1Lqu1ZynQ=;
        b=Ubkpmx/U+cZIil1ywhs4DBiLER2ALBeeohAvIfHsEFOWu58xjxlEtLOKZG9+ox5JIu
         SfcMShwG9YcI+XSCpumFG9/q7uL3zP4jpDRmZgmXaxjq9zgznvx+5zTxGY+KiqYAenGe
         +9yV5Dp43mLwbSFvUodP+ecCqxSQtPWAhzVHphROBRM/oxsbHbLl6BCpOTnIJtwsMEk9
         aEHIo2/6Jy28doXRg7G4CyzTFPrhkpsZkj2E5h7JbHlFqfW5XlYAr5BMD6fnwlqqkKM3
         gebLHavSBLVcYQzXudVZANi+cvCA2el6Iu7gzzN6bBoyijsLyu/siU6EEt5SjSxMPj8q
         6wYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861834; x=1797466634;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8G+Wb15ED7FGEENotYUjVyuwOyt2+9utfa1Lqu1ZynQ=;
        b=wLQqobIIiqHJnrE4LJm+6XG9OPByj0SPuphbXCMI1nLBxoN9dOM4PBaBFu6/eVLu/a
         FthlnGr5asyVxDPARPG1pijv+NIsrzm1Y4Z0UnEwF/tmr38c90Z/oIA7436xFaa5Iabp
         zTiNCh42rxHWJPVVCNET4MZQrC0Vt3FyWmgPc9mTrEgLU4hzb8d/cPmZ+Z1u9TZGgfOs
         u1etSKZnzjZxo3WFQDuT4z+wUtfdCIVLcXRwmALgE0zMZAWehOrZlJnttyMIQuaNNw0x
         UjN+FxKbNX3xwKSZZ/yEWVau3iit+CDGhAV/gsbS3Yv30SGE59SqTuSm9BnrXnXsYz5N
         pDTA==
X-Forwarded-Encrypted: i=1; AL+hErFffkhJxVKN28PIMzggy+36R3wR3jy/xllsU9evdfYaoT+mDEOABlxa3fD2e/ljpfowdEe7vUWu3fdb@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z9A5fbKt4G2tfX+KgPm59B60xmGRMf0QoWkEd/iAg5bJLOzJf+o
	xhlew7Ie9tl4SLoYlcuwJWWFPg+gJk4ByN0DkeZSVP+zji9qpbLMoyBh
X-Gm-Gg: AZFdTZfjwmcGBCKJHyWIdgoBg+E5dvf5rIFaryYfFvjILzF0J6U2HVaPeauQvLFD/gw
	OReh7lpVzgLUgfvclAfmRaMvQgE4Ky2SSG5uodtPIVbaq8SWvN9hkK02fQ4jmEwJOsPNu+7aMYq
	2aYl2x6ZkFUyqLkW/BbGGfUnSXhc+Mkn6ZUnolK8fFJNIzq57CP2TY2VPvOVieUCe1FfOD2JWTt
	Wm/y8aW/Dt95ZxAZwhetSV3pTx3y218W2OW8ViD/A628AEKiIf8Y/lMBEabEPCN9g3ecOc1eRDd
	ULr6YUg0ZpPMpmHRtWG+RXwqIe+bsG9dX8snMeglGbVEsuEYAiQCPcBQi+fRxNya/GIIvtw8GRr
	WDg+GEhRxQc4XCRn+mTJhs0DJi9Fz7CMldP0I0eLIxd6gk9WbrllAukSxChlCjY4mHX7E5LNKG5
	FVYsaeMjwslp2phTMuDqjcaNH6xz1OpoZ7Dx4wo1iaLbXrnO9a8aVO+jxon8QJLO3YDox2avjUW
	m3dxFdn3c1iGSXRl5EDZn7UgwcdFlS7YY2aj7FrqIq92JbdZIkXNFnMf98NHZdoPnRmscCX+XhV
	57kv1WzLECOZ9pxqPhrX9Q81JaYRx7MeOd2b94Rgb1p2Gaxgqs8AAI754mdaYQvizp4eYpZ2HJK
	1hw==
X-Received: by 2002:a05:7022:b14b:20b0:1b5:5915:bb34 with SMTP id a92af1059eb24-1b5fe6fec90mr3353215c88.4.1796861834340;
        Wed, 09 Dec 2026 16:17:14 -0800 (PST)
Received: from [10.1.1.134] (122-60-7-135-adsl.sparkbb.co.nz. [122.60.7.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm11451656c88.1.2026.12.09.16.17.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 16:17:13 -0800 (PST)
Message-ID: <cf5e922f-c1e8-4cfa-bb6b-749425ae9384@gmail.com>
Date: Thu, 10 Dec 2026 13:17:08 +1300
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in
 syscall_get_arguments()
To: Daniel Palmer <daniel@0x0f.com>, visitorckw@gmail.com
Cc: geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
References: <20261209094848.3559699-1-daniel@0x0f.com>
Content-Language: en-US
From: Michael Schmitz <schmitzmic@gmail.com>
In-Reply-To: <20261209094848.3559699-1-daniel@0x0f.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Daniel,

On 09/12/2026 10:48 PM, Daniel Palmer wrote:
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

Makes sense - the documentation I was working from when implementing 
m68k seccomp support did not have a lot of detail, and looking at other 
arch code left me no wiser on whether to include orig_d0 in the 
parameter list or not.

The testcase code I used in development would have made the same 
incorrect assumption so this might have canceled out?

As Geert mentioned, this was spotted earlier this year but with no reply 
to my followup questions and no way for me to test this, I forgot about it.

Cheers,

     Michael

>
> Thanks!
>
> Daniel
>
>   arch/m68k/include/asm/syscall.h | 11 +++--------
>   1 file changed, 3 insertions(+), 8 deletions(-)
>
> diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
> index bf84b160c2eb..ca184c76ef32 100644
> --- a/arch/m68k/include/asm/syscall.h
> +++ b/arch/m68k/include/asm/syscall.h
> @@ -52,20 +52,15 @@ static inline void syscall_get_arguments(struct task_struct *task,
>   					 struct pt_regs *regs,
>   					 unsigned long *args)
>   {
> -	args[0] = regs->orig_d0;
> -	args++;
> -
> -	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
> +	/* d1-d5 and a0, which follow each other in pt_regs */
> +	memcpy(args, &regs->d1, 6 * sizeof(args[0]));
>   }
>   
>   static inline void syscall_set_arguments(struct task_struct *task,
>   					 struct pt_regs *regs,
>   					 unsigned long *args)
>   {
> -	regs->orig_d0 = args[0];
> -	args++;
> -
> -	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
> +	memcpy(&regs->d1, args, 6 * sizeof(args[0]));
>   }
>   
>   static inline int syscall_get_arch(struct task_struct *task)
