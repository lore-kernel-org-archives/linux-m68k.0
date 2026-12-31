Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737744;
	b=Ik3dRWQS5NGYfDUlh4bv0HUFsnAR/Uz4NLudASBqhjOHlIbnkG/TDp/SdhCAg4cibOC8
	 a2bBoNIXR8GIoaX6i9NgoBwkDGl6uCxEmQ0xRiPuxbegyM7TgpzuHklY8pkrDDGIes3Pz
	 Fgq61AChWw1j73crNg1LcPPrBGfrJACzPJye+1bsWwrx+EHl07Uu0nGBbu8kXLA5UwN4i
	 q/cJL1ielqvCEcbPZztte55W8dQ5JlFB+Q8Fq4t/ywPuTsWWAZNlCfHCeVimYUG+rzmbg
	 VUR00eYjcvVZ8PHGhA1oMPWil5ZJIt7wWS96mURndc6tWt3QM1TxBzEWbZS9At7bxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kg2WgJYKMKFzVnuOdn0PFeADjDixgzF4ZGeXA4Z/sNI=;
	b=g/xgNmjG2UQYcwXAy8/PvdGYDTXVDIvAWUE3tjksbCmSfbEY2AkxAbfMTSXja9ouzKQI
	 Sr8krsq0jl0za2/lu9tPRDZgZPZ1UlmDzH0Lsi/YEII36ASbgZiqI5/R1Fd1GMWznf16a
	 wijLbbdY7/XFKksTHhaiC5tQdhL0DoXGCN4cSuQzQ2IOdVRgtmvQJOnjv6IWWrYVC+Ote
	 pQhwdynHZXR4RK+2041HWLgyZVSts8jUIf8tFtbEqbsYwkA+L/DwEv27Iwyo4VRFsikxP
	 7/+3YLyRYReLnbnfRuz41fK/2E7HTkojKEQbpBSO2VVAghAYj6mMTagIalCoc2dcLHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNeu7HWa;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D68606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 17:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNeu7HWa
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so10949955e9.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 09:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798737742; x=1799342542; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kg2WgJYKMKFzVnuOdn0PFeADjDixgzF4ZGeXA4Z/sNI=;
        b=pNeu7HWae7sbAuoeLuSEQ0UXLW/DqNdbJAK3m4H42wLfo9yrH4tPdkU2uW5HQjEbHK
         mI0bT1CMzs11zE9rlv5oan8EADkZwzgf5FoeS1rL8XcCbYiJgZqWR5yXCdPWr1ly/Y5E
         6SYVkEnHCI9Q00zxjukTyTVHSve/Z9jiWKy5RYhl0o/YosM3XXHefvthEl60fprls1NS
         ukmwGccP3V/nf+jSqOmb6JDePyGrSP6NWneMAH7jvSQ1MqElC4+WNJyNxyTDiFeLTu9f
         sFczmw1protmKjrzv4PX+su9uZwufZdIsduqBbVYDQW+FkSUk8xqjZA/0wMxz+dx873V
         CCQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737742; x=1799342542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kg2WgJYKMKFzVnuOdn0PFeADjDixgzF4ZGeXA4Z/sNI=;
        b=c0s1lT28Btpv9g13dMFgXdELNZ1vqiIJIUbGw4VI6AfVvWxmvJbjd6Ude8Bo+NY36f
         34tKP2RrGbaezeYwcF9ClSX1D5KlR7/RA/MVzI+S7JC4UzsDcrEJSQsFk/donMbIc0hf
         UQXrqtfGjowfb8K9ujiGir7sQdniPdw3BI/qiyMU+QL6cat9Va/cJY1GgiUBBOkJyxVk
         FBfPJiu2YcaBBQHgh9sJM59NKt2+RJGsUdwtUawSh47qX9SXNwyd83e40Oy4VNtzZ6VL
         lmNWMo0iFWjQGoeH5tRcNVXBc//cmYYHqk7QJBlSqZFKSMG3Ln6ryikWwv7JHUAyphsq
         EZ3A==
X-Forwarded-Encrypted: i=1; AL+hErEJG+P1Bw4tnEFpEP52h6xthImzBHHjdybF3yMQDfv+PPi+zCfXH7B+hq4Af5EJ9pdO/TW1hkfQtjEu@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEHpMWrWtDgeu/QTo3K4qcuvOExYvgjFuyiJ/pFCmUm8ZeQtete
	E5Ij8wi0SZaHEu+1hJbJ6azvo/GaroNEavggDqGCDhoHQXrSnSAJm7mt
X-Gm-Gg: AZFdTZeckK/FeDkbND2r6UvUyJSXRyfHXVKz+H6ER0aA+68bQPhy1LuekYsqCV+KhN6
	XIt7wkthkTgJwYqd1t0HjLsOQqc2cdUSpagHKysqO/l/hMLAZy3tQ+d8zQNsxDmuhBmpnWN5EbD
	ataGPMYwZLLQjo2cHjzVWA12D4oU+QO4MzHU3mo406N2HbDYP8gr21R1nRYB+Oy1gMZKcLhDo7f
	ICrutgjtaiqAuQVdSiHF/KSR7RA43sOUHpBFzs7BXLUXfrA3njKziYK6ZQxEFlJFUQx0U50vh4H
	iMJcxIFcwT3po2CzVXDE+WmAiRlB7lu6b4OZgWyAU08ktWS8eH0CP2xNNa6SowGkgry1Erm3JFK
	02ONzSvr0R1nrnXY+ab0+4Yj0ZWwxAqe9+WbeOHD5vd4IRKnlEW0ceVU76lK50JpEUYseJdVWm0
	IAfiiw21y7bPjtIFE3kWIeBulhaJo2PnjeFgacneULFU0L6ACwmiQvDNll/mmxmMUeFjU13GYJ4
	pSlSyNXKTqCF8amUtXe0xsIvqnUTFNxl7/1u8Xqs1t3aPLM84R1MAH5aJHzHihnYYwVTOzNoqvK
	urlFx+n+kga0TdeNr/MO26jgp01gX51t7XUqMNEJpxFeBzIokZ61jQtvwO6MkzGlgbBqzg9IoD2
	auILpejKsNFvopbE+sD/vR1OeeRPluNs4
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr481570475e9.33.1798737742333;
        Thu, 31 Dec 2026 09:22:22 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm588437055e9.0.2026.12.31.09.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:22:22 -0800 (PST)
Date: Thu, 31 Dec 2026 17:22:19 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: Daniel Palmer <daniel@0x0f.com>, sammy@sammy.net, geert@linux-m68k.org,
 linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <20261231172219.4fd5044d@pumpkin>
In-Reply-To: <azZ0XmjoU1BWwQS_@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
	<azWiibkZHDtSAlSe@gallifrey>
	<20261231111407.075434c2@pumpkin>
	<azZEydPxKz1vjJlT@gallifrey>
	<20261231131743.38d4fcc7@pumpkin>
	<azZ0XmjoU1BWwQS_@gallifrey>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 15:27:26 +0000
"Dr. David Alan Gilbert" <linux@treblig.org> wrote:

> * David Laight (david.laight.linux@gmail.com) wrote:
> > On Thu, 31 Dec 2026 12:04:25 +0000
> > "Dr. David Alan Gilbert" <linux@treblig.org> wrote:
> >   
> > > > Trouble is it doesn't have a PSU, I blew it up trying to get NetBSD to netboot
> > > > a few years back.
> > > > The 'magic smoke' escaped from the main power FET (open circuit), the part
> > > > number didn't seem right for the UK's 240V (+10%) mains voltage.    
> > > 
> > > Mine was the older version with the voltage select; it took a while to
> > > get working after fighting the PSU; see https://www.treblig.org/refurb/sun3/  
> > 
> > There was a voltage select on the case - it just wasn't connected inside.
> > I don't remember the psu looking like those you have.
> > I think it was just a single PCB.
> > I gave it to someone who said they might be able to fix it - but never
> > got it back.
> > But a modern PSU to generate 5v at 20A will fit in a matchbox.  
> 
> Ah, in the service manual there's a note about the replacement PSU
> coming with a bung to fill the selector hole, perhaps someone before
> you didn't bother.

Maybe, but it didn't take many power cycles (no reset switch) to explode
the power fet - and it wasn't rated for 400V.
I'm pretty sure it ought to have been.

There was nothing wrong with the mains rectifier side.
After I'd unplugged it, found a hammer to unjam the cover, undone all
the screws, found the one in the middle I'd missed, and removed the board.
I looked at the back, saw a lump of fluff, touched it and got a nasty shock.
ISTR there was still over 100V lurking after that.
No bleed resister to discharge the capacitors.

I probably ought to fix one of the alphas I've got first.
At least that has 128MB to play with.
I've cadged a 'scope, but I ought to find a serial cable before trying
too hard.
It might need a new psu.
The motherboard is worryingly short of obvious decoupling capacitors.

David


> 
> Dave
> 
> > David  

