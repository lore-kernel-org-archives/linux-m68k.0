Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584366;
	b=zFguJkwWEh0OHAmwXKUpMjwUtMFjSdSfvW6X+jw8B8q1V0eyrHf5g0GNAYlu8hgTJF1f
	 QvJ2x0o0i7tT2F8SguUpYfOeR8Vs00dRgl9aS27WIYrRyG1qu7G2sl+04RuNs/PD0qviZ
	 xdWre+dpYiwlg2g4OoeL3SE5x20D4PNYjKqkrHnvYppUHeyIijVofAZqopG5sNOQwooIP
	 pOkDg+9CGpSV3T/lSoWqcFs/04m4okO13Uea/oPME7wirW6NpMkegwL1q9YxufdXLNpR9
	 aEcun1WXlnKPBw0POy7gNBZCkc/l3/Ka5z3vKkoWuPjv0vzGn90aySCmM+DBj8zDiFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584366;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ACeCDnFrx7OJtRfk2LNDXTHd9q3p4XuSddpjiT9liA8=;
	b=g8LoPXVbNUfOoLXaJYuXSGBy2kLg4GqdaYKSyr41aIHa/3QTjYyLl7fURwPeBeBjDMX0
	 amYkj6/ooMICtU7fDB7KRXS0wwsMH/eCihOJlMywJ2FXQ8W18OzaSRFRb9cWYNt1n71Nr
	 dbRnvEYr6CWSeKGheyaDz6AE5D+iKqyWEzzbJx02jzBHKUtw7K83j/pjpdOb2jdYZAoIY
	 /w828tf7QAC+onEnRa+139Bs07eh/rYaxCaQiUfFBKeF0O+5sjvEPrfQ+t833deEaiYMe
	 erwZH9dNuSHfPjf2eFTJ/C8Lg9bnOPExOFLoK58/sJz9nAZzYgnt1ebaXPxza8xPMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963D4606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963D4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso1456257137.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:12:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584365; x=1797189165;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ACeCDnFrx7OJtRfk2LNDXTHd9q3p4XuSddpjiT9liA8=;
        b=VGQRwvs8uBDblFruMFoM3bx6UriebqhyafBggR6j7wt8UpARZVWNV7Kf9eT2mXhDRA
         ADYSqiLzXHQTox36UQ7KC03LgEw6vQaIE1IrEIUqPFerb3h1Y4fwkCSG6xly6FNUk800
         ZUqLVfKfN7tQTw8VMpWrm/l/th4Q5Fzj1/azBkaj1vs0H4XojZYfKWR8H+O0PsGPE3cn
         fIAnhBiXvSCY23wGlbcM6eBYx/7QP/rFluMT5Hha7Xob5VuJDk5zvtm1VUk4kKIbFWa9
         97T/BX1Ska8YtQiCljIfu0ZHoc5IozxwAFbboWd2mlbziGAc/pRsQtEk3XTDBp8zQOkI
         kzNA==
X-Forwarded-Encrypted: i=1; AL+hErFNks24qWH/FJKm23APYtQ+G+E7xORA5OCN1lWuw1+5dcAN+fHovmaXb9nNXL9Flc1mKvc6Fx1+Aj4b@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEcvQ7wCkR+Q3VL+QtNaWUFEhMFjUqrqGNcSaOIU0f8JKOR9ORv
	sK4fK7XhjCnAkCdWbabxoTJdCcEMu25qKTovOAVv0OKrLqFUtdslJy4dtdP2CKbi
X-Gm-Gg: AZFdTZcLnTbNH2Ea6bAlyRd0u20MmD0GTobrpemgRrd2O3Md4V6T2Kt/faPDGu7v8Es
	GttjU+Gaa6Cl58pt76N1JolLrQL6B5j1MCOZtJPYtOMeD7nZ2osvtSDHKGf5fDNKWqn89nOCuAv
	aLisQwBZgy+H5H5GmAKuAF+tNYLNHbwB5oE4meFVdtQjInFyc/AaqH/K4I5xq5zLVzonZEWdnPx
	UYJiMUe6Rt9xU/BizBzFpFA+U40Bf41YqTCzMrttwm2F1JMfD+S7cCMy1GcCrPZruqzQs4EbLXE
	Xs/G7ffgEaXyHvGl51+KH8nTwBtHVpIFk644wPOSiImLVkTLOrdkIhxpB5xHSe/jx8/EEczKsBE
	mNtRFOjNuTTY7j8CevWg16JWum0S5FMpSsCT6JzHzy3/nh9LjcCfjNrW/vfq/1GedAhn4/+rEiy
	LFb5u870pG6sthrfxqaPWL2Fnu62wZnRAjjdGSMEqJRRE4cOU5rMarj1Sr3Q2zwJd1+3V0DW3fT
	pzsS81VsjSIF004TQLYvWYAWkZdm5Xmcxnmm/n7qmXMORJnlSj60intMaF4Mq82DzgP6jcnoo/i
	J7t3v0rqXWwgDXVfnFWO7RynEXD1PZgsdaG/3UYF4IkSA0oWbhp1SIF/xgTnSzJ+dA==
X-Received: by 2002:a67:e115:0:b0:7cc:25bc:3b30 with SMTP id ada2fe7eead31-7daec7d4e72mr5975325137.21.1796584365594;
        Sun, 06 Dec 2026 11:12:45 -0800 (PST)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com. [209.85.222.52])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db14f478dfsm939933137.1.2026.12.06.11.12.45
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:12:45 -0800 (PST)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso1499599241.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:12:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE+OmUBlZKOVtgaK6qOgRgVsKAY4TOAKi5oROJIZnn4Y8VsGYrjLeMzZHUUMJ+LmloH0KmCSjCoGBg2@lists.linux-m68k.org
X-Received: by 2002:a67:ff8f:0:b0:7db:d7c:d5d0 with SMTP id
 ada2fe7eead31-7db0d7cd8fcmr2113020137.5.1796584364970; Sun, 06 Dec 2026
 11:12:44 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106232402.278217-3-blum@kernel.org>
In-Reply-To: <20261106232402.278217-3-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:12:33 +0100
X-Gmail-Original-Message-ID: <CAMuHMdV0m=aFp=Ak5KBhbEBfo35rAV6ZCorCZs4kqjLX4oveSg@mail.gmail.com>
X-Gm-Features: Aa3M54pf88pc0tco4tvZHzxVSQ-qimLs5Z1fp0yQejYbA2GImSMvqb-6tdGBetY
Message-ID: <CAMuHMdV0m=aFp=Ak5KBhbEBfo35rAV6ZCorCZs4kqjLX4oveSg@mail.gmail.com>
Subject: Re: [PATCH] m68k: atari: Reject bare switches parameter
To: Thorsten Blum <blum@kernel.org>
Cc: Michael Schmitz <schmitzmic@gmail.com>, Miro Kropacek <miro.kropacek@gmail.com>, 
	Roman Zippel <zippel@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 7 Nov 2026 at 00:24, Thorsten Blum <blum@kernel.org> wrote:
> When a bare switches parameter is specified on the kernel command line
> without the '=' separator, early parameter parsing passes NULL to
> atari_switches_setup(), which then attempts to copy data from address
> zero to the local switches buffer.
>
> Reject a NULL argument in atari_switches_setup() by returning -EINVAL so
> early parameter parsing reports the malformed option instead.
>
> Fixes: d6713b4091a9 ("m68k: early parameter support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
