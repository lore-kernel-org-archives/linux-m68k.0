Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723045;
	b=ApFZLaQqR446FSdquqDRCn6TFQIk1ckRBfU50nTC4v+KTOia+Xdk0J52eIcf0AZReScM
	 nrkCD/ZH8ano1dttf+Xy2Cqoog+N71TO+jqb3GbS+dZSguBhqqfkzw0E1mE7HvqBPRJDg
	 BvjH53D43eTpteluf1kki+5wtt0Aa7NoQL46saSPdkHh6TqBm1EY8jlBfAEO5NE6XVE/l
	 XJFoNZd5HxNunb4RUeefBz2sAl8isHx1b/tTSXEswydGamDLAXGRJLmfiAlXI4Od0n5rA
	 X4ylONMMFUPNZ46/7yOSpJgon1tzULIPsFYRJDKzIUaln8fXBFudYlH2hH99P6CFuEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723045;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QRv6rmpdLtLd0zJfo+sodOaDO3gB8PuHGddld1lRctQ=;
	b=SGmizdgRrT3z2IfcLJTSlS4wcf1jGJueeXHxs53ERFruzR8JC7FpIeueABGpOYHd6TrZ
	 YR2elYNZQEbYFJD9ULOE0spnA7f/ghBAlKlH7IZG2rPg2UMj2iiXgsGVJ63dulLOtr3+v
	 d+JT9EtesHy1QVfTpzSHZDCshHmmE4sfUuvgnlCDY5r393R4NVALZOR6pDDyip2L+bCYI
	 7HD2HMLQ62W+ajX9B0/nJ3jBK1YOH+N2BKdPB4EbmlAJX7M9atMD6wai9ane5GV+MSgri
	 WGtDKsLSMSFCtdzgo2ai7TF0x1bq5zymRYNjw70my3WaHRU0PwSRQE6f+b5x+kD6KGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ytwgmpkb;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F27C606A31D
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 09:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F27C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ytwgmpkb
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 14CC21300FD1;
	Tue,  8 Dec 2026 04:44:02 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 04:44:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796723042; x=
	1796726642; bh=QRv6rmpdLtLd0zJfo+sodOaDO3gB8PuHGddld1lRctQ=; b=Y
	twgmpkb0YpilpmKTkiA5dracjYgltwQLFZXFHrD52Uy6eLSDyRQH+XLJJ4wipww2
	FnWPL7AnUI6CPX6kzyBvRD0juuKfZm17H2LRsOnAfNKikQVVwVfzxz9zRf2556qh
	bDwm/Kd+zVno672IJGD459YUzx2A0m+4I0QartebpgSy+MI1u/2pdvDvjCsyqeHT
	iPpRP+3OSlbxog1KK7JIFczzw5olzPCV0Ip3eTYBmd79agUjhCtI9LoRfMWcD8+2
	0T4P2PuNX703gxXsIshK+a1VW6SGDdxTkjsf6Gm+7Gz3cUpGXs2lgI8viwNCoEQp
	oLu4BZzMR2vcJcN4uGVmA==
X-ME-Sender: <xms:X9EXawrRosFvPm8PFU5sNFLaDSuroB-CUcDJ4TQCyX_5CXHLhm244Q>
    <xme:X9EXaxfR6PZD5rraiP_pQCO6-vI3eggn8bDOZH9TIsaN-3TL1-NNQfaEF4wpNLb_a
    mRWxMx8mYTsIi87ksNCuOeP4tgJFyTaXb2ynyuW13rX3GzeMJ9NLKST>
X-ME-Proxy-Cause: dmFkZTFbeQjpRlNoq3Glh4pP0gsyYKTeccY9v/nVj6hax2EF6/Ibv2Yc6Cc4vGScG1ZMk+
    R+bKK/DzK5OYPtkMm9OjIY0ko/FfSkC7K9P7LXncpq5Rv0ppUG/6m+yG6va0oUkqenAXyP
    agcS9jFVdUXjepE3QZT9eIzOQV+7SKsIsDukRm3PnNw3sebayWLwxl1HlxzcDD3QePru9m
    9DN4U7nVDt24FF8LcHCQdt9v2WJrBg6weHuMWHIf/+W6RXkeLeQ2sAoAhMMvyJKSfbpfaG
    7XAWJitPxNHkAhuCeozGrVRTqfz3WjG3zLzsMa58I+uLwmDHtbo5K8N/URArjRnf/hdcO2
    x3JtWifR11WRJojomFXZccxFti4P+Yrz2/Br7XlrgU2BHXuToERpIyxAbyGr18Za3JCmGI
    bzTvlLbLIkcc3wqC4Kq7WEP+HKRVcrohLQgTA+GGkjiDEoYHB2TszcEgyqO609omz25poA
    BBMFJcenZ43aGtT+fejdq3cTpjeK6NsKjzeQMxCY6UtVwOjHjD092vKqazQW/8BYxdovYT
    0oEwQJvnT3Rb4IlugrOz3pxfZAODXKXWKas5Wh3ML0VKuh7Tm5Y3OieAc/v7FR77RhqhDL
    8rKd0lTRelHJKdlZkj4TEzTisZfekYRa8x5w0SVMK8xb1+6VM4gmkyM5361Q
X-ME-Proxy: <xmx:YNEXa7tl1WwuDD5oFLBJ2BUl5rJPufVS-JBh5spwJmt9l_8UqAyC_A>
    <xmx:YNEXa7hND5ECirOuLJ5YSIIYM-JXF8rhuzBwqDTXDdUfG9kjuqdXVw>
    <xmx:YNEXa08lhEzA0V5KeKBo9KD-iHcS3i-MmAE-9JwJx181IVMVBTyi1w>
    <xmx:YNEXa2v6hakU_P-R0rI_Gaw9ybigtdMZcUcmjyUDwsLOsUcMPeMPIw>
    <xmx:YtEXa536lkYE7_GkbJ1NMkSB1JZL1Jd3vJ-lv0qIEO1Wcct4xdwVLKvH>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5A5D0F800A1; Tue,  8 Dec 2026 04:43:59 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ai7BhWdQCPRB
Date: Tue, 08 Dec 2026 10:43:38 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "David Laight" <david.laight.linux@gmail.com>
Cc: "Graeme Harker" <graeme.harker@gmail.com>,
 "Finn Thain" <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org
Message-Id: <db8bc56e-4bb5-451f-9e84-461f02bc57c4@app.fastmail.com>
In-Reply-To: <20261208091303.7b0dd369@pumpkin>
References: <20261207183029.02ba4658@pumpkin>
 <20261207193340.1754503-1-graeme.harker@gmail.com>
 <b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
 <20261208091303.7b0dd369@pumpkin>
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi David,

On Tue, Dec 8, 2026, at 10:13, David Laight wrote:
> On Tue, 08 Dec 2026 09:26:15 +0100
> "Geert Uytterhoeven" <geert@linux-m68k.org> wrote:
>> I2C:
>>=20
>>     drivers/i2c/i2c-core-base.c:#define RECOVERY_NDELAY             5=
000
>>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY);
>>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY / 2);
>>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_N=
DELAY);
>>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_N=
DELAY / 2);
>>     drivers/i2c/i2c-core-base.c:            ndelay(RECOVERY_NDELAY / =
2);
>>=20
>> 5000 is rather large here. As this is just used for recovery, I am
>> wondering if using mdelay() and increasing to 6 ms would make sense.
>> But most m68k machines do not have I2C.
>
> Aren't you mixing us and ms here?

Oops, skipped too many digit triplets; udelay() and 6 =C2=B5s indeed.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
