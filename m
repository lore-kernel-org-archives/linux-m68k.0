Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796459291;
	b=kouzGduOwbJD5nvjdsOvwUMGTERdHPl5+AHGW30AK3WGVxnXSxU/8KEffPINPvyH5WFC
	 kxPVRMStXubg4RkyrqiZVJuV1ouKAyPfSAg1XisYNw+SDTjEJJ/CeyL0W260exPTu2xWd
	 EU58f9wg46kLfhxd+PrKVDa4A3WOo1KI3jc/M8LiIrj61aN5vp62Ww9GdB1yS2EkAIhDL
	 aKkaiH/BHi6YE36VbJddLf8jaosUmwUUKG0Lp7J+PB0zxIPTTMJfl8w75tvqlu3iKChG7
	 pfPWOKbjv/JM8gErieqYwBfhquqWpHhYbwM0D4OGxCDGX2H676zXkMzcFrDuGpU86PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3oaSbQgCCtqKXVobDZoKmn+644A7z+sfQjThpL1iEWQ=;
	b=ccrjIkl3awGGXSjWjBVZLGXt0IdxoIEWgI20EVNGPSPqr63GaJOY/bKSyJTm7XuzS2Nh
	 E+PqOVNl3J5ezVYJoMEiQrOat6UOsW8J8dtKgcj7erh0gMTaDUffoeYQAuboobLgWkdNd
	 LbbUZ//eRbw/wLHKl5YnHTqVtNgnyG/+BbCM2LAo7Y3u+Y4oV2hRgWWkq05c86DWmuo+G
	 VF9r9eOWjbecGYalodhZTnjMs4gKVkdBmbOG2OvuWTxFTOYKJZ+AgDDBSkKfeNlBwMzlA
	 Toh/WEoFXd9wjPh8aOb6zXuHvtLS/89kIBDx8S3UtCQnSKA7UyxMut9QOuaY/BzLC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ2nLGrF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210F3606A32F
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 08:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ2nLGrF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so14146295e9.2
        for <linux-m68k@lists.linux-m68k.org>; Sat, 05 Dec 2026 00:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459289; x=1797064089; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3oaSbQgCCtqKXVobDZoKmn+644A7z+sfQjThpL1iEWQ=;
        b=TJ2nLGrFu6hwQT5R6mf/zMOTcxsSEuUnUlkpS+Dsd1xHP1zw1J9MZZEPXvPx4TrlYz
         u+FLa5zrf5lpLtanrtyiWO/Ci6ODifggEGo8usV6Bl9cNy2qd6J1KtA89UTVkYykySb9
         TF6FgSDxo3P9R/ZgG27UCvWbQa3m1UDwpIzepf/OCQwQYoIpAjKs5CC3KaNjvTeOVpUB
         LCwk1w1r+LNf4gu0KM756g46jMxbUXB1OpvjyLbcieaiCWHDhHdq+g9LDp6xzJZsqdGc
         aqMzzc06DYWjGRy23e8oDDiYUVUk7tRQV8Qwq4O+RN5zJTQskSjqe2CuySeXjg+x2tY1
         K5EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459289; x=1797064089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3oaSbQgCCtqKXVobDZoKmn+644A7z+sfQjThpL1iEWQ=;
        b=Qulf2lkwRWnn2IMl9qsN1dDqExDvXBV2qvCzNYfWYi437xAiT0x7TMUJ9bUpy9GStg
         JZBl4MUev7Rhizuhax8HPUffC1KRmeev/2WAVXhDAr9hg6W82ehyPk62P+tYSnhrVHTQ
         m9DP+gj+pRiMfI1TT3/wvnkW762Ce1zt2OGPNS+JgD6e3XmTE/QmMsun3MiwS6rmbQsP
         FiKEcXK10CTwj3DX+fYErS53yd4y9tiVqOZ9ao3XAoPlJkUtRrHHklHOLzxR2zh6Fy0d
         TcOrkwtzI9qZ8Z9oPnru0FMMBq1F729WCrf6VJiL0lul4M2zfgeknaXkdG2W2UoOCZ83
         I+jw==
X-Forwarded-Encrypted: i=1; AL+hErEuKe63NNgj5Fx6VwGLUQHulfDLSkx/8ZTyKM+gvG/xvbQHADjoG9lCoqfybCcdgBas73kCOeOLrirD@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z9yOQTgFC3L03UOpffeuXr0aRC370rgpxcmJGEGTLf0geMxG5s4
	78hGv0dFJW7R5C9L4ChLgC9Dd/YoCZfSuzfVkI4cMLVsJlcFPosL2LP7
X-Gm-Gg: AZFdTZc7FPJdMbpF2+xX+ioHRKj3V8boUX81DMGMBYetPkgTmg+C84FrJbAxgXgv9Sf
	GwwNoq1brHFfFYtbb/4WSMLHTUTPgn+XyE6Q6lO4k4d2cGxJXapCLHxMg7dp/qXfSr86YTtb7Ce
	w8vE+c3XXYB/r94/ZD4h3cc6Zu5Xg852Ly96fCdKcPlLNOkY1XDj9lbF4PzWtbZVa64tKLuax8L
	KiqEfj1cUkEGpcr9eGFpbe9lhrIQ7oFFMTgJxHG5pvEwmysV77Wyd1Km7rUEqFmvANPMLWzEXhy
	lIrcpWLcrz3EA2wjRHAXcyDlIUviM6ytpU7AibGnVmCQXOCXBiGNMoBKMXpxnKdVXc/mYI7onhs
	vRGsdNoqjS+1dSv0NWcz39RhUeqOGnE/AFIHPhRfIBPlTfjmqeUHLcHjRKsZHqKSZarjSUL4qoX
	R8VAPV+a6EVQ2F+yYfr6bj0fa34FS0TZ520SWbg9wcV6v/8iACcS0UUfL0jRotAHePMZ/L6thue
	0/Iz7K1iyIyVi7zU3HFcHebRdXUgK2tBd1CBEk8aHS/IV+koRxWhTINLNHkItwM3mrG2wGxFxa/
	thJ4KW3yrLGwb/5v6flbE6UU4VItr7BJkiOT57rc8oOOOzS/uC7ySjSa/9MCtXvtH14H5JiLuZx
	gcAJIQDJTnTmLtyit5RnLn3XizWCbFqPU8x/VNuGxwff1lnDXP9EromX6AwIG
X-Received: by 2002:a05:600c:a48:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bbeb8ef5ebmr91576055e9.31.1796459289150;
        Sat, 05 Dec 2026 00:28:09 -0800 (PST)
Received: from beelink0 (host86-181-68-246.range86-181.btcentralplus.com. [86.181.68.246])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf172107bsm17731535e9.1.2026.12.05.00.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:28:08 -0800 (PST)
From: Graeme Harker <graeme.harker@gmail.com>
To: geert@linux-m68k.org
Cc: Finn Thain <fthain@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Date: Sat,  5 Dec 2026 08:28:07 +0000
Message-ID: <20261205082807.1348564-1-graeme.harker@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <31cf41a9-a2c2-6ae6-b12e-50e54875d0d1@linux-m68k.org>
References: <31cf41a9-a2c2-6ae6-b12e-50e54875d0d1@linux-m68k.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Geert,

Finn has measured the patch on his LC 630 (thanks again, Finn) and has
left the remaining choice to you, so here is what I would like to send
as v2, if you are happy with it.

His numbers bear out the udelay() half: every udelay() is longer than
before and close to what was asked, the remaining 2% shortfall with
interrupts off being calibrate_delay(), which this patch does not touch.

For ndelay(), the patch is faster than the old code from 100 ns to 4 us
(1.17 against 2.49 us at 100 ns, 5.63 against 6.07 us at 4 us), and
never short, but it has one real flaw: the constant 5 that I copied from
x86 is 16.4% more than 2^32 / 10^9, so long ndelay()s run about 16% long
(46.9 against 39.2 us at 40 us). With his loops_per_jiffy of 107776 the
patch's formula predicts 46.6 us there.

For v2 I would keep udelay() as it is and change only the ndelay()
constant, using shifts so that it adds no multiply:

	static inline void ndelay(unsigned long nsec)
	{
		/* 4 + 1/4 + 1/32 + 1/64 = 4.296875, close to 2^32 / 10^9 */
		__xdelay(nsec * 4 + (nsec >> 2) + (nsec >> 5) + (nsec >> 6));
	}

That is 0.044% over 2^32 / 10^9 rather than 16.4%. The shifts truncate,
so a very short ndelay() can ask for a fraction of a loop less than the
exact figure, under a nanosecond; __delay()'s extra loop covers that.
I have checked the loop counts on the host against the exact figure for
loops_per_jiffy of 17792 (my 68030), 107776 (Finn's LC040) and
170000000. As before, ndelay() is good up to about 250 ms, where
xloops * 4 overflows.

Short ndelay()s still pay for the 64-bit multiply in __xdelay(): on the
LC040 ndelay(20) went from 0.40 to 0.61 us. If you would rather avoid
that, the other choice is to drop the ndelay() change altogether and
send v2 as a udelay() fix only.

Would you like v2 with the shift form, or udelay() only? I'll wait for
your answer before sending either.

Graeme
