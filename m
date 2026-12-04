Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400270;
	b=5tHB2NIQ4IOqOabHaCOHZRIpOkn4xUlAtikwjsJCi6m7as6zgRAttaNR7CvQaRrT5S5E
	 QlFghQqCzQvBfH8a2rHmRwTOYjdSZyH3d+5U4EzhSk22CdQXAYOrNwYtrYewwiuxUoVsq
	 FGPdnAdrWLf35TZ3Ht/fJc5hKq9+JYDfK+wS4Fp9op8gx36kD4WkSLQyaOM6fJNPN/qRl
	 pIgGQsHv3wilb9+TLjyBnMtRCwVxULY0oVuQrx90s68AOP6cW2JLHZh5TqbyuE00OQoph
	 QCveOqkpnsrwWSNqgGt1SqYCCz2+yez3ONFCG5BNy2JWHo+ZW6thkJLHJ1uw+7beIlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hltK00UY+7V3Pl8J6I2zjb9JyqBT0J6qU7+VMuTFDvY=;
	b=zT2Us4oOmkFUhMZ0s6F3cH7YAXohchU2IfAYuUBaYWjmVrI75s5vlcEr2eZhooa9VgMY
	 +UpfxIQ7H7UEfPF4z0EsjSvpn0l9UjNEFJnL9xaDMG84a1RJ0g3Vbw3NQLoxixseprhZV
	 YRanFXpUqCf9DKKbapO8iTVcpPrFFE/p4uzwZqKb4mtgX1Ng5JwZnt3B9UwqxdybZeqO4
	 IcIfzcmnyFbV14CIGtwvBj3aSVO5HQOXCnk41DYmTgnJCodYlgYcpVcAn62IrPY+HYMd2
	 KIYFWQ/mJbjpOQvfqpB6vFk9WYHurBBKRpvvAyFBO1Rundz8dG7IAMYmMUjawy7HBqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aoI+5/G5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D448606A322
	for <linux-m68k@lists.linux-m68k.org>; Fri,  4 Dec 2026 16:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D448606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoI+5/G5
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91c1f548f87so13716206d6.2
        for <linux-m68k@lists.linux-m68k.org>; Fri, 04 Dec 2026 08:04:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400269; cv=none;
        d=google.com; s=arc-20260327;
        b=SYssOnVmST/xz+mOGcrtWV7fpNXBTMk9BUCI96ccFzXSREhC3CTOUbCzzOvD1Ystgn
         Kaz71YeaHAGamdoRZ0ENEYeIVdNERvg24loomAydeiVTKahPWQNxQvl96RV+ifdqA/ws
         PrGoM0v2wzRJiniu4bWZQ1c3bWXQI9hXi8LYnHxtUxAtMxPyoi+X6EKkopemMCzerfMV
         RUXmh8235rCa0NtZlGNVFXFKsoWg6eXHkd55zNRizrnB1zJQMJmyYGY1eJ7nHmXXtsqi
         YOsDPHwo2CEjflB165foEelXyZlFfK/eMS0lPgIywUEvSX+BM294dZvkzWqF29zDAw3+
         f5Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hltK00UY+7V3Pl8J6I2zjb9JyqBT0J6qU7+VMuTFDvY=;
        fh=UjTMWzAbpRlP9akMi8DSQgqclZpFLZPUA5JkO43CfN4=;
        b=R2EnuiZvp19R/u1mmsYkBTyU7t5S8YmROCekSXXQCcHif6BNUtHw21JZ8KUyKG1khT
         nTSMIr10oz+pWpf+piTED8TkBrNz9xrPvj2K2xSGogJgqFcxcLMrJ/y0XrcEhE9/0oYF
         kuwVFgG+PivKGvhdQKbs0JBECvSXLFKQOjmLL3hnkq+qZJ0aimJKqD7SC3Pue7vjuFGk
         Akcrde+5fKrgmLAAe3+jO51jaQMLWgKkNyZejdwXKtz6vzXUXWPN1hrqDdGqSqp8z1MY
         H5JomQJFioYh3rJ9VyHH0CSUueStZNhBuEOCCLwBV2Va/fQmxfvBqajl2eSrDMCnDl5g
         wBuA==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400269; x=1797005069; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hltK00UY+7V3Pl8J6I2zjb9JyqBT0J6qU7+VMuTFDvY=;
        b=aoI+5/G52fzJu8dAFHlTUdtrW9lqQjJ0dWfZNzZdFiqxlYgEZcgvr8FJCx9ucabm0W
         jJGbA7jDPA0/d4Y4ddCkqPBA7qGxY9CnxLEifr5HkZU+W4EIKDXOKZD71WD1zGhHtVgO
         L/Emr/shzi5ja5faQU5doJwBdc+b8C0IWeejBiTsd+XqjH32FMxJlb2NFRWg7XIvoKdI
         cCCkNDfoIf7zQdkBGe4RIpideQ4TBsLO5+CR6PWMICvWu8Zhw2YhB2rvorKUx/YFgORe
         1YDTzky/E6YS6HlUcvGBXVVmisKH0mGpF3fyjhVZWiPoMxwi/fYIBrrfHx7lKYqB1hIE
         T5Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400269; x=1797005069;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hltK00UY+7V3Pl8J6I2zjb9JyqBT0J6qU7+VMuTFDvY=;
        b=iV2Bz0a8THRrC+XIv8dU8t1QBop3pRca5DA8PungV4C9r34TIG/ZJq07dZAiKUD7Qy
         L7lG2mbFeVGkPeLDBe1GIu0B2J2xxGBfhd64WSDYoKO6fXe79Ds+/1KPwdcxWOYs/M0G
         BUgSAZP9eIN3UBAl+dtWNUYx/+/+BXiH4r+NAikDSSrqnTrOnkyIULz0sCSdovcEkvL4
         ZJEHvrrWbRjkVGmVyctefkPglXzqCMa13ihZ/jMWxl7r/d36U1CwbFV289DmxvoqBkVM
         mab3WdA4M0ocH6SOidMPOQb/xFVnHVqDA+ZbQZZ+3cPsP9AvelEcLECil6kQ5eC+87qM
         KDsQ==
X-Gm-Message-State: AB4q+uFQ9SkaURB/qZ6FGbLw5hyvvryG+ztLGGVeLo3+b4DwLMNlHn3b
	bzZLK9CxO/iM1wEXhVYhG9e5H2M8z0gFbustrq02OfBoCv+vwUCt4jvvktPe4YMFdfIVc3zgnZ/
	u+/ZK2AwtLH8XFsC9qj0vzqF2VDug/0E=
X-Gm-Gg: AZFdTZeDpZu/XGemb/YER9WjbA+Em0eW61xhQekRglNAPIHlxQR1hP1rzyWvkjewf47
	Vbs2ZaGC8+K1Xn3cbMemwdyMkybLDa0wARDH0SOVLTmWzW046OMRybEceX2IE3C8LCdZnEhzee4
	E22Q2CVFWMc8KkBSBs+rMSb/IKeAUfFdc6GxOl7yv+erD23QIMBuyeLve0kFWaencI1oppmOKTt
	TwqjQhfn27Z/n7X+61EEZcOV6m5iLrM/JPfyT+t7bMLYfXItIDvObBgiLuxXb1q0FsBCzhB1u1G
	MI+XvysT+njPhc3e8Lx3j3VCXYvURStGeyaCWr7TOeyo3/asAk5Gk4utaYZoWCziupH87QqJ99N
	YThMediWY94dLiWyuG37zcgjsO/DhTc6PtG4K
X-Received: by 2002:a05:6214:3014:b0:921:167f:b6d with SMTP id
 6a1803df08f44-921e269d133mr38528486d6.26.1796400269024; Fri, 04 Dec 2026
 08:04:29 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com>
 <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org> <CAPufuhZVOArUJUe_PQ_4a2jZ_ju1hfARdw6SVudoS_RRn2j0dg@mail.gmail.com>
 <d04dc637-544c-38b4-f4ce-ab63cdd5c972@linux-m68k.org> <CAPufuhYvGhg1J5pu9E0S5g9Cx6Vwn8m1mpPsAFzbUP-L0aytEw@mail.gmail.com>
 <d2b7ab99-26a4-4239-aef5-da64d84a4843@app.fastmail.com>
In-Reply-To: <d2b7ab99-26a4-4239-aef5-da64d84a4843@app.fastmail.com>
From: Artem Novak <artem122novak@gmail.com>
Date: Fri, 4 Dec 2026 10:04:17 -0600
X-Gm-Features: Aa3M54qqSLQ-IWDjuffGZ9JBo3J-KYam7gikOEmlwaqciV2m_lYt6HgjtywVsys
Message-ID: <CAPufuhZFPh3=Kwb8sxo=csbEYHjRR-gOnDg8SrHz1rvR1eJn7g@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
	Finn Thain <fthain@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Fri, Dec 4, 2026 at 2:02=E2=80=AFAM Geert Uytterhoeven <geert@linux-m68k=
.org> wrote:
> While Coldfire systems using U-Boot might support loading
> zstd-compressed kernel images, most other boot loaders don't support
> it yet.

Looks pretty obvious for projects like U-Boot.

Best regards,
Artem




>
> Hi Artem
>
> On Fri, Dec 4, 2026, at 02:16, Artem Novak wrote:
> > On Thu, Dec 3, 2026 at 7:00=E2=80=AFPM Finn Thain <fthain@linux-m68k.or=
g> wrote:
> >> If this is intended for CONFIG_VIRT then it's hard to see much benefit=
.
> >
> > FYI, this isn't intended for CONFIG_VIRT just for clarification;
> > I was considering it as an additional compression option for m68k
> > kernel images in general.
>

> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
