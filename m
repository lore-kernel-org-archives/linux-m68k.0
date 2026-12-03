Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295034;
	b=n6q+pmb/deS4MABJJ8TXl+Zp/ArS8FUhVmR4l5Fe5QeMtEVi7GJVs7gn4sWAucTGkl3d
	 MshkzRruwuIXtLt/qnvIZdQp8vXXKNmcVOuTpKq3thGazqf0fGGaduRGTg4y43MQQfhj3
	 1SuvEXXfhFI91cWRVshdCIyYC6RJkH+iSgmpjTNsbn3RdfmzzpULXILlP4FHK9w3lMpY5
	 /q1Edsw7qgu47rMe0LlexjhAcOaLXJtyrzt7mJHQ3hk/lXZkI1ov0WJzXMsGsHPDRIMtA
	 eS9PqhZaFngrc/d83gANDBWtmPBbnRSQvqZYQtyzKTFJrxaP0gPxtnMqQEI8LH8FZXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YHcfTQP7e18F2BTYC8qlFL7KOx0vR22RNeEQn2Z31m4=;
	b=h63sDR1DcpLj0NvncISJeYHj9RJpEBo9Ww4GWhfVbMQUJM0KO2x40a+kluKGZGaoKLYG
	 oB/zchaVIS2PhJCzE9OvJvdyqJVhnpYwbIMMqGGGt9UCN9Wg1wMJuuNu8njL5vtgvlwIg
	 pwLlCmhBZ5/+BTeoMKZxSgk9sUuWH4AFrIFjWQAAra8anyxt2d5yfnDy/oaB2avX1wEnm
	 laWK77Rid8pMlcrgI7A45mWWOyJo84TEuY1fqyz75mwVqUSoxoQfpp6LLrLres0ra9kt3
	 FcefkF1sob4TfpjLkLrRNn8khJOrzvOqtgKrPhw3HH55MYtR8PbASEckGTAR7hRpWbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=MmTrX2PB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6227606A32C
	for <linux-m68k@vger.kernel.org>; Thu,  3 Dec 2026 10:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6227606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=MmTrX2PB
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b59dfe466bso7861566c88.1
        for <linux-m68k@vger.kernel.org>; Thu, 03 Dec 2026 02:50:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796295033; cv=none;
        d=google.com; s=arc-20260327;
        b=EtbJQoj9XQ/kv6YSMNMOoCot2SSLLdprI68DTZnS7wqVkaODOZpQV4W02SZUtV3TXZ
         RDroTSbo0aHzTcJ3Mirkfmk1Mxo9atO0JWHvUAyFWxA3fi0SsL8yBxXgUwnbpvUqvuzO
         EHKDCOVapCw+2JM1ugfAunfrkH33+zuh6Z/BY8M1QYjzwBkH/3y3rFXbF08q2mUsNmaE
         RYwUpEF4MNM1GcBgisycRaFKg5OoiOKOvDZtH9hnK+HImRfCTK3jI9m0WSrqLx4nexdM
         /KVFoy4xvrwSw615vF4B4fv9M9X9opqjyGW+JUwRGIuX/3dnap2T5LgxFQ8yfSC2tuxi
         DMig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YHcfTQP7e18F2BTYC8qlFL7KOx0vR22RNeEQn2Z31m4=;
        fh=ltD0P1BywhsSunKzefkapsL4cYdp/9kikY6E5f7bfBU=;
        b=jp0LWg+9Qc2G325X16vpqQ2+uxoHX1cTQuG5pC1K0rP1fq3zYjWBnJ3Ef5qjYeBdph
         eJur+TIW0/XT3gEM/3gP9+cBGYGFqxLOA/6JAYUvWDGT3AoO2E9BRrCKPRe18+aNyglJ
         v5yjPC+/+2nRhswVgnXDYDVdbGpL/Q26rFiKTpZt1p1KBqhL1zEpQWT3I+L/k1IFBqAS
         NGTymd6tgHnlFHQN9bFmtkR9hBpiYpfeXIzzRKTimlULdU+RpiC9AIu95aH8narQy2Bl
         t/MTZ0FKM+YR9XTL2DmpcoMGGdM0v+CRl16k6vL1EHshfA1BDtBQZj4XSwvvcQZu8//Y
         2ugA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796295033; x=1796899833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YHcfTQP7e18F2BTYC8qlFL7KOx0vR22RNeEQn2Z31m4=;
        b=MmTrX2PBnKJOsMXcfUyNilKSnR3VAfkPUYs3S0x3FUcre6Pox+rPXtvH2PQef7cr3T
         D/w3Tm+FlxuIcUkHQCJDdazzKC0VoAW/GiMZfwPtwWEbABQFFfYwudRrF5S1FXgag+Z+
         bIfwv2J7q4XKYWc5Gayww15VeuLSKxDOURN4I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295033; x=1796899833;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YHcfTQP7e18F2BTYC8qlFL7KOx0vR22RNeEQn2Z31m4=;
        b=aePniZP/drSa4O7ubxFmpnATQS2W19M3ho8NaiPf6aR/bLDpswGikHEuJqa0kyL/WU
         csKnkJD8lZ2ReJmQkcI8HGLfQGmj1Q94B+sjOEL4zpf3ZEFSIE1tKMFOGM9ZEGdBX72Q
         w52cPBLGZeGDh7R6Q7UTlmQNLxwrIS6Fe9mU6bd44N6LB6VonA78K404+CfIbRXu2/Qh
         d8QHAdPNjDaM9aDqBG/r9yKRCgW6XQmX/zBsQCW6Liw0dBIYaauSCAsCbD6Ebb0amCQs
         7d43LNYtp628x5bb9vK2U6BPFVyf8W88lkEJQ+0tWdzIrSoaiKT2ZiaPZ5qSoLQS6Dpg
         q2dg==
X-Forwarded-Encrypted: i=1; AL+hErEnwG+HXsGPa/rDFUUS1YaBoIkiFEnele/na3Wyr/N5Iy4y9H80Q+jqBuRJXc1BN1GwHDNYjF5eg69N@vger.kernel.org
X-Gm-Message-State: APuU4Z9PoyhZi8Q8VErNejMKhZa3H+Kydrum9JU6aD9wq1v3NIC2cN1S
	+IO6sUPyzk+BM8XjADfHhb+v4DPM7lD+KlLcImMO+6VHtlkRG+kzfUHvL34T1LYlUqayGq2th4t
	OtkgVq9qVQM/gqO+5AonpxNjO5hED+ryGPP7YDf2CaQ==
X-Gm-Gg: AZFdTZegFJrDifcsgLM5F7G3dwRNXyKmffZbmpjteeFRfw4FKYzoGlXX0U2B8fzol/d
	uSqUMIeNkgOa1cvHM/x7JRQDr2OpzrvkDP7Y2K4k0ovXD0xHoFrHznPCgNFRLCbgNstq+0wyt23
	ry+Zh1UmKjbZp95Wi3au5se8lNLRUz34TD5advU60eFnj4lyDNjzIHXE5vM7w3Zn3FNx9gU2CzZ
	UhUY6LVU540KVrR1xVTk9NtZHL13FDA7PSeZ9LNK6XLx345Q6O3ip3Zu9clAI1NHOQBkCYT/7F4
	d/T1jXG8qEqyJSkTNODWbX6mnh7lBzwpZ3INl421jCDzBA+zuH/G9jMnazLvXwKhtA9A3YrDVqB
	YFPyIXeK2Jlk4LzgL3jZGIVjquIWG1TQn0XRB6is=
X-Received: by 2002:a05:701a:cc83:10b0:1b5:94b9:2c90 with SMTP id
 a92af1059eb24-1b594b92dffmr19681746c88.27.1796295032824; Thu, 03 Dec 2026
 02:50:32 -0800 (PST)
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
In-Reply-To: <20261105132752.1226267-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 3 Dec 2026 19:50:21 +0900
X-Gm-Features: Aa3M54qc2WgV1pkcoEy8KPdN26b01dxWCbrz0dMr6qAIxqZFO_rTHpTPaWkaG6Y
Message-ID: <CAFr9PXnkjAYc7OWc4TVcKZeJA93Jj+pPAz=5u8rVRLTqCq8vvg@mail.gmail.com>
Subject: Re: [PATCH] m68k: amiga: lower min_low_pfn to make RAM DMA-able
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thorsten Blum <blum@kernel.org>, 
	Denis Ahrens <denis@h3q.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steffen,

On Thu, 5 Nov 2026 at 22:30, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> With reference to the patch by Denis Ahrens for the MVME16x platform, thi=
s
> patch works in the same way for the Amiga. Currently, all DMA-capable SCS=
I
> controllers have ceased to function due to the same underlying issue. Whi=
le
> the wd33c93=3Dnodma parameter can be used as a workaround for the wd33c93
> driver on the Amiga 3000, other drivers =E2=80=94- such as the zorro_esp =
driver
> (tested on a Blizzard 2060) -=E2=80=94 fail completely once memory has be=
en
> released by free_initmem().

Can you check if the following works for you?:

  --- a/arch/m68k/mm/motorola.c
  +++ b/arch/m68k/mm/motorola.c
  @@ void __init paging_init(void)
          unsigned long max_zone_pfn[MAX_NR_ZONES] =3D { 0, };
          unsigned long min_addr, max_addr;
          unsigned long addr;
          int i;
  @@
          high_memory =3D phys_to_virt(max_addr) + 1;

  -       min_low_pfn =3D availmem >> PAGE_SHIFT;
  +       min_low_pfn =3D min_addr >> PAGE_SHIFT;
          max_pfn =3D max_low_pfn =3D (max_addr >> PAGE_SHIFT) + 1;

Cheers,

Daniel
