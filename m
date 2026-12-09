Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787315;
	b=mqW1BeC0+9HAZ+vGWtBszlq/vOeYcBUXEnvQxoH7Ru0YCEAZyRFOuLPFkVQnbZSXw7HR
	 OZYp7gvhjTP4ZHV5KS21IEc5DWQnWuVN0ax5V+5o76FPYRPYtAgfb2APj3UuBoTo1enT4
	 Nt0NbIbr8ATALm8B7LDvPvGPW1drNZJ0TWxQ/yaXU+V58GgUSlth+qqnDZFUvhC19yWLt
	 jhxq5b3H41QYCapmp6doqqj83ywSKf98KzKymNrgdkWHxlZdYSrR1HA0ryZo7nqKbXlur
	 dsuwlhHzx2OBH+KMhtWgzDmRFFDXth7cCOGoGrwaeVX07VX0xgKTtHJj/TBSKDL3knA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787315;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/AkiTtHAQDIwOF4LLjuR4DgQJ9rkeyIigaNfZVTb9Zk=;
	b=aB4gAJsAkHLdm4pYlhgrAKKhF2jZAZoZwROLXi7cb+Dp3douUM91ejDEInhjzTlPVoPU
	 sM5bnBq/hNEDatOqvvPaUD/ECprEh0SnBiTaCRFngeTBA6CdhG2NJYET5F5zQnnHrqXDT
	 yBVfvKD0LXG69mJ5FYKBT1UKaja/Z1enXFeS2uev+tnO4Zp3C47CxlQXq8YidZ9cDA7NZ
	 HrFYdUstUj1k3cvd06pbqGcujN12maYdXfh2D6hXUNxYqGGrobVaa/Tu7UfaK3Cpm6GeJ
	 9Xv5XECUBnCZQMZcxajkTt0ah+vi8Qe3XaSyFjmjA3emCuQ446NWz9WoL8ckYfNNJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=kernel.org;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927C4606A33B
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 03:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927C4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8C947618C6;
	Wed,  9 Dec 2026 03:35:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535231F00936;
	Wed,  9 Dec 2026 03:35:10 +0000 (UTC)
Message-ID: <73e07e84-9ec3-4881-8e78-bf85f6bc228c@linux-m68k.org>
Date: Wed, 9 Dec 2026 13:34:55 +1000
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
Subject: Re: [PATCH 1/4] m68k: Add and use wrapper for FPU inline asm
To: Geert Uytterhoeven <geert@linux-m68k.org>, Daniel Palmer <daniel@0x0f.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
References: <20261119123558.2108296-1-daniel@0x0f.com>
 <20261119123558.2108296-2-daniel@0x0f.com>
 <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
Content-Language: en-US
From: Greg Ungerer <gerg@linux-m68k.org>
In-Reply-To: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Geert, Daniel,

On 12/7/26 05:57, Geert Uytterhoeven wrote:
> Hi Daniel,
> 
> On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
>> The assembler will refuse to assemble instructions that aren't
>> supported on the current "chip". This includes the FPU instructions.
>>
>> For inline asm blocks that need to use chip specific instructions
>> we manually set chip to the one needed to get the assembler to take
>> the instructions and since chip propagates to all of the following
>> inline asm blocks in the same source file we set it to generic "68k"
>> after the instructions.
>>
>> The problem with this is that in a kernel built for only the 68040 or
>> 68060 "68k" doesn't allow for the FPU instructions. Currently if the
>> above pattern happens earlier in the same file (maybe via an include)
>> chip will be set to 68k and FPU instructions will fail to assemble.
>>
>> FPU instructions are a bit of pain because we also need to consider
>> coldfire. Coldfire doesn't want the same chip as classic m68k.
>>
>> Add FPU_ASM() to wrap FPU instruction inline asm and do the right
>> chip dance for classic m68k and coldfire, and use it in signal.c
>> where the fsave/frestore were duplicated for coldfire.
>>
>> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> 
> Thanks for your patch!
> 
>> --- a/arch/m68k/include/asm/fpu.h
>> +++ b/arch/m68k/include/asm/fpu.h
>> @@ -21,4 +21,10 @@
>>   #define FPSTATESIZE (0)
>>   #endif
>>
>> +#ifdef CONFIG_COLDFIRE
>> +#define FPU_ASM(insns) insns
>> +#else
>> +#define FPU_ASM(insns) ".chip 68k/68881\n\t" insns "\n\t.chip 68k"
>> +#endif
> 
> Yeah, an alternative would be to provide static inline functions.
> Easy for fsave() and frestore(), but much harder for fmovem*...
> 
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Greg: are you happy with this?

Looks ok to me. I have not had a chance to test it yet, but sure
looks like the right thing to do. So:

Reviewed-by: Greg Ungerer <gerg@linux-m68k.org>

Regards
Greg



> Gr{oetje,eeting}s,
> 
>                          Geert
> 

