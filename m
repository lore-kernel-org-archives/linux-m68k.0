Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796521607;
	b=eMC8Mtr15GPTVaGcO9GciwM4Dqu3NTU5fY6+TZllg9KZSBGqzhjwUvqXlU1JBOLsL12e
	 UL/rGfonq8koZU7iJ4mK0edVj5PpeyrYSMfvqUdrm6LgEwG+U4G8Js4byWXiGNHelu701
	 FahLJo/Rw83no40Z5Kb6JWHwvgalGVmDIgFy3Qmap82TvKepWszOYKufBzkDHP+uiTrZa
	 S+t5YbP+U0Y50aYkr7W2Z3FOOo+ScA+QovU2lNzDIs5durHkaIntRw7bv2W3IYwyEkCvw
	 PEqsez+s4sggBGjX0C+hPB2zec87ueK9CzvsIiP9i8QzKKgNUc53XsQ4D3TEz7QHwHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HRaxYD9kmqTYLKNY099HYDgnGFOcMYL6/cCK6sx7tgo=;
	b=B/b8tcZNp3evjPmguZ5mNCXQWddJVTHlmDMGaQwEdjaRbKawI4EXShOK5JuXgWOAntdj
	 TJJjvGH36l6OpbnllZC9MmiHpCAnf4pX+ES91yiI5HbHxpA325u0QM7dDPwJYuT2zLrFo
	 dZcBBdnuIMUVOBKtnIWe0ofST8tYvg6OhefpJy8fH+fByXkCPd7mZDkc5veZTcHSZkKdA
	 3KpJpotDIBD3uWrFCtU5E+QcrfL/tDk87TfgXoVeLy3SW6GaMKqOogeAaSapvWgtxElip
	 R1NQwxn9+4UrTmpX/QRZYLhq7cxq2n3tWD93lPEeBeg2Fw55210MMzQqura6abGv/Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=EfxRyXQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412B5606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 01:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=EfxRyXQK
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3726722c88.1
        for <linux-m68k@lists.linux-m68k.org>; Sat, 05 Dec 2026 17:46:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796521605; cv=none;
        d=google.com; s=arc-20260327;
        b=mNOxt1bF82yuKkGjaG3KRHQarEBKV4dnUZ8tClrjoi7N5rE7mZU0+4iQE1CoDNhiFN
         sgTV1/6ptC5v+2zXZHD2V60uK/K5eThwW+fATh9eWueUUijqE3bHInj4lWRa+x/HoB9J
         SGFy7G0Z0St0y84n4qV+MfA5MQxz1f7obSOqkaZD4g8p5MJ4O6bZ3yKfIEnvRsyDESdG
         iHB4FFYzwHyRIj1+I1VZu2pb4xyjd1JwGQP4Eo/kaQ3ygafmjcFiQlsWIgQgjcXUhZj5
         iNtw0YFP4/ryMR/HK5fXJbGNMEuBuewA5M1ozfWeDZkm/KAW7Oh7MBfyu7CIcaKxtxWi
         aYpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HRaxYD9kmqTYLKNY099HYDgnGFOcMYL6/cCK6sx7tgo=;
        fh=k6wzAqFZ1aFgB7KIKHjSIz3kHW6kSa2nOFuYhH6fufg=;
        b=rGp7uHz3rZfW3sJUCIPFM3sTQEEfXu9shKJbcAyiXTbHt/lG6iw7owd+NXtUxGW8sL
         Kb49UGwEHlw8t9M2NHb4jSLzBEmHB9eD3mDd2L7fiEz2A52bB3m4mVveoECdpJNAf57G
         EQeiun1TrE1roSByPPSmYgZy0U0+ioYBwECi4/eRUJZddAiMHGuhliIMjMas2VAYr8sO
         FNj/awY0EDpj7i52gAkZZ0WxZA/LtAT8NLmJfQ5BfBXn6c9FUcmeItuotm7VT2zGYlSY
         jqIvEn02Q/JjDBsJ9x2NiOtgPvVdAV12pB3L2XjkfPXC/ZO6V4MCZmWqAxwNT4PW1EH9
         BVsw==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796521605; x=1797126405; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HRaxYD9kmqTYLKNY099HYDgnGFOcMYL6/cCK6sx7tgo=;
        b=EfxRyXQK6lR+bSWKTaVAQ9e2COOAfguQtjo1TqjqijaazOYW46xoKgdrbJXpiifSMI
         I0bVKApbO/CTPnOaIEp14IoaZO4x//NtO7lbyy4OK4WsLXNqdU8PYrV3ZeSs4Zi81GDy
         hdQ7DAJdEeoZTGaO/rnzti2n0y6/sTXX4jc5o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796521605; x=1797126405;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HRaxYD9kmqTYLKNY099HYDgnGFOcMYL6/cCK6sx7tgo=;
        b=CNrij2yItoIqSd6frWJTZCNGyWdVz2qMSdeT3n5t6R8zHMZWsrqh9+6N18lXyAXQ3+
         9ZmLcK/cBO/v1Gakj9OCxKtONsd8qhdFFw7DGWHZfh2qQf4psgvq4qNydUiJXgMikujg
         f/tfIDz/XIYyNLE0bQB1OJKrBQOoAT18odLhsywmcUZtBbbw/MrGp417IGtkvX+bGfM6
         JwlPPzF6hTSFEhtMDzvbRExY6/vEv/ax7Q5U16kUHbGEiJHLKQQMjfdLGNWutzTqkkY5
         7xADbAuKM3qrKZ9WQ125KPJYOE6yOFa8nMiX7XspFXJOYWS/Wqzade+9xH32M7uFOQ5E
         xDKw==
X-Forwarded-Encrypted: i=1; AL+hErEhrkoE+9JIausTi/b5+42tdrHUXUy5EG5NoWdfQKhEWX2raeF8rbnXS4ER/f9zjPq98H5Mp4pk+NeY@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z9v2QzcuwWlAt09TSACjD3a6LbRhXkkThq3xtQvCEGmVrji9FJN
	i6HLOVwF0XxZq5J5zoNdTHWayN2ekSvc4qJIDraNolL2ZUshkafbV/BZKXQbZCbmqKR/zgDnNyV
	CMWzxsT9aZjxdhAjIY2fZotTdNPGrWavZciHuie5RFw==
X-Gm-Gg: AZFdTZe3QeaJg45/jI51COBXy6Y/s5/OMwXDifFp/whXEjg5BfKcBLOclPkXZufMrmN
	FPpcAb/wSxPMJqMmwx+FhDTn9pCRpm8e4JRhR4MGJvhML2RtxQgL/ROOoP2s/zj9srDR8zrfPeK
	nZamp2uSYGx4i4JSs4XxG6+0FBAollfQ9a72ygyaWmmvuOZL1oWrfdlslKGFDjVayNEcRaOrCdR
	Nvet3MAMKak3ZNBgW2qeR7l4X8USdbyR49rSe/bPIADUOyXy4xbG/7JKm+YybthXjO4L53Mqpgq
	W69tB0pKtDhwRmwy2F8cztsjlG8GUF3Algf9eH7n13cA0tGlHz6rzabuRSwwTLSwQrUUumjuPos
	dIbSlwsXrAIVHVmV3iSl8gy3HzcttUHH3ddPL4SOPqJU14Sw03clvjevl2IM=
X-Received: by 2002:a05:7022:281:20b0:1a7:e1c6:6f33 with SMTP id
 a92af1059eb24-1b5e66455b0mr874779c88.30.1796521605237; Sat, 05 Dec 2026
 17:46:45 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <88e752e0bca92c7b65533cc1b334052dd272f8ef.1790842086.git.fthain@linux-m68k.org>
In-Reply-To: <88e752e0bca92c7b65533cc1b334052dd272f8ef.1790842086.git.fthain@linux-m68k.org>
From: Daniel Palmer <daniel@0x0f.com>
Date: Sun, 6 Dec 2026 10:46:34 +0900
X-Gm-Features: Aa3M54pl2Rqr7jybsV-8gYRcLL7650jm8kazr4scnO92pzzjZKljpt_EqkEyBkw
Message-ID: <CAFr9PXk=FT-=pReEe+xiY_hfYD9B9V4L12O99cJN1j8uSEgVsA@mail.gmail.com>
Subject: Re: [PATCH RESEND] m68k: Handle put_user faults more carefully
To: Finn Thain <fthain@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Finn,

On Thu, 1 Oct 2026 at 18:10, Finn Thain <fthain@linux-m68k.org> wrote:
>
> Running 'stress-ng --sysbadaddr -1' on my MC68040 system immediately
> produces an oops:
>

Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
(040), Eltec E17 (2 x 040), Amiga 4000 (060)
