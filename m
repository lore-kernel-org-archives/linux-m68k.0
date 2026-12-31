Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723498;
	b=nrv8MxIAo4oEOJg9Nr1tMGEfHFp2k4sRn34nRXtRJdKX5CkAFt+j7OEs5/P0caQCMEd2
	 jJlGCOjbTZTylVwa0t9aK8UPeF9i7OkHclhKlLOW3oOTlWzTAsuCmQcJbktGNv8x729+S
	 IfgMC6oHSvZa7B5prSGIH8O5cZnyHjYBxJ3Cz8Qyzezcpv3kk7Fd6+Edw9ISsb/4MOAKd
	 x1gLbxg3Twh1sG+Ms1HXBWRA7q5g/bxpYatBM02S2mh7Xb4iMIHfqLMs8KVNa1NjZIrw9
	 DcTqFW5UELIMijmIeki2FreLpT7rDlQrafhVdP/47G7V4p7avdZ8Rc1U/BWaSubf88g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=liBZAhVumhaVQXJepWKq+/ceKt/UxYhdTe7atnhPjrw=;
	b=fY5P0/FRra+zOIA+e/czKgnIbY4uCZ/MPYXNHXs6gSl/Pl53D8kh23TxOvVzVa+uCDEI
	 OCmoAgt+DTNnNv9kISdIuvyhb13OLQkC6grDn2WQ68cALpwlXQhpTKh5i3lE1djjdo0as
	 15DbMtvzi3H+uM0d+XAsLP2Lvpd7xrol7evm0GDSE8I+WeapbzYc/MDbVa5G6WbUsS/v4
	 ujrJ6wMT3EDv3/RWm+FEgMuojS9/1kzPsfe4+jqA4UbhYHmp+5vSFXmC8dk7SvJmrpe8D
	 NNWHFuSXJ6yILSNEui88TOoxGUljuv7e+SUAS4W669ZFs0xrp9OzyRSdd/e85EwMHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYDzC2uK;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA0E606A683
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 13:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA0E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYDzC2uK
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so58514715e9.2
        for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 05:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723497; x=1799328297; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=liBZAhVumhaVQXJepWKq+/ceKt/UxYhdTe7atnhPjrw=;
        b=tYDzC2uKgGgk7vsirdfFFTtXIY1LFQIONvCf7aeYjLfP9uX565vqK6fXooPV0xnTG6
         Svz/X8q3pwlwk8EDqGdDPy8ApRLyEC/qEX92wRUmRG8UUh+VGEB9PCLCmaTrzO3wDNE3
         u9IsSO421t7YQ+zLj/VQ/ocQoBzGA4l+92/2Dt0daEJpmFB8BtkMMgbVetce9rx4BFs7
         jUuzpC43R/45KhX2vTxn9kkesYk8SPxoA7maXdGTfohueaN8bt/mTHirF1RYkgqWxQhs
         NcYt9brFiiCEi9BADy86WuHOVlO+jjhh2etneD+lR8I/fR3q7/23rJmcXzt+dXddzLlq
         cBqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723497; x=1799328297;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=liBZAhVumhaVQXJepWKq+/ceKt/UxYhdTe7atnhPjrw=;
        b=RxA8ORFwg7pEMfmgR70jjplBRuuNB6k8pcSzMnEmVZ/uRL2GUV0Vj8gDK2GEqFdK5h
         29ZkgbWwde3n07C8hpgaabQdbDZCevBD2ugvL59xQ6FzjUig6nuufrWDpgllL7X2L6sm
         Bzz+u8s8C7gS310C8IP7VWDtfSPcjaM30cMIX/0Vxv8xg2lr5lao/71Yce8fyrrsmsLA
         vz3Xlt7Ivvt1+RckxunaCYMBHyej2ZEIk/M8BebdJCZo+uUL0CuIdJAG6oXzL5qaY8pG
         FsGmBwse45RZxAm7tf54JNsC0per5I1MciOfSMsxdcMEVs9OGjF39oHxrZ68Ya9GpSS3
         NDYA==
X-Forwarded-Encrypted: i=1; AL+hErGBkoEcnegSugcQms/sAeskmfaRcWmojDaVVrgS4MVMh4kQj4mnLMyAzKHP7f0bI6wwPZnCduPE3vhZ@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEwmXYu7QRw0jcfY1yEcY3igxufiOb2oQXTvjedbh7gF5d85h1D
	p834aMbi3DfmB3cGvD2GKxn8vDf7WL0iWq2d7FTKD9kKWBLwfDxT3qR8
X-Gm-Gg: AZFdTZev4s2gn9SUd+6anIv3TScpmYvhY7uQIFLlwW1Xt8kWV5k4Ntb6jDDJYLABzF0
	CCF1RwaEx8BhHx2D9Cezr0ULQ8lb+JO8kjG6N/3AL+VqGY6na/JO5JuB/3I3IXOnqfx8MDsJnVI
	PCToJG806sb4NyKRhvK+kMt7ZdMw3/FUj2kCuscLnkbPmzksdzqfYZ1yxxroLeqwuHOLEnABWaj
	OkLSxE2eEaQt6eHTHjqQ174UnOd3K2D8uOKXa93khbpXVsDn7Eb0+saA/b7Lkt0YspWqg/bB2C9
	1ODKljW2Pwvllzw0Xr4iF6K3oeHPaytzZjVmVEYJZtDen3mG1v1f01VJwIM0hG0zia9+WOKrp+i
	nHQfCWwUXDdY+89DlTQy3NIfmw3dVFwli2OUOZCHBQP5uJkMr0wFJUxiX3dT2N6AzuSohYdBHRd
	d73LMas9XX1y+xs/TydhPFRPoCODRrnAoI4wS/n832qS/HEwchP7uqq/z9nZUkuy7H+eSHmGyKj
	bwNG9eAAeHes0KAL5T99Q1AqXbo1vXMVe3eCLo0nJKXFiC4dok3tpgwEqorGSfhUJlTDKScAZPE
	0eo3uUJHn43GKZkmkyCA7Tgc9gVT88a1fgNrk/uXyUO9AwIrVbOOsAs0GBKXE7wV5gPhFZuRp8o
	+UHuqJm+UPB4=
X-Received: by 2002:a05:600c:8b74:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdcf8923ddmr439001475e9.6.1798723496395;
        Thu, 31 Dec 2026 05:24:56 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm624389835e9.2.2026.12.31.05.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 05:24:56 -0800 (PST)
Date: Thu, 31 Dec 2026 13:24:55 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: "Dr. David Alan Gilbert" <linux@treblig.org>, sammy@sammy.net,
 geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <20261231132455.1bce8bfd@pumpkin>
In-Reply-To: <CAFr9PXk-Uv3p+dvGfbUft8_FQWWeZsmzN6qkSYfWdSL_q3kcUg@mail.gmail.com>
References: <20260924111851.3501100-1-daniel@0x0f.com>
	<azWiibkZHDtSAlSe@gallifrey>
	<CAFr9PXk-Uv3p+dvGfbUft8_FQWWeZsmzN6qkSYfWdSL_q3kcUg@mail.gmail.com>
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

On Thu, 31 Dec 2026 10:26:01 +0900
Daniel Palmer <daniel@0x0f.com> wrote:

> I have been working on a completely static (no libc etc) userspace
> that uses nolibc from the kernel source:
> https://github.com/fifteenhex/smolutils
> The shell and stuff is very limited/crude but I needed something small
> enough to run in 4MB of RAM on a sega megadrive.

I'd start with busybox (which you probably are), but the nolibc code
will need some work.
- You'll need to stop it adding all the functions to every object file.
  Instead generate a nolibc.o that the linker can include.
- You'll want a rudimentary malloc() than doesn't call mmap() for
  every allocation.
  It may be enough to have a un-ordered free list and scan for 'best fit'.
  (first-fit generates too much fragmentation - I had to patch VxWorks's
  malloc to use best-fit).
  For a static binary using [s]brk() might be good enough to get memory.
  (IIRC the original sh called brk() from its SIGSEGV handler - I wouldn't
  do that far.)
- You might want a printf() that does buffering rather than doing write()
  for every call.

David
