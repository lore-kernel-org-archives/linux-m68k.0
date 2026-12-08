Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721187;
	b=KazC1aQJDUciwLDvbteCBKEr7tYk1WEaldUmL+T53gcXjT6HVlYEInPGJn49YIVWhYQL
	 8z8WCVRoCm4nOtU2MsGYCWeawVpCIeyjPUrj7asOsWNYSd+ozFv7Fw0mbDsAxT/h8trUb
	 vHlOcs72clKJeJsvipHgITCpyNSHtuYyPjtiJKvVdIn7mTLjYGK7V6Rt7InGDKARRVA6m
	 vkctMtY1RQxaPtg/GS5dsSNR+q+kMY2/xbl8AtYTqtp8EO3Fxxwc9wjjMjN3cFOh2elHs
	 DdXMxYt1MfMPqFQMeHF0lt9ZZo3levPXZiTc9d/GURSzsUvNRVgSakGEIwuKtz610/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
	b=Hi+hI9Vn6KAi1GYIihbjPtig0UHfI33C99fdg1dd7Id+dKbf/2IDeHBQn9aCjTnjEoAS
	 K27CNvczGIxrYmwNAiRACWWcV62f6GrCa+I7YRYbU49s9rVNNQ52XOG28iTmsqB1pwRio
	 bdWyIUx1HRLq5JKqubER0Stz1ldjvfgIseHAKctBdDMMOd3K9FMA06qXSUV/2ZmWdF4AK
	 8WCKMlbY6XeKz2cj/CVobI1mrQRvGVcmB5R6Y9q7hkubasz6VKTjec+ftzmMD9jb6FlAQ
	 BGN0cQqYOWI7zCypgGAyAqMcTp9SA1S16DSPEixf5CpXUtiTR35I0TvvLbXbm9/Mz1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOP+ltWL;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF8C606A31D
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 09:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOP+ltWL
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso3754407f8f.3
        for <linux-m68k@lists.linux-m68k.org>; Tue, 08 Dec 2026 01:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721185; x=1797325985; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
        b=KOP+ltWLnZva9NBmEcXeiY3vCsCfIp5Ep1RwMIvucj9se2y5THIv7oEIU+XixsSq/P
         kqPn8dj33c0MAkeaZJ0ltV/0n2c763VZ/ASA/rR/RNWvVRwMNI2AwCE42eDPUPIVHJrl
         bfZQ/S5aOpMNFQSS71GuMqAviMZroQudK3MxJlJuUHhPug76ckjRAcn980s8pwOgStQj
         VKfClikz+mC+o4jjvZqsZ2UWhzftjrW1Q0CLxX5NNNv6jq53N5TuDhSUU6ny/cBvvEYn
         e7vcHlNyA5ami5dLC9/K9u+KGdlTpiSJ9/jvLX27i0tpObGJU3vAmhicdrJJi/7HpLmu
         XBwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721185; x=1797325985;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
        b=v9xK69pIjTwP0DwXqteBuMt6BOh4fArKgpddsFCS/fIP1hkR0hsL9WZx4VAAl6SaQy
         exOVq9l/4yhu5m5rgxyPN5nJYd8VA6gfcmhBYkcbwrzkeLHW7VJ1bulNe4HEuhTWrRBy
         s99s4LLbu7MCgmxsm7EoCaYk+Mk6o2ZREdqNgaqq71oo2Ix/oM9X/Bz18m8g17Ri5q9E
         Zqy/JsgC46d3fH8hTrBl1xOHnzAcdluczopsYswj6uXlljp4rLagTVVf5Y2Skf4ukYLx
         JBnB7qKvJeMs26bbXUpxi1D59YSCB7YPCAEiJSAmsWm7N5qzh1M76NVVTEoAoPyQ5uGd
         h97g==
X-Forwarded-Encrypted: i=1; AL+hErFEJ1l6tI/wiNyMUNpoJIRlbBWP4R9Ag41cO0dwcL0/W877C0i7C1dsi/Qi28lQo8N6vDWe75UTCC06@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGEK/sjOjg/5p6YzgMYxiSBTGs9sZL0keBhDqehpjiLnHGcgIUF
	bFX+fanba/K/ta9F8rCyeRy/D7z2XXyVozGJ4gKzzLYIaQTfXy63xGac
X-Gm-Gg: AZFdTZc6BeQgjGN/jzn3FS9Tnka/mYbSkFaVeUjqB/l9unlfjJCAfDOLXdPt1Th44jP
	dTemWfTsrEUCoTjffY/L5woZQmXVBnfXv7es9fT4Ycn7NknnYHeXvCJZnG6U/gY0XDzrqRkQiR4
	VWKiovA5JR/cUF8iAXk0nb60BFE/bTAouNs2fvC0AhBS6KAMhVFYxQ6vqj/gf23a1m/zKsqV/Pn
	V/+8bqX+ezlhGDzmycKQ9m6mtBiJ5IUU/aZznLkasHHllkDBaeSShpzOEQl3x5LDDcD5Bxz1Xhl
	4+i1zIvuE0zk+JzuL6HVcqa8UoHVY2ULnxMs6oXgiHzlIa4STPrQ7lOfIFzo6OpCc3yKO8PHY+/
	mGvkLocGGBYi4N3iphdQc8aZW80y0nGye6HX00B3tPscFNZATxuVskhwLuZncNW9nONNtYj8ZW3
	DQdGqwJU0IiK/v1PqvMsmXuK5dCsyXFG8nhgL0ssGqeBmxuHc0caogSRFkdxVmsPG96KwYbJpbb
	Ee0BGucmLh/8jlqIDem08CnFrtZXiIRdwYEtigMOx2z3qB7vW1uMavqwpvvLONCX7cQBfsFxsRQ
	qHJV0de3WCyvpqX0fvBbVZN8JLTIWx/XRSNa++npnvMa/E0ohxi2L2tLuUX8IZZu
X-Received: by 2002:a05:6000:601:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4d1e9379dc3mr27361142f8f.25.1796721185166;
        Tue, 08 Dec 2026 01:13:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm30513919f8f.11.2026.12.08.01.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:13:04 -0800 (PST)
Date: Tue, 8 Dec 2026 09:13:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Graeme Harker" <graeme.harker@gmail.com>, "Finn Thain"
 <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Wolfram Sang"
 <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and
 ndelay()
Message-ID: <20261208091303.7b0dd369@pumpkin>
In-Reply-To: <b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
References: <20261207183029.02ba4658@pumpkin>
	<20261207193340.1754503-1-graeme.harker@gmail.com>
	<b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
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

On Tue, 08 Dec 2026 09:26:15 +0100
"Geert Uytterhoeven" <geert@linux-m68k.org> wrote:

> I2C:
> 
>     drivers/i2c/i2c-core-base.c:#define RECOVERY_NDELAY             5000
>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY);
>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY / 2);
>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_NDELAY);
>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_NDELAY / 2);
>     drivers/i2c/i2c-core-base.c:            ndelay(RECOVERY_NDELAY / 2);
> 
> 5000 is rather large here. As this is just used for recovery, I am
> wondering if using mdelay() and increasing to 6 ms would make sense.
> But most m68k machines do not have I2C.

Aren't you mixing us and ms here?

David
 
