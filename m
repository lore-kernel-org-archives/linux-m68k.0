Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668232;
	b=ClK63RIqmOlu0433flUOGXuSYi1zIga3inlcC0WWa356D74DKIJ1sVP6WGElx2Ep3mgI
	 CndtHbIh+mwglJiFtWnrqFu5LJsWf5v7zFKEd5rehNlep98HhW09c7Ozrk6CIP87NXxU3
	 MZMa1vaS9TmXnAhAEAiXd66zW+UjPNmC/QsAvMcjWP9K/3O34njmiorUBHzwpp0h2ZAPX
	 Z332+/kWNhfokM32RXjmX+SnBk1D47rzloOm1qh5ipPcu+wT6Aix+2nWT3R/aKPsFlOY3
	 HGiWiWc4tpBrp72SVnt8gAEwBEfvdorcDkZGvml1UiXMOpJf+HIRNBtJLwA9Dk+M5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9J0x+4fzNqbA0L4VGc5WGhjzrJpSQtAM29QA+bU86xI=;
	b=GVVi6iG9zzU9bKk+Xn3uwd2Y4fOnytKdq0tfdj5SxGz4Yj6K3MOosAAEszFlfUGGPTUY
	 e0+/mkBQ2jin1YdYfDzc/4Q6ZYNWL6xFVgLDmX+GNAbgTnnTkOfM2/SCgqtRDfkygr0tR
	 G4UIlChuI/4rx8AsgQD4N6WDvE9rH5i0RoFTpHbYpKdWMQgIXYzc0DMZkbcSP0XqJH/kT
	 SYQuc4EBWOkwPkBoO81WVK53KxigfJdODoEGWmIA5r6DPRLpLogrxAfjOMAgOLhbu0Er6
	 6hPHo3tTkpiwOyCkwrDJYELx7VI+iUwdH7ClPWJZ91z+oHEL2WGC2ReZ1z7qE14eu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAq0L9Fr;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F89606A338
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 18:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F89606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAq0L9Fr
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so38193485e9.3
        for <linux-m68k@lists.linux-m68k.org>; Mon, 07 Dec 2026 10:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668230; x=1797273030; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9J0x+4fzNqbA0L4VGc5WGhjzrJpSQtAM29QA+bU86xI=;
        b=gAq0L9FrJ77PdqAxRS79ipWDqQCJxZKv+B2dbcHCTRp1cyEYs4oYrdBjvhn5zkhgYZ
         lBbXwMcYvGj29lem9xEbatNdjC4thJOP8Vq/jufMU6qpVzU50tr6zRbvDT/FOmfPOZ2s
         OIqduI2uDt8bJ/OSePZEYB2t+Te6MTeIPPGf/kgQ/OvQNulFZGF1vRotr3FB21QWu4Ur
         LZOXx0eYjceHv/4QtoPSGBu/PSJOL/oya9Dv65sO1E3ZjbJMfyw6xWsP7wgnk28VRJk8
         eCYMLLcF5/2WlYcXv7a+ZE52sX8jUCW9V45KhbcHASgLE24Pu1TdnWNpwAhZ3EOrQpne
         ab9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668230; x=1797273030;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9J0x+4fzNqbA0L4VGc5WGhjzrJpSQtAM29QA+bU86xI=;
        b=SA+r1aByEqVk5jZSBBDi9a6ciGXcxIAvWt2nud911q5CcvhIxHB9XPLT2D78p3NDlx
         NDxD+ObjiiO8pzt3JVLvI8bD91ZTdJ3y3FeKC2KjikNxIgzku7W5YD6TRAMaLU/Z2DP4
         XdOi8MGAHC/IqVxoL61uPBL1uK4Mj9CzRkcDDBizJ/LLA4x2RYYPNyv5mj/TI5Cehq4I
         6nBN47ZELaAKKWI5wPOM9GLFeIK54SDu6b6rQDapKaDmYZiOZDUamVzwN6+84eSJHEYy
         4Ranum1haxg0l/twhB3ME1DjMMSG5wVQbb5kpm+XCVfcfwjyxKBpZhTct4RFVzq+uROQ
         1qFA==
X-Forwarded-Encrypted: i=1; AL+hErHpt0XT35q9uGanKJgqTw9PjtxnvbXSe29GdMsXajjD0d/4HIy0dfjEBVEb9CgwHhEbotxnqv/yvoy+@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z+yLoykx5alVXKw4CC/p2gfXSVpyTDwksVoAjIdS7iN4BjIlAzK
	EED+beCCJC9cMNVsZgfM/ELH4e4bcy/SEFPwYRHi9hM1Lzo0JgRQ9wXp
X-Gm-Gg: AZFdTZeUBgpSEKUbubhM7gS9l57s0005oDfTdG9q8POFu1RX4w7+l6aGt2GomxhwUH3
	gfDkFtplXdPcnWyBwuFFhAWQ38NbO0VgXoWMuS7HVQWyitMcOEY/4ocJX1viedwlMQqJl5hhGWL
	ZbAF8hapt7L36BF2xt8VQwOMzVC0Qt6xxIDPjKRis52RGavtBqBto6taNiyPTSmCU+EP+LxMIFW
	wA+o0RBYxxfIimk3BW0Nm8aKYVXx5VLH3kf8KgEgQA/RxWax+7cyjFbdpFPp4r1orjUwUaVn4Y6
	FBRSwOHKUGCnmKGc/AzqqQw4JZpz91YVTBxbSEjKl1ITBaZExDp1+KZeFHXArkbqKD6VZ9Ng40O
	QUKP6Kp6z/Gp55XIPbMDGCYGDx759CYEKT7ZX+AxBgLsNb4+2hesQmBepB6QwiAdQlnaHbe+eY7
	N6RIxfeUGJRmC1/AOXWkBX2x+rbvrxDf2xltEpWjXPuXlCDBDnzI8+TIUJ5TDg+NjBCEtO/ely/
	WqnisRpbyBJN4J2g6NwbFet3yuuewwvdnmtZtSP7D78S2E6392m0qEW3AqWfbz2M+UGAYpb4te8
	ZyaTG/gyZZFPvaJG533ED0k2l2pgG9HNzpiziX2GHfq6oSVXQirYG4MpRrU5lLQ4
X-Received: by 2002:a05:600c:4f84:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bbeb84cd78mr230163175e9.7.1796668230329;
        Mon, 07 Dec 2026 10:30:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf5256sm7886855e9.12.2026.12.07.10.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:30:30 -0800 (PST)
Date: Mon, 7 Dec 2026 18:30:29 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Graeme Harker" <graeme.harker@gmail.com>, "Finn Thain"
 <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and
 ndelay()
Message-ID: <20261207183029.02ba4658@pumpkin>
In-Reply-To: <9327edda-202e-4c89-8231-8cc29d577c9c@app.fastmail.com>
References: <31cf41a9-a2c2-6ae6-b12e-50e54875d0d1@linux-m68k.org>
	<20261205082807.1348564-1-graeme.harker@gmail.com>
	<9327edda-202e-4c89-8231-8cc29d577c9c@app.fastmail.com>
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

On Sun, 06 Dec 2026 20:25:55 +0100
"Geert Uytterhoeven" <geert@linux-m68k.org> wrote:

> Hi Graeme,
> 
> On Sat, Dec 5, 2026, at 09:28, Graeme Harker wrote:
> > Finn has measured the patch on his LC 630 (thanks again, Finn) and has
> > left the remaining choice to you, so here is what I would like to send
> > as v2, if you are happy with it.
> >
> > His numbers bear out the udelay() half: every udelay() is longer than
> > before and close to what was asked, the remaining 2% shortfall with
> > interrupts off being calibrate_delay(), which this patch does not touch.
> >
> > For ndelay(), the patch is faster than the old code from 100 ns to 4 us
> > (1.17 against 2.49 us at 100 ns, 5.63 against 6.07 us at 4 us), and
> > never short, but it has one real flaw: the constant 5 that I copied from
> > x86 is 16.4% more than 2^32 / 10^9, so long ndelay()s run about 16% long
> > (46.9 against 39.2 us at 40 us). With his loops_per_jiffy of 107776 the
> > patch's formula predicts 46.6 us there.  
> 
> Taking longer than requested is fine; returning too early is much worse.
> Simplicity (and similarity to other architectures) is IMO more important.
> 
> > For v2 I would keep udelay() as it is and change only the ndelay()
> > constant, using shifts so that it adds no multiply:
> >
> > 	static inline void ndelay(unsigned long nsec)
> > 	{
> > 		/* 4 + 1/4 + 1/32 + 1/64 = 4.296875, close to 2^32 / 10^9 */
> > 		__xdelay(nsec * 4 + (nsec >> 2) + (nsec >> 5) + (nsec >> 6));
> > 	}
> >
> > That is 0.044% over 2^32 / 10^9 rather than 16.4%. The shifts truncate,
> > so a very short ndelay() can ask for a fraction of a loop less than the
> > exact figure, under a nanosecond; __delay()'s extra loop covers that.
> > I have checked the loop counts on the host against the exact figure for
> > loops_per_jiffy of 17792 (my 68030), 107776 (Finn's LC040) and
> > 170000000. As before, ndelay() is good up to about 250 ms, where
> > xloops * 4 overflows.
> >
> > Short ndelay()s still pay for the 64-bit multiply in __xdelay(): on the
> > LC040 ndelay(20) went from 0.40 to 0.61 us. If you would rather avoid
> > that, the other choice is to drop the ndelay() change altogether and
> > send v2 as a udelay() fix only.  
> 
> Avoiding 64-bit multiplication in short loops is definitely a good
> thing on m68k.

I'm guessing again :-)
Can you replace the:
	for (d = delay * scale; d > 0; d--);
with:
	for (d = delay << const_1; d > 0; d -= const_2);
which replaces the multiply by a shift?

David

> 
> Gr{oetje,eeting}s,
> 
>                                                 Geert
> 
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
> 
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
>                                                             -- Linus Torvalds
> 

