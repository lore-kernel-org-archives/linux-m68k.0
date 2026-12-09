Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815063;
	b=D+uIgUW+XrsceL0mPSKm3t1azkcJbJZnzFxV/W0fNVgFE0RWdjmWdr0TVFljNYm2aZ7o
	 4QRq3MhFoxSI1GsWvx8HRFqTlwWJ7GlPkSAp9hc0q2BFHqowiNcKmLRRidYIV4+EKgoK1
	 31103DEBGElQLKLM/Y2OtH3CdRuKKXrnPvrsUDoQFNAYIA5puq0T8Y4oC/G6gIZpTg0UY
	 rsEeziIhWtqH4MQ1pdEKbtuNEBFCoCTwD/GBoVsjDQsLIfU8EMjbypbmMiaeQUXeZqqaz
	 nS2lYxCC9vRm2x+TjvYpILATQUX+26HxlnKBKnFyM9zJLw/5LqWXW0kH13V+qJRMrNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
	b=an2+55AllHwYKmvtpR1uO1JDuZ4bbCWXgfOVeaTurgNRTy/Gzc4Uiutcz4V8/sT6+uAM
	 DmRi+t7Tgi2OFgWgcnXb2ICkwKMdP1iRC3/8WciaNy18wothst8iviMTpohyu39DFUefh
	 QTmrjrTRvxcoyGKMvQ7w5SNN/qDeJcorfDdLAU/GQdu8pzAiIA8c7tuv5HArwrOaZtu0q
	 YprXPBErINiCCegvzVgXSoZs6mg193vOLQH5yP5Od2e1qxj759JOde4q8pp4MPsa1Rb3r
	 8QJ1EHsbYQcAyxAygMRQyJ1QZ3KsONR2J+vPJmlGQCVJOvAA0R/8LD96/1qd6WyvoFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dln9hb34;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B834606A330
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 11:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B834606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dln9hb34
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so552749f8f.3
        for <linux-m68k@lists.linux-m68k.org>; Wed, 09 Dec 2026 03:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815062; x=1797419862; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
        b=dln9hb34RnlTGZCJqtCgQI/1o162h95cPRRqC0jUU5MU0WNT38+Js48N1TP28OMbUm
         M/e2JR086HIKcw9pMI+n+AY9G8W+0e4mL40XDmhiFclaaoXs0avAR/lqShyfSYM58iFX
         PWol9m+S+a/xB8lVvQ2ssdc9lllxlq9eP9t51t3u1MpAL0IOdWdfGBPBvUgmZEwuCgFr
         HnAma2m+vAfrJHD3Ofy2JCmZ6HJ8HK8MClBAGGrfAlkMY9os7n7y17jSI03+TsnsnXCz
         od+jsf6Es3zfYlStgTfc1UY7cwonKHKbqdVNMgCO/Amd/vRumsNrp5Pa7Fojl2QR6Um8
         aTBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815062; x=1797419862;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
        b=IwWQmSfwWLFnTC/QlzJNcKOhURR+MZDdKztFMOalw0pD8wIMXz2Z4xhbJVce+z1pjh
         QwQNdn5KmXWMcfMDOgnVBofiZcPrC65LBRHy9kexDEG/wgqWnY7A72fDrNxEQA1HQIWg
         0J1TAZj0XXt+qXdHMYZMJZ8tHEpNR8cncS66tdkMUiWCd6y+mHSKpz4m600waetGLph8
         T6/1+a8MQqniZIGCVpHNhzN+UI4HNcWwaxlFbcObSSgE+0TXtHeRkZd9gRHkq+RsgC5Z
         T7ik2tZqrKwluDXN1ljWHg1xq+/kTtZOlgOD68FcA860915WuU+AQkD1D+kS6ZamjIH8
         NX0Q==
X-Forwarded-Encrypted: i=1; AL+hErGwXEW554kwwvSrdWrnkvBQKFP9CfUkB97ur7ixmJsIF4VjTXFCzyAwAyMJ7M9HUdvvD2p2G0PPLMTR@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uFJ1PXyYIFH9l2ee3xNyubzmFZ9qGL0dtgQpWBPnaB8hTp5qOvu
	q5dsU1jNKJASWtUFoIZBnvgyuCcSjSJsHgPYwn4YFrj3wl0RcwCl30yT
X-Gm-Gg: AZFdTZe9ujWORZhklRH2A2cPNKF9nJ2VH0k6sE+ylLiA/oIrV3uT/ItryvMQvZdMj/8
	Mh6tzpcUCoi5a9F1egn0JfhCxUxkSs0/8VXg7f5mnHykfbHUVpMw+2mCdlNQ7dA51O2ohzwy7Bq
	73xW0UrLzeLzptMow/N9gRZjLRV5IIpQ7P6AMJTWoTytjrR74uS4aaIrq5WpqPqns++9bUVmV4F
	Gg2NADv+Cuaxfe1RCAkswVCTgbdR9bIsJfsVHc+6jcvZzikDnGHHATJO4PWMJL3YrBdYXzbGaLY
	DPJdHOv7UF+gw6EfCgClNZa0sWCJa45CFBNcyGIR0s386pMyV8luzfaHdbDpGwwwaqIrexfRzg2
	1srH4vx6hLaghLXo7Bm8DXBfgI1mSOsXOeT+1g0+QEi1iD9mQ8b5EH4CQDYTyXu0WgEtpWQfy3c
	mujVLzc1Ha9xff/G5x4Vi1QAMxFmClfjwFmKyy8/NmRhx+ODlWSevft3mdrYJbtgnj+sbzEAEB2
	7uvm0apwJzWD9mncN10/Tco/+dO15gQHGJhQ6b+FnZxLCBk7N3HbRnyMfrNwqAABOY3vmNvkKgL
	bMDCxdW8XiDnEJMt6dlHYMIUeU36hm95+lnV9txYag1peea1zaZ3138LldAIpErP
X-Received: by 2002:a05:6000:18a3:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4e04034f62cmr6606671f8f.3.1796815061760;
        Wed, 09 Dec 2026 03:17:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm5626043f8f.39.2026.12.09.03.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:17:41 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Greg Ungerer
 <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, Frank Li
 <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Sashiko AI Review
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 09/11] dmaengine: mcf-edma: fix wrong BIT() usage on
 u64
Message-ID: <20261209111740.1995ab4a@pumpkin>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
	<20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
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

On Tue, 08 Dec 2026 21:35:13 +0100
Angelo Dureghello <angelo@kernel-space.org> wrote:

> Fix wrong BIT() macro usage on u64.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
> Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---
>  drivers/dma/mcf-edma-main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index cf2048bd77bb..82fadfe4552b 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -29,7 +29,7 @@ static irqreturn_t mcf_edma_tx_handler(int irq, void *dev_id)
>  		return IRQ_NONE;
>  
>  	for (ch = 0; ch < mcf_edma->n_chans; ch++) {
> -		if (intmap & BIT(ch)) {
> +		if (intmap & BIT_U64(ch)) {

That is going to generate horrid code on 32bit.

>  			iowrite8(EDMA_MASK_CH(ch), regs->cint);
>  			fsl_edma_tx_chan_handler(&mcf_edma->chans[ch]);
>  		}
> 

I also can't see what limits n_chans to 64.

David

