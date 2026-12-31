Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715651;
	b=t9wnJ7O2u+YqOsaIYwKCc7nMkzX+fhJlt8n14klSP/1G1yBTuQxuG/vLnV74bV6kDn74
	 V/9PkP71qoeYPaJ3C5rITUwEXB/pjY3Fat5vQqy2m1xirRuoEq4DAbTRo8fVTjmIg+okk
	 Jh6lcM+PJsCRCLLNKxJ9Veo2SW7MIWJyBLCehzSnZjwXPK7jWFowXOKEYKPoj9VeHkHo2
	 Mjg3lsqyrqqzVCSBbEvDjUYheqvq7p4hmZowemHiL+3eWPyuL9eyxBqszGpB2GqVLzs0G
	 WONp8Ys7BMsEjYgUOnRxnX+hGUlC3CeWtEpfAX3JSKVMxjNo3PI22ylb0wrz6BRO9nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c2wHnD6o1UMmtj5ZVCmvNalkerPTHUj9yrvz5et7gH8=;
	b=qxREHySUMF9Rkt68h+LmyvQqZXYGAP7RYgxpJIfbh7QyBKPk6iFdvAReiMc4ke63gCqB
	 9BDfR5sbJrIN1fhjSodVwsr8/7YpFFPxOBn7dpehIPI2erBVKCfoVKjwLMl/Nrue2CiA0
	 tcUbMID5ZiplfW2aRpn6s+XyKJQaBd2OqoGDEiN81v+W4OCwhScRb+WUX+gW3ThIGn1ve
	 NRMjBHIZXddoV48ycfzpAAhI3TS669ygON6arjscfsICdph5ziljOzz/AUGhXpDyAOy8N
	 juRhq6GunZ/lFLU8OQbXKzs0Fq/Eobj+jJweWppAYjuE2m99Jrvmx1BPD6/YnpHpLsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+jjkhpF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2202606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 11:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2202606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+jjkhpF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so56660105e9.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 03:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798715649; x=1799320449; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c2wHnD6o1UMmtj5ZVCmvNalkerPTHUj9yrvz5et7gH8=;
        b=I+jjkhpFWMYZ4PUp9HFG1o9qsjhKVkcoYezq4z56wds/plesf+vqlDqPbICkvrCeoB
         8rOic4K9E76RdR3CUnSkG3vZ8fS/b5IWkeNL70kRz1lUIXP5Ypy1g9dwiLhg7hWO3jHx
         2Fpm2gxV/mvLh54amdY0RLvPDeNA/7GMgcTN2LGy1MwxbexE0V2xnydoJTMh26JdAN/h
         k6zoKrsSAa1ctI9KqjwkOV9yZbC7BTE+bVMGx4ED7Mr+WCS+ab82z0zwAjNXUAzeweaB
         30JMvjnyxLB+WWheejy433nUUG2BXtjJ3XnPg+kSkyrTVV5lyYJo+pYVeVHKmg/QzN0U
         c+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798715649; x=1799320449;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c2wHnD6o1UMmtj5ZVCmvNalkerPTHUj9yrvz5et7gH8=;
        b=mZuSvDCPIYt/dpAb7jiSpweXEsM4muNfPJIIfwjnjufbNMEnwA0DpfKusaFrEy2geU
         W76NVXYs3G4dddS6w18R9Hlx91LL1JXN3mAfqG9GtLyR0RNjWWD/p9477AI787xSVjWP
         b5PMWrloRqNEBpaa0o/U8S9MkuXXxBrg2JD3QXBMFW5x0dWOwbIS2MI4uNfk8CqPA90V
         kUUtbo93JtYrXVrIEazcIo9vPMlqMTkzsl2Ts+CWE9+YGoHahOdaQs2bcygBcHgOGRMq
         9cZKK3hioOYUW1PMGr18PDsQYRh5Pis660oAzV5786wlU6bdPZQMj/eb6Ute2aHR0Wtl
         ghMg==
X-Forwarded-Encrypted: i=1; AL+hErE1Y/c1rieif/yevQwgIDGpPjoHqGsDkWhI40zEZ5LC9arwCijOzJf9b3OKflhqlDORpXun9rzhRzXs@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGi9TieFl5ccHHu1TJhpD4DtMvAWfXPuIJ4CddELK+//ziwmZSg
	TPKbGnMpn7JJfqyIvRehs5Aq9i5KqLOo/0i2vKd9Fxdkvj9d/yh6G646
X-Gm-Gg: AZFdTZc3MLpIo3UkrPgYNnvsDYW3ca5n6A/dK0bJJBXR0qW29OM4rj84HAcjSFWIihh
	cFQ2g+gTWdKGVkc/gJz1nvpV9OIthhZJk7QfaFc7VNvi2wds/CtiWD+gijYAw0dmtox61q7GQ3Q
	dj1nqZ3ZfMBfSlfCAnpDu9oy3cCwENEV0BuaMXzALMDg6BPg/GuKGZs31PakPXXf1+rdFxoOomq
	5g9F0bJ4ElLujqnSLOOuCHOcrDmRYHhZFGCggovg7tuq6TDKAedxgYRObzis37kgVtxumYFGsuX
	7Kxc26YyYI6ilujEIzmtqEpbbaS0QNRJW42c3WLmWxNb1ep/XCLcK2GI3czus1ecy8lMdKlPaYq
	uF1mtaJJWD9V/453uqhTT8E5DP78ORD0oZtiOfqRQTxRh7HPbhaHQ4bzKVfQFXWZE4yR48HvU5+
	jg7BChvVmOL8gVUUBcLCKSMBviACjLl3gBLkrxirLyfYr9uRX1JJnvZ4IZBWCkCe7vmY+z+V7y2
	FvcLWPS7gijaYf6wmoeq0hKch4Iv2ZlayDmhNJJOWE7JAz/mTB/stUH959G11IOqnkLYsa1xY43
	KXZpcs9wtIh1oz527lA5Gdppkiz2eEbr8Kby1hQBBG9QumgprhTMBTnX5lEBu94Bsh6znzB2Fr7
	9T7tCI4Qp+MU=
X-Received: by 2002:a05:600c:c4a7:b0:4bd:b54d:318e with SMTP id 5b1f17b1804b1-4bdcf8d71c0mr448868685e9.21.1798715649006;
        Thu, 31 Dec 2026 03:14:09 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm265002765e9.14.2026.12.31.03.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:14:08 -0800 (PST)
Date: Thu, 31 Dec 2026 11:14:07 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: Daniel Palmer <daniel@0x0f.com>, sammy@sammy.net, geert@linux-m68k.org,
 linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <20261231111407.075434c2@pumpkin>
In-Reply-To: <azWiibkZHDtSAlSe@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
	<azWiibkZHDtSAlSe@gallifrey>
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

On Thu, 31 Dec 2026 00:32:09 +0000
"Dr. David Alan Gilbert" <linux@treblig.org> wrote:

> * Daniel Palmer (daniel@0x0f.com) wrote:
> 
> Hi Daniel,
> 
> > Short version: Have a QEMU fork that can emulate all of the supported
> > m68k machines via the magic of LLM. LLM also fixed the ones that had
> > bit rotten. This series makes sun3 work again. Commits are cleaned
> > up but I have intentially left most of the comments intact as the LLM
> > debugged it not me.  
> 
> Nice! I've just booted this on one of my real Sun 3/60s (log at bottom).
> So,

Maybe its time to get my one working again (IIR has the colour graphics
and I might still have the monitor).
Trouble is it doesn't have a PSU, I blew it up trying to get NetBSD to netboot
a few years back.
The 'magic smoke' escaped from the main power FET (open circuit), the part
number didn't seem right for the UK's 240V (+10%) mains voltage.
I've never got around to wiring up an AT PSU (an old one designed to deliver
all its power at 5V, not 12V).

David
