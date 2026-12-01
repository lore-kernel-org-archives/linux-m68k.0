Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163019;
	b=GXWRI7RqUylGL/e+flMmd9ddubzD3V9yCiqndBgZ16DqZfo3xyphXs5/qQV0v9A9K8Uv
	 hUHuyVCtL97PItQHemglWzxyhxeApnlSuU7vGgKv0ExSMpDhrrp8VzooQwetcnlCrm/bW
	 OvZuQAdjrpjfamwdZ6g0XH5lWo0+UE4iHNkyy54Y1n5Fjl0eZqFKw5xWZk2dCkbzBOPhp
	 UhymUsVDNu9sTYW+YQFYDzmK6+FJdRjTQwA6sGwZtkBxEZy5/XgCtLgv72qbdVmbVdEs2
	 0TsVJOj0xS0aRBHOJ7orNbIuq3bWzQd5KY9nt6vFT9JAOT3Y+IzSnK1lu4RCt02AQjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
	b=V8ZGjO4/rRhlyd5oyY8HvZCwYwfY018gWz7GYo5p/FRborhQ2+woB6CAZFHGaJA6AXiq
	 bv3Qrmly6kcFIu04WXmzCsCLkRn+9JoD7DWjSEFN5RSyk1dGYlYtrbyn3Dx0exYq5JNel
	 grxI685Dt+MGkklzV+qwQGNu/+8YuLCipeDKtujr/sWOShF4spu7wlTvc32RYKjPu/H8/
	 5CZLMdYueietsLRxqC+A1AuZeRhKzZKiukwG5ohY/anfFrg8D26yCgloiGvDC3tIRNaC+
	 iMOUpHUSRPAWhjydCdM+nZ+kO6EnkAfEnxRh/TswWsMpP9JlCq/P2vMTR0uMbsrzt4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1BEtKk;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8D4606A325
	for <linux-m68k@vger.kernel.org>; Tue,  1 Dec 2026 22:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8D4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1BEtKk
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so20118161c88.0
        for <linux-m68k@vger.kernel.org>; Tue, 01 Dec 2026 14:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796163018; x=1796767818; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
        b=Ex1BEtKkE5AOdCQlQYdSXXyAH4u/pxWQE3aWn2Fpl/FDJzrJkziUK1iW4J5mTG9xWM
         X7buiY+0pXQbrAKZ8kOs5RmubbKyGY13GE0aZyLGi3Yiz5qnnr4WyMYjRWqOj/Grbtyz
         AdId9R5SXSP+4BKYk6LQ+OyJ8f3+YVvXkyd26tTTAzvep4JvngE2cQ5Km14wjUAtXYsq
         MVeKw6StMcdCwid+3TGwpY3jwoKr0GK0PnaQt3apbtO53zQMMVus5T5TsXjEn5h4x+Rh
         OaIyar4BAoAcvVXtyQPccPr2YrusPXiigqDUb9CdTrkdr4sRbqsvSUbUDIfRR2qdZW4f
         qPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163018; x=1796767818;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
        b=aKbuSI6X1NwB7eydwJaoDZr1EO6aqD4jUpsHgHSBAKZw4pQHkRD5rFVzY53SivXVAR
         rwM2k/JyQyNW7Udmpc+MmcEKTXKSsGNi0vWzym4rvMkYNWk+oY0BRM7wDz/nwKXMZKhD
         FbFRkve+YXCI8vhIMBMxuzsHy9Rw/Wp/rJVFtWM5DzAXZqMXqRMt6+klrnFjrY6viDAP
         Txz3C+Uo6AYvTRw3KoCH2wqz09DmWJy2PEW8QyIhk7l16agboLItoexWpcUfvX+P5R05
         ZdaGLIlYSPvBlrJAmzecRyqW5ssxWLlU6deDlRVHeIpCdmXq4xn20u1nGgUR5olecfCF
         Qkmw==
X-Forwarded-Encrypted: i=1; AL+hErE/n3hsNj8V4l7ObKC1kI6NLBA7Xx+O+d1BOdvwFbtye/Utuk/sgx0LPpA42ECkblVfBVIajDYiwq7+@vger.kernel.org
X-Gm-Message-State: APuU4Z/j0tXLGycuIWa68XCEYnHJInwwKfCZYaItLssprIOQPYwt2YbL
	TJnnHUJbOSJYarHxfWM+1GylSVvEKpb0Kjt8hy8t4ovkVEzEOst+8/22
X-Gm-Gg: AZFdTZdOuoOT/uZWFVSi1x/bM8TtxN17Q9ZKui2A5K6WBYm/eWaesibFo9hw5hy21xs
	85LMUBgH8fo1QnlD+YVeetJuVTbbwGoPwvRGhTCUF/g/yl+OutpNll5cmjlLPoyQGAn8lun4zVp
	sJ8716zLD32n6+cIAedvMCG73LEjWwaJYXXji6qCXLvtztofvyQKjO8TGAQ8QYMWqdkQ/5ovTBs
	g7A59GX6ccFwyUsCJkCKRU+yolpX2RKbyiKhrHzhYLer/e8MukmotHlCAAy1Xz1Di1Ih28GuXBB
	/+Ckfzp99DerkVrG5EsDimSjCGHhH2YGfFhmfJmlCaaEoYh0q1BzhcLeTxAevJ/1fJ94GPzVJSJ
	hlgwRsErL3VNib5xlM4ZZN/g5/Qda5LxRkjzGnYIICMcpI71xFeocaT8IuZQ8nMPM70UM5I9pkP
	LtdV9cX0jk/ZErzHbrovueUsCDsfR6xaS3sAY6dZV1kexApTJSWh175dDJChFLgH73x8jPwNejJ
	U0MV7NDu34kp7GhDf1cozQ8U6BtClTqatKN4Q6kDosV8yFDlNF6fysRtla1At1lRDhZ8onG1Nvg
	SQ/czXl6Pn5+iBrKLWRVVTSwcuEMkoWmHgIHfMBBGv0uFB747yQNsW80wkVitYHj3TOS
X-Received: by 2002:a05:7300:a986:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-386c6e458eamr30965261eec.3.1796163017858;
        Tue, 01 Dec 2026 14:10:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm48425085eec.4.2026.12.01.14.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:10:17 -0800 (PST)
Date: Tue, 01 Dec 2026 14:10:16 -0800
Message-ID: <99f5d4890e592841187d73efeb7f4fa5@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: linux-input@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
In-Reply-To: <20261201164021.1170152-1-linux-dev@morknet.de>
References: <20261201164021.1170152-1-linux-dev@morknet.de>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Steffen,

On Tue, Dec 01, 2026 at 05:40:21PM +0100, Steffen A. Mork wrote:
> Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
> input_report_key(). As a result incorrect key codes were transmitted to
> libinput and the input event framework, while a remapping was
> simultaneously being performed for the VT console via
> amikbd_init_console_keymaps().
>
> This patch corrects the transmission of these scancodes by ensuring that
> the proper Linux key codes are passed to input_report_key() instead.
> Consequently, the remapping for the console is no longer necessary.
>
> The Atari keyboard driver atakbd.c served as a reference for implementing
> this fix.
>
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # native Amiga 2000
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # FS-UAE virtual Amiga 3000
> Fixes: 5fa28ea42f28 ("[PATCH] m68k: restore amikbd compatibility with 2.4")
> Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>

Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
console keymaps working, and Roman Zippel pushed back against switching
to standard Linux keycodes when this came up again in 2007:

https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com

It has been the driver's behavior for 20 years now and changing it will
break setups still using existing Amiga keymaps. Unless Geert wants this
change, we should leave the driver alone.

Thanks.

-- 
Dmitry
