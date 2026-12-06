Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583740;
	b=rn453tX706rdAZngU1kZ5wrBCMEPehOBwrn6UARVmkNoGDB9LyiKwmLtKN5hGUHDRv0V
	 /ZVusbuNEqPtJH15ReqMGG8uuB6U4+0UprA/rQFwCBblpHT578vsLu+N7I/BfplKT3MMk
	 sVgzb3wH9Hi+fEoOnpuhf5vZKSRVz20rsaYWXY8wGIRf0NLx0EVKlKGjsJDDLe21qg6Oe
	 WsBEScs7v/+lKRzEyqh6GH03d7hGJEn8eqOR9tRQ02h0o2QMwA2ViNmzWaadbcFzTIISv
	 RIZpSTM1tjdMSts/ABXGmufc9dQGADiEDwSLAZ7FMBAFcDjsKFAo7rMBWvz59JxngtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583740;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=GnGaVyaJ0kAc51tgqkB+unSRlsyhLOZgrRkuAp8DKH4=;
	b=u3N0aSVFQrI39t8IuJRng/NCoC04fyybR4aSmyG4LftkFSztwxQoVxVG9L8fg6LTrebW
	 fUy/dgcjojjT+n2g5Vpd8naJm87aYMqXUw1WwTvvEm5KRWGSSoapBfptEU/pjsFj6twsI
	 HWll2cH/A0BiR9f7C8fjop4j8IKVP8O0FhaRT0TcvxUyu70kDlF8xXCwnePl8hc+eY2Ab
	 4x90CBiTMCVjI7gj8O7yFJiNdRsOg+aHJRR1KIvjZ5QXzFh2blObyvWM2X8txsvJjd2fC
	 fSGL9SRKFCrwKPXln/12Z+JMfVaw7fRDNh0pxSOfceUjR81DyL4JHBXi3M9/KWoQZ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB84606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB84606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e0d9b3438so641987241.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:02:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583739; x=1797188539;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GnGaVyaJ0kAc51tgqkB+unSRlsyhLOZgrRkuAp8DKH4=;
        b=T1zD69VV72sqLS6LBKPOPTU8Lx4yvlVG+b7JDF4HI+NKD29KgYMuvlSDfP8JI3bSm2
         w8D1V201tnEyG0AsK56swMTZkGlU+KsNAyTPKssbi3rHZXFftRuRU+1+Thy8mXtXQaDI
         zV9EUgRsKfmkeYJ6kkZ2ZhpYfDNRMEaTuJiiI2/W1S09o3g7jMBa0ewWB+R8t2iEQ0MA
         4UG750J2J2vI2+aJtnbLi9XyBUHxQcB6clLznJ36pEybmo+n41nf+73NQzva/JtZPG9y
         Ua+UkKcXqXO9apJjTGKDr6yOlum+GoGoW6ewBSp4vZl246MRbJwMKf2A0r+02B1J8113
         YZNA==
X-Gm-Message-State: AB4q+uHZUEnWPHNMVZUSoKBF/nmX5eHfLx9wJkSimbnzHPlCAHTTXOYq
	33TLEInKQj2l1fn5ANJYSF/uwipRzjgLW6uCHOJZtDcmyM+zWqEH1jSvtcaml7C6
X-Gm-Gg: AZFdTZeU5lxkypHcBRYT8eSxnhV+snV/XwHDhjlgFf82G487S+1pT3Yv2OhAb1FtnQX
	m9PQN2MjuWr96mj96yc6874zI1FoNP6b8qbjeaf7GmODGtm2iVWZhJaLck/M1i3mv/qoXTi20/d
	6lGVSMfBqOsf6rFWhPXY2tCooYpCxyVJtRcOeWtAMsAqdkxPRWX0qJQbi6/E3vFe8sQqmGVsXwy
	+XxYVMhtsGV76qN+k8rDl79YtjHsK1+DYogPGvKaX5zcD4SAF17RL5jQzSgWZj/+8QYll6CAWGX
	HY3BtUCUxERu75IkYiTcJ+O3BMhPpb5kZES444p1axBvLHvRNF4GWCKvyYjMbDGL8PgkzX+ow11
	UB8jODOrDRk6+QK+5Rl7wrZqvAR2Mk/ociV4MOqFWhUM2tX0PkAG8EgfOOcLBaDU0tlI8E77Rv9
	2btesVx7DVS9nkigYtu/efjuuAV4XohZ5yMLsG+yxtTgcDWy3A5z6A1w3ZBzMqsj5yNCIFFn2ET
	j/tjr0yJVPBPQBukdTiijV8ULJhPDagG8LD7KubvGOgWVlAcPbp2UDrxI2TmgFxuYSAad4+8MB9
	HqbVQIB26BBJM8qZ4FCx7dQPra6me3cqs4YUejO+igDukUcB/k+I9Mv1EWTJYuVmmKHgfQ==
X-Received: by 2002:a05:6102:d91:b0:7cb:bc5e:7dad with SMTP id ada2fe7eead31-7daec766b1fmr6168603137.10.1796583738640;
        Sun, 06 Dec 2026 11:02:18 -0800 (PST)
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com. [209.85.221.174])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae975e7d8sm4508210137.8.2026.12.06.11.02.18
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:02:18 -0800 (PST)
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f01d17b312so623494e0c.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:02:18 -0800 (PST)
X-Received: by 2002:a05:6122:6b17:b0:5f0:3ce7:832d with SMTP id
 71dfb90a1353d-5f03ce786d1mr172912e0c.22.1796583738072; Sun, 06 Dec 2026
 11:02:18 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261108134501.404852-3-blum@kernel.org>
In-Reply-To: <20261108134501.404852-3-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:02:07 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWpyaOxdqSQuRUb64uKCdMLUyzaY2q02r7Vupic7zOi7A@mail.gmail.com>
X-Gm-Features: Aa3M54prFA0rRAaJvrMU45NBWSl05pNdZO84v_Eet8fHGI7ZabHkhJ2bzj0UDcc
Message-ID: <CAMuHMdWpyaOxdqSQuRUb64uKCdMLUyzaY2q02r7Vupic7zOi7A@mail.gmail.com>
Subject: Re: [PATCH 1/2] m68k: amiga: Mark sine_data as __initconst
To: Thorsten Blum <blum@kernel.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 8 Nov 2026 at 14:46, Thorsten Blum <blum@kernel.org> wrote:
> sine_data is only read by the __init function amiga_init_sound().
>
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
