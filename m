Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584102;
	b=oDSXRBshb6UWOlI6WUyvYSpfpnL0rH0URPFQwCVKI4zhIT3I9Fpamk6r/l8n4xa19EAA
	 98D3ismi1IeyGkMCJhNGwiUj1CRn3TAHzmtQ6WPPEMQv8wL8ZUvKCJEme0W8fV/bFOCq1
	 OcfDP1QKEI/06HDALx3XaVcQ5W0TZcmgjk0IopWdZfksVKvTXjcaPZCsN2kjyaNCDEqer
	 04A2TXUcgOPqfXbdfu+eeT4G63hSYWPBcyxTI4/OYLmPT6fjyfWqujQXYPGXSqojksRcw
	 2SK2Oy6GhswoO+thJIK38TQzBquir6mXGDMCLqcPnzrrW8jsl7e3Ur0wfReGGH/aVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584102;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=m7UGxQ3i2yrSW3q5233es6GHVDKJudpLJamlUbYJPAA=;
	b=tXi2EjLfSNsl9efxYFN6oEVe7UQ1MSiHt6PjKjh83tiKC2qUA9kW/JnRYusYuuJ13PrW
	 /mgGtHec+BEa9EYAOm+wcYC3QSM4XF5pE9MTr0BDhoXivKSfvsI120DO6NDaolGziPoyB
	 HJvs2JpvIcn9ugeGty1GsD6nGYDq5UADWBx/u7ROjOT/Lz48W0j/DpQe1UcEHODhSTHf1
	 IeLsaojbg8N6I3Jj121l3us/zzdTcl135qBbRwO80tWX9UXRfIFa0iIgo/9WGb50caqLx
	 luJDtwZoL3wAWBQQdWnfi+xdOkyNTvWnNzndU7F2mBMvq1VPMOblWK+ceYmFqLegoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBAD606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9905d61449cso569168241.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:08:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584101; x=1797188901;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m7UGxQ3i2yrSW3q5233es6GHVDKJudpLJamlUbYJPAA=;
        b=rc9Cc6lFpAfRxb0R0ckd50uHGXu8DU0uUsej2ehyMnXm5EaCDjIuNUDRHEw1qtUzGt
         1AuKpg/VShFS9/umoxaXoIvsHdvDlYSd5Qh+MEKYVlPGWQzAz8qpTwX80B33cucOVb9P
         iQmT2jdM/U3/W1PD7wxh0LlElR3N/2OT8XgUsAVRq1vGrWwX9bpafB20i089W6doR8G/
         1/DuXDe6TO4G9B50yhL3ZMpy38uywlJ32XWjDxIYVR+OHxUAhojmwy2Fi8Wx2Thva3gd
         zjhgzlJdWhPnTC3W+9OqRHAaXJg9KXkAbAinraJeUlsCUFhSX56fkGk24pS3vkvsbOxY
         Kf3g==
X-Gm-Message-State: AB4q+uEcEcU8VyYrJGYAaXd4Jp8826nc0/HW1KooAf1FiFh2L0NSws7L
	nVHyHCtPXd7WYGsL9OE8c6FZp74GhomROp14Aandijl7Brh5hHtjQ901Qw+lkMQH
X-Gm-Gg: AZFdTZdfWL//jLfUwug45fuoOb35+gd8t44tninw26YOfpKwFkIoaKyS/jc24pcnMgY
	NlqxAucIrJWZjUkYxq5c0lfRZ1SjMc0g8M1WsPy0ddmPTQi9tNlgDjNfDORsmZoMK5RFhZrUWcV
	/AMIrWoYOpKvxoh2gTAKYpLj69FzLNIPbyxioB/C2XT5qGsj8GgsXKbY4Xv1zAzty4ga/Au8pFT
	VWMdiqXWiqkC/MiernHPicr+SbUuUWReGialPJt1GILZG44xje/dQ2vzScXlryty50Sqb0T/ENE
	0D+AbrRODBlEzX9d8lWPbdmMQIbjCy8nOpZCbSshnEt9nWi/jfuIzcMWhmbCBjboGirGy4ooWZ2
	1HRANa4K2LJhNYl1xkvgs5ZMnD3sHV/tEN6Rq++cN+2KAHgtkh3T+7bYt1QWFtdW9zcZkOv3lTD
	+CNpeqWKxK6eyitAdPm1d0z4pnhaHhBoTbfkPsxVIUV6li5yQYfEnuSjjC+x4XOdg/Tj7ZQgxNT
	vlHJJ9un6K6ycjw2BIxmXo0Pr3hOciUoCDgApzMch53A4xu5jzxObkb2sQNfHHp3FCBzO+QhE/t
	YU3g3+fTyMN582vArBwx1lBb6E/oEkuR0mwW6PSAdINT70Hh5fqzzlU82CJmOSgTxA==
X-Received: by 2002:a05:6102:6c7:b0:7d0:5688:f511 with SMTP id ada2fe7eead31-7daec78fee2mr8416781137.16.1796584100838;
        Sun, 06 Dec 2026 11:08:20 -0800 (PST)
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com. [209.85.222.47])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae98161a0sm4547680137.11.2026.12.06.11.08.20
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:08:20 -0800 (PST)
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso633155241.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 11:08:20 -0800 (PST)
X-Received: by 2002:a05:6102:26c2:b0:7db:c46:20e2 with SMTP id
 ada2fe7eead31-7db0c4623b0mr3407239137.21.1796584100452; Sun, 06 Dec 2026
 11:08:20 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107132407.340796-2-blum@kernel.org>
In-Reply-To: <20261107132407.340796-2-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:08:07 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX7v_wLVZmynpeF4+TwLw9y6o74vDu1eq+P_nqXw+2Xjw@mail.gmail.com>
X-Gm-Features: Aa3M54otZ9nCSzlSdIV3ZJcKv6Owved-tIyMcPknJMC3ftDV91syGP25ahdjyWA
Message-ID: <CAMuHMdX7v_wLVZmynpeF4+TwLw9y6o74vDu1eq+P_nqXw+2Xjw@mail.gmail.com>
Subject: Re: [PATCH] m68k: amiga: Mark amiga_model as __initdata
To: Thorsten Blum <blum@kernel.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 7 Nov 2026 at 14:24, Thorsten Blum <blum@kernel.org> wrote:
> amiga_model is only accessed by amiga_parse_bootinfo() and
> amiga_identify(), both of which are __init functions.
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
