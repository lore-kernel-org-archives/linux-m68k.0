Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305159;
	b=m2srZH5QtguGWA5q43KQQ2fkoCtVvPXjG3p3TMXOMoNMu8y9IIqtuXXLiOyDvg8UWgHq
	 tZ2eh2QY7u8z3kQmtZavtHircgWpRiSGLb2VBjw2m1aES6GoDcZ1dLZ/Nm9Nnhkls6kv1
	 ZLO049MrmhVB+EioxcXoBZYZGLVYCGunpqoPUfVGa9kS24DY3NATuqCPjNSWMGsv8n0lk
	 yIr9GeoLVeYIwD6gWI100qpU0jLer3Rasn1F87Sl3ohqQT42+mkN7OYbCoVCjM4U2IAOb
	 Drsa829/ug+bGJ6XrbIOOBYumzIn3k6g3CyCZ9sEj6Z16l0B3woqfcmUYrSKcQtnLxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9V17mo/p5kb8YNPHpCVh6yujH6PYd4bfQALYPfIvmW4=;
	b=1aFwjGdoAysdXPHUT5PL+s9OGKqtcA0kRHAI1g4LfsKAamGEDffeeqyfSV+VuTteOMDA
	 2Od1RN1ZcGMrsbirsZLRc3vxl+FKRPacj26o0q0eyqTnaY33NZTkp68vfciRaprWSTx0l
	 nr9/S1F9Fs3HPXKk+JLKqMiDxycrKf0ZKVokkAVzmJXYRnlLk+UpGe5+Q7/lQF6HBwfc7
	 wyJXpMQ9dLM2xo9MM0RcKk94KY5MzFWf198eeWoyMNWb8y9M+8oUvmDPDqM1e0saEWh4j
	 a7UNHpR7eivmtij4Cw0PhypVJDsdSytPLVYW69Vqlds4OGa6w1T4jLzZD4Zz4rbv+tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=pridJJnB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EF8606A322
	for <linux-m68k@vger.kernel.org>; Thu,  3 Dec 2026 13:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=pridJJnB
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1aefd1bf74aso783672c88.1
        for <linux-m68k@vger.kernel.org>; Thu, 03 Dec 2026 05:39:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305158; cv=none;
        d=google.com; s=arc-20260327;
        b=ZCmWc7eW1BD7e5FmTWdrCNVGp2+Ti7TbYWY6s/DAqN+inV1iUW5X80/Y4/6Roicamm
         HuFYeXXPKmzJPgaZxMXiezZf8NMdo8lbwI5Xx1ZuKoVcHgCQdCoPrJbykfLo23NjHbjx
         rdIYnhcjnGPCUqiuIAGh8Tz1vkYhcgVa87TPFq0U8SqVwh7s/a+LqyE444domXz+xK0E
         32ClBV2trlhJyu+Qq4bmIsV7XamaKOAjNGO3so7m90pYszEYxVxHgOK6zUEyFzNGpkqt
         jyydfR02YWZa5rvB251mt9mT6jHn4mllUvsVTfTlM5XqVnwDzGN1tC4ebhuIMXLG6fRk
         FqLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9V17mo/p5kb8YNPHpCVh6yujH6PYd4bfQALYPfIvmW4=;
        fh=jHQxrmQiwALYOmMAEzKOItxEbC2bQZY9HiPLEJ1Hj5E=;
        b=h3fZmBAL2I2VkWXbko88qT0udWOpq/vu3GopoVZphuicQUUuqtg1T4u/C9WypUv1/f
         NI5CiqKkqtvdO9PWnBwkAUa6uNXJ8tGO3StHuwzFLOJgDVn45f5pfbkig07mDr9sbJ0v
         hrU3qdpfSxB5mNaGbnIG9TzeQCRQ7Y+sBuYlqSDGggB1tTKmr7A6lkUqplIir099f8m7
         NAmeSS2ZqQ7IWXmcLhtIE6Thz/oX8li1zwbF6E1uv/XsDA7zLcIOgRm+YnlWP3yrf/TS
         t392AdFw2n5WOQ0Ru7h89AEodhK3u2DTQvoQc7gMnwV4jkC+TmJQZFKjqajC02eHWwhx
         KViw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796305158; x=1796909958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9V17mo/p5kb8YNPHpCVh6yujH6PYd4bfQALYPfIvmW4=;
        b=pridJJnB7re0LL8o39GhF5IEdZoSc7hEmO1ULlpGI6bYt4gezegDTn289sr1IbTR9s
         gk7eXY4EUtYSfDePWrBIxsPY9eSwMxKl0wq1T+aqvfRxZBClxR2nueY61EJMLPJpO1cz
         CVQAlsUnghC1ZLubfL/LN8v0bw7J7XiF/Hddk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305158; x=1796909958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9V17mo/p5kb8YNPHpCVh6yujH6PYd4bfQALYPfIvmW4=;
        b=n2lLigoU8VHmBHp5i70SVYv9r2X/esb2NI0CXq2gYDse0l0x6IWlOAEQKawZ7dL7dS
         pLX2LxP54GM6UOHBlZSJ8sHqCA8Fxze0gT6f/lR05TMXoNuNYgNN7bK+TnTwzYXos9/1
         mCqoMGEJtLl6uy2h3ntWKlW7/J6sXTF4RW7eP0XqGrTyap15pvzu8Tp4ZvktVyTOL/l0
         cCuCzVXyZ36U6SidLZc3noegO24zKoxrJKimLJBCV5qfSSjBJKYMBCkyZsOU6r+F5k+g
         ze/JygrFUpbzQZLqiZ9GmXw1MGonYop9pWM5yXuASdPJjkF3BprRu5KGqVY7cjoKUb1t
         vB0Q==
X-Forwarded-Encrypted: i=1; AL+hErGl7Txcd46WUYX53m/zRsm3nOfCmFoNR4/ZqVMWjukhwKVjCHD+Q/NqXSGLCUiyfmph0ZSPABZ4o675@vger.kernel.org
X-Gm-Message-State: APuU4Z/CPlzFFVTgBps7tXiNS4UIJp2m9jeByzgOQKcXRWUQ/2ApNVe3
	c1x3qfxW71v7zZT0OTM8Vnj6kR+/Oov0+F4CEUG/PUExhdhqWGhRd6WcPInTdlTGmc0wG1sZrBD
	datc6j2SGnt0Dw2yhAHwhEV9KYThrQbAqIfsPLnj4YQ==
X-Gm-Gg: AZFdTZd+W7St77cLWXVfae8UITIiU1SirT90uUTaxaefJi+f7Vj65ofigTs/GTILQHI
	092eWbSMaBIaUmMLSGMql1NBucC8OgvfZA6XVUAD5fFkj0wTZLPynyopurSkJ6a8fNyplox30dc
	Y8UnGDDQwQxn1q9P5UTKGCjfhsvFlirfXqlwJXBX+HkpzAxltr/wYeBy+S38klXVNoua/GIOKtg
	hOLz3UtD6RUAcEMjddseID9/efmaz4xcCszp/SjAyTUUohHmAzVzOHjj/bzu2atcJRvwVy09NRz
	wQBbt9xX/X2EscpqTNYRPSOD90Yt/2av+LcxbQJrRD2NECvWvZLLOXJK161NcwmalqsSe74SXGV
	YNGzGv4MlX5QB82go+k69Pu6A32nviW8ppfNrGpg=
X-Received: by 2002:a05:701b:4509:10b0:1b5:1a15:5d18 with SMTP id
 a92af1059eb24-1b5ceda6ecfmr1650388c88.14.1796305158034; Thu, 03 Dec 2026
 05:39:18 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105132752.1226267-1-linux-dev@morknet.de>
 <CAFr9PXnkjAYc7OWc4TVcKZeJA93Jj+pPAz=5u8rVRLTqCq8vvg@mail.gmail.com> <1a81fe11-524b-43c1-b1cd-e8667f76d593@morknet.de>
In-Reply-To: <1a81fe11-524b-43c1-b1cd-e8667f76d593@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 3 Dec 2026 22:39:05 +0900
X-Gm-Features: Aa3M54ohfUdsmNwiauWo2XqCa80f8xrB_a15EL-7F3yUmYVwtxbKUWqmX2J0HM8
Message-ID: <CAFr9PXnUSH0xxNEGDwQOTk=YJKkH_2zDVsxz2He+rSR3Ey0-Lg@mail.gmail.com>
Subject: Re: [PATCH] m68k: amiga: lower min_low_pfn to make RAM DMA-able
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thorsten Blum <blum@kernel.org>, 
	Denis Ahrens <denis@h3q.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Thu, 3 Dec 2026 at 21:58, Steffen A. Mork <linux-dev@morknet.de> wrote:
> > Can you check if the following works for you?:
> This simply works. :-)

Awesome. Once I've checked the machines I have all still boot I'll
send a cleaned up version.

Since you have an Amiga and an 060 do you mind me CC'ing on Amiga/060
patches in the future?

Cheers,

Daniel
