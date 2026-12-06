Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587673;
	b=X53z46vO0L6GxnGjO4PvzsVKTD3FN5uW3BXGNlfrCazJhCeaJn5k8n0cdkTsqaf/L86N
	 ARW26zcTXL53QDXpq4XUv9X/y6hCq4SAEu7zdhJE19ylW/P4KcqcpV243K0Mk2eCR4GpI
	 86zuMoVpYxr7XNaIPPrCyWOnyUUiA1ijx6S2PHgK0a9g9lZ2EQwh83VvdlRZ24pTYmLFa
	 1y2mpseDbXDDt1qxwkJl4r8AlfL8DfT+MrBN6T+a1oTJzSfano3l43Kw0NEWDTG9/BX6b
	 rC9UHZtGRsw9wRgYS/ID1nfN4TX88Yt0gUFKtbPNfPyzMP1puZxksm3sK5pYXk2IzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587673;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=F7YR3gHa6HmUIK2gRdWdYMbgvYDxzNxD5zI3y/C8WME=;
	b=DvAmJnrhjssrU07JfwqbUNGNetKsvjPOzkmnQ3RKpu6MALxUDqZJCmFL88A8j6Q9t6/x
	 d9jgnKCkfsl6HJCc0oLD4mK2GY95hOAkWv5cnpToGnTZ7gDbOSOnB4c9b5X7vb3ROc64N
	 yO4A0xESkPCSL99O7kH2e7D7FFdb/oVra53j35FdGN+3TKYSC99MpASYMxGOCKulJOGqu
	 ZGfxVILvEAZOPHZHa/OvBIbxCgYY1Jj7bDGVIW3l7cCZ/vAwZNufZkIIcpeRqRFvrXwL1
	 aA83WesyqtQXC2+yiUXmQZpfkd13+9P/q8OQR9u3+WjwnAirsdFwXDbxLYeR80Kbzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15935606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 20:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15935606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7dad1e3e649so765418137.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:07:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587672; x=1797192472;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F7YR3gHa6HmUIK2gRdWdYMbgvYDxzNxD5zI3y/C8WME=;
        b=u8mhSolEtVNeS92Q5/g4sLprN4ZEfb1vh56D6CYbGvvptD5S3Ha5PPgloRuiUQpcM5
         RH/nw9jtSO38SMH4ENXEPMGAlDyfj6JK4zpuGhLD8k6v94ozFaCjRbxBgU8TLf7PX15p
         5UeQn/0cStWFbQ39VO5SKIiSfiHLmfzTPWRlJ2zbM46pBRcIyHyRVRgaUCigsL+/6Nl8
         JZboiFUScGAwlSnkrPfhUv5zHyfdULAsos5eqiojaqCIEveiPKcNmFwOE16vJnxNUfYM
         fCusGIXvil4EJfKOr5rphy+hIUcT0DCYAxEut/uFrFgFB7K5j4JagVql+3Dbm5YY1zc7
         TCMQ==
X-Forwarded-Encrypted: i=1; AL+hErHNgLUqOEQ0XjPXiu8U+r4cIYsD4weFCll7cmeCuh7AYAcTZuZOA46vJtX0sLdzhMjED17q/KdkP62b@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEL9Tir97jKNLDFT5PUwHG6SFXe+XGVvjgh2YWqGVYCQyZ4jD43
	Pbd1jv4SiquoSg4i9BGPy4XH+tiOn48qm1DujmjYOod8g252xNQBDq+cfvQXNrcQ
X-Gm-Gg: AZFdTZfzt6xWeA8Ii7+ghtjglsLbyXg9uXS2GS6jfJzmZc4Tty3RQ3yySHB5blyAJu7
	9r6Hljnaf+irf0EOMYNar+0LCSZc1Hxk84gK/PzBUZf/uuOy+wsxKv5m2wXwZiOFyXnR4BFyCwC
	oK/vXH5pCOdQO2nUlLzQn0zDb6/+i3+rd5IbnXyJGgFk/z3u9nDrkrLyy9lUUG/R3lvahoCz94b
	AJArlSUAG1KsWzbj9BuN9GEpSZQlER5zksn3kc+beZlVXWJaJa2IplsltfBmJEDjrI44uYuOrJu
	M/n7SqtqaRLdOBDcid+PMV9flBPWQT+jSIZbNgwR3nblf5Lf2TeMCKV6pV2zcpu3fjojkiFFXVW
	yXRV5TurOcIlkEyP2zETuXSEHF9/oXIaiQTc4MQFja8zuFHEmZsWkJSxGJLQVezXLcoYbW0aWT5
	6MItYre4bvdnGimTKDJ5+Nbu1ivvRGs9yxzSjFNSBXH+cVXyPdFvpNiKCQ0J8BVq1AJBOIvI3As
	qfYtWejbBULDBUXSH1wTLVToyH+Ngoq1PjKkMw3zxB5CUGVj7rwkSTRdQuTXMaQOTCDxg2pUyEB
	2h5OapUklKVdw+2TNm0hiK6QOKk7vetD7FgPQ1ItnAx5vmoFTTgRoCNp2HoX68LllQ==
X-Received: by 2002:a05:6102:3248:10b0:7db:451:6343 with SMTP id ada2fe7eead31-7db04516676mr2487866137.28.1796587672035;
        Sun, 06 Dec 2026 12:07:52 -0800 (PST)
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com. [209.85.222.46])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae98161a0sm4601360137.11.2026.12.06.12.07.51
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:07:51 -0800 (PST)
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so709579241.2
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:07:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEsZzguBS6+HmYU/LjuC9gWIeDcdDdLSg8TFY5wVfO44Ys+Gqn/OO8YIhzmlhnAUthIWER87p5+pHUD@lists.linux-m68k.org
X-Received: by 2002:a05:6102:a53:b0:7d9:9d68:1bdf with SMTP id
 ada2fe7eead31-7daec813eb3mr8005802137.31.1796587671619; Sun, 06 Dec 2026
 12:07:51 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-2-daniel@0x0f.com>
 <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
In-Reply-To: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:07:40 +0100
X-Gmail-Original-Message-ID: <CAMuHMdV26AY8O=0LafWJ9Jg=W6oABpOMi2vaKASxgBCv9K0+Ng@mail.gmail.com>
X-Gm-Features: Aa3M54p0TEAersGcvQKX8ysTNGB18d_27ivkqscd0zFUUuLUfnaqRtbQAOhvIko
Message-ID: <CAMuHMdV26AY8O=0LafWJ9Jg=W6oABpOMi2vaKASxgBCv9K0+Ng@mail.gmail.com>
Subject: Re: [PATCH 1/4] m68k: Add and use wrapper for FPU inline asm
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 20:57, Geert Uytterhoeven <geert@linux-m68k.org> wrote:
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Oops
Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
