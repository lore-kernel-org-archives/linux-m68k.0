Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583939;
	b=kbJdrERv+zFkmonDEsrS2kUym6iuz6cVbClEXzy1IoVLQarDzhDakVp0w98VeHJpdjK4
	 mlyH0RizR6e5Qe6IvgIzJRwCqF/9XNEfdS1yMq/WL+iE6lS6MccQJDv1ql5lldRzJSlrx
	 GRJMNoCfPnyR3o4/to9cLqyHsYZya+NeSo1RwW+OfOh+w77qoMMo///qUfnMInFLp3u4W
	 wShpv3XcMwfbSTCnf6OuefciR/rSXpBhSdD6ulJ1XWD2JJBQJtJlTGk5D+fvPCFbUUHhD
	 Ep6ONO0h4ovIIfiNx5d6V/vn2+Mqb8JYSAiT2A23pSc6yLdX9ezPvaoiltlPkdNFFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583939;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=CPOzWIciHQJzRdN8DiXONE7lwXMJKF4CdGfS6GzEnU8=;
	b=MYqXMhnqXA98YOq1Ifhg9mD4GARKGsZshvxRfMjMqywMWVRwOtJ0ivPuqh+c40yAtgNU
	 8jisqqpS8HNMExOaaf7qj/ZSNh5LsWi+KRbqv0mmGEz0JI+CdUQcK5tANlzP2tQfzZ3cT
	 5v8hVDz5ZPfJSaEG1eYDPiStHeECBPeY1VXT+2ABZ6vVqX111ItP1S8LhNFrdJ28N3U6D
	 UIbV6I4mn+2PF9mtal+2bNbiDsxOLDc+5S4OtbHb2BianceXXvHtFiUbH83NmTliEoj1a
	 7TA4wNDbrlZtHCslqujSN69kaiDsFb6FD/yHKKh9TrxHG8y9qLcrJYjvtqiVgvLskWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF8A606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF8A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so495512241.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:05:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583938; x=1797188738;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPOzWIciHQJzRdN8DiXONE7lwXMJKF4CdGfS6GzEnU8=;
        b=XbT+EJdj2aWoyUi+uBvy33Wzspmfd21Z3f4lsCq+5V3Zhvbiqii6cuubUwdBGrJT5E
         KFak1RWZrz7ekHSwknJefFPc7Ox7fSjCQzgXOAxW+0YOJVkJ/WOWCZNRhEX41kDIktgl
         8dglgliczO44RX8TuhjTHEp/EnpujtTWoBM9aVO7a82SPPzTGNVqe0/qRdllsUW5O2jz
         uMgwrcXvaVUBFi/sT2UHu7VeuGIQ8KHAzW6H6GK0oCO2U09ixQhI0uEE1ur+n23yGRfe
         1bxcLN5dZYddVBL569ighmqH1kueY9zeHOE4I6OHte4V5W7ddmXNRu8a9WuFCRB+/Akk
         6lMw==
X-Gm-Message-State: AB4q+uFxVca42GdbMvdd5Z5iudUK30c7j8bK3IE3RuXKFSmlCm06i4yx
	nD9IQyxeidAzu7WHJO3q+IDDO1p6JjgqnNjg4DnOj7ErEXSHNSecicOlYvz44joK
X-Gm-Gg: AZFdTZdavbi7YIASKKcYukxExm8knbgjKiUGQTMs6HoYtobmnA9fL4D8hfQS8+yPs+p
	NktNngcE0jKAQlkWAyz7ooHI+WUGAaeYgrpRjEWyvqkPrL0+obRB+BaVx7ia4WKh3Wl1/5bUpfw
	gYfG5vi7CcXtht/VCb7LnrKZhuiYpbdHZ5hswfLKeCfSa0cSD/SrOXWhIV0i5YoVo1FpmVrpzYk
	fQeU3mw3uoQZIfkP2FziXzTOglhoSsq6MQdtMo+jEMVc41MTrDVXB4qCSgJXRGb4DaOwfDtVqQQ
	Vwi+VhDAcPy9sqPLYSU3XMeCqcMw3+xe60gcQRvEr8D1HewtryhB00klu3+akXShC+dbegyKtiz
	SYwQK011xfZIW3hOV+1jyc2uZryZ9wB8T80ptPEaG90snPoV8X+wTTo7OdwTFpiRPrIKDREAnZR
	hvJannsL9k2Vt8fvvsETksM9J05FMnSJ3smBojfw1URt8BLHzYEml1ZGCgpqHW/lJPnGznXG/iO
	dKjzoPID7qWBgJ92Nlbp3/3f0Z1PJITH/ATbpoCdPCUWbG+ERih/WcJJnuoUFUR33QO+R7OU4Ad
	c7xMliai84AkxDpzTfFqP80aSYtbwgYqkxN+bmOE1HmCR0r0xeti+XDbd2E7kMxrBBNQLNBgB9T
	8/zvhTFKo++k=
X-Received: by 2002:a05:6102:148a:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7daec88c11amr7327994137.32.1796583938233;
        Sun, 06 Dec 2026 11:05:38 -0800 (PST)
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com. [209.85.222.46])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96e9d30sm4551193137.6.2026.12.06.11.05.38
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:05:38 -0800 (PST)
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so495509241.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:05:38 -0800 (PST)
X-Received: by 2002:a05:6123:12b:b0:5ea:de2e:545f with SMTP id
 71dfb90a1353d-5f01cf9249emr7157502e0c.8.1796583937954; Sun, 06 Dec 2026
 11:05:37 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261108134501.404852-3-blum@kernel.org> <20261108134501.404852-4-blum@kernel.org>
In-Reply-To: <20261108134501.404852-4-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:05:25 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX80EeSXW+SzYs=VcRK=Kk1+4UpLCC+j9Z53K_tKawnHw@mail.gmail.com>
X-Gm-Features: Aa3M54o01DPtmmYNLjdCbT4MJJ-a0e3oMy1NN89kT-T8flES76VXQuVrgFivM50
Message-ID: <CAMuHMdX80EeSXW+SzYs=VcRK=Kk1+4UpLCC+j9Z53K_tKawnHw@mail.gmail.com>
Subject: Re: [PATCH 2/2] m68k: amiga: Use clamp() in amiga_mksound()
To: Thorsten Blum <blum@kernel.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 8 Nov 2026 at 14:46, Thorsten Blum <blum@kernel.org> wrote:
> Replace the open-coded period bounds checks with clamp() and remove the
> redundant comment.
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
