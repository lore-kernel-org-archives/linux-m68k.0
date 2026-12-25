Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798160004;
	b=hUAhk0uwXnmyDiWSmyDAx92B+4w8SKoiRwv911cuUhGK9dOjKWkn7nUGRESDCa7nq5lR
	 ev2AJ2v1QUybCLtCsN2xbrRn+RlnA1bHFm2Q9/vJUfFQJvYlD1Lmw41g6wbZXaKmWJtP3
	 Iri7oI/+HdAl/+WJEHxBoi+GXY8SeGFpjoNeSajtbUSdx5Mo8Mna4svLA2DsfnwlvvGBL
	 3vth8Fw+N/JIRo1vKsafG9TKnPOSwsoJam57TpcnmHsztxkOeJFw2yCIhFDxf9nybLM0u
	 HNjDVwXPo7AShRvEa18kezOIwyNZkwtCRPJNP+3TReHhQKNLe5H8HtZs4ItEaR1HEpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6R+gBcMhatqozfWKPjgO6LvRmjxFOKacDFGXKRSL4m0=;
	b=HKXP/81b+xMYQxmQ7f2cbw1FFp6ZuhY67uiLlHHHy/bCKCcDw+SZLqQIGjkskpLTxUWO
	 XGTdFawIzkC83JcZ8Yfnx5MzuKDqqXXf3YS/wkrJkwZaDxYTGRTzYmYAEX2zSPqTT15CM
	 Ib32bzRoJ8ONkP4P7dLjmfT+Uw6dMHwsdecNT2QxQ5ODfjqjZyNJvkG8YjStm/S6pJMn2
	 14OaODk4/GJ03c67NMi7PCyX5dQWwhmhLxgOxSH11Jy6Ydh7f9p7SJm3iGHgd2WZKfhv1
	 sLj0+wstTrN6KF5DgPIBDfT/aqMyD+nll14/mQrLEtIm4fq7HcM+OzsnQDGPSp4VX/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=owiUxvX2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C919C606A31F
	for <linux-m68k@lists.linux-m68k.org>; Fri, 25 Dec 2026 00:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C919C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=owiUxvX2
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1c00498b961so1446708c88.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 24 Dec 2026 16:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798160003; cv=none;
        d=google.com; s=arc-20260327;
        b=I1oEg8VQw+tI+4QiWadHo3yOwsxRNhyy8gF5Kc7qubRT8tZVAK3nHVIsd6nzyKc4lT
         LeIyaNuRY5hN1q1t7xtS2r2SWh15IaMXTpIGwvAT6qgrNJKESULGlXbRin8cYp0M3daK
         WsCJbsfSj2ZvVYiebbwl1e8uhFw2EzEiFc8iA+s+4V7irG3T/SNkiZkvj3BoOISpICMx
         0imuAfi1sv7376SeGBdgcbB1E539QVRLwyq7ROasRkD9001cqwyUxmwaV5FfCjs7Th1K
         jTVd3aDdjiKkzwoVY9ZD11SqGaMTPW4CNI3sTs54TE9+vkFVZa0i3qY+Xj/JPk9Q/Ze8
         j9Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6R+gBcMhatqozfWKPjgO6LvRmjxFOKacDFGXKRSL4m0=;
        fh=X3Lr5TORymG5iKdiXsMDqZhEwcXZLZbguKY2wnCvOSQ=;
        b=OR0F1IkKhPECRLu9dI2dMF4xRpd1Z3g5pT1vhsS50pGJVFkk7xW6CGWguCOGDQqxPo
         2HrApIWdwq07lgrHLlDQNOq8h09PdCI3HdIh6k4SjniLATwLp20VpuAe4Nh/eKxr08C4
         /MUMv6pvTKXU7R6uh6a+mTxS/JGPX3LE/xo4y6CtH7CTDuTYhZr//2V5DX7i+l8EZTj7
         X8mfoX8kClXj/jlWlD4jPks+5LAfisemR1auHMcRQi2oJX+OBc0R8WeL1hsGITgX/pkc
         W1fSJzxe++EAZKd7QXWKFn4j2ZUxIzaHJr8SngGwYNuOtXEFAptXNYZ1hBYzYdrCvaSI
         tvSQ==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798160003; x=1798764803; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R+gBcMhatqozfWKPjgO6LvRmjxFOKacDFGXKRSL4m0=;
        b=owiUxvX2D3pH2xS0gxlN/2N2CgwB/63dE0GdISXBoBYbvHVyp/xn3nJVdhHolUeWui
         WcEdVjwjDuloL9Gf84uJipSgleP425UC95Rwo7EBEE9AqwbJhADI4V+wLzp/jSF6aKZd
         Ag/8PZ4f/WJwUcsv49v6CFkCVHAa0unJ7XLo8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160003; x=1798764803;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6R+gBcMhatqozfWKPjgO6LvRmjxFOKacDFGXKRSL4m0=;
        b=XPdsrdk7aHq6+2DIpKWju9rxHBMiqNRZbRmXYwpeeWD05R9g5mm6p4dQNathDfJCbt
         75+znW6Lgl1SY0t8QOMs1vdprNvtXqg2msshpy8jSH/4YdNKmFe0+TS0S2FgeWnwio/E
         Lf8fq1MuxdKF+qVV7bO6s+OU5hByMj0tMeoybZoyo+zpy3j9HHQPDgA2uaBbUNMZgqxv
         5pXjSGKVREI1yx8PJhEr2ReRSZr3bcoQdqAnGhGuCGfdkotHfFvrdMm+6k6U1MtBoBBi
         XFAqPfaVIOhLReRk81f7dxxYmx1IcDuoBPpPuBVdiwmuov8Lsjup6Gd/lPBg8BQBpdF2
         1sqg==
X-Forwarded-Encrypted: i=1; AL+hErHGrlhAwkRjPe4AqnA8blik4vOzGfV7l1Odqe1z694b4VNn7gtGRIw9sWbQtKyPUvBOb2IN8wgLjaKd@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGSGxWCs/cl9LwFHvkre1RiFzQTNtM6z/2aR1w/iAS9Xf0D7OOQ
	URkAkc1owfV5KB8nNkJq5YG0jj6PPdwvqUfikyeU08HBAvufsToScGVVq97lBhLzGV0FOhvkAxk
	pxNdzDDcg43B14kvz36xqZz7ft4YkwMlOzS8nrmXszQ==
X-Gm-Gg: AZFdTZcLYL1geCJIbuAslR6aPNDfcM8kyFiPQJD6tVLu3jI+NUy9SyjpGGCa5sWYP1S
	7RCUE+LJOUcZDLqmdNM36UVc5yNj0Mz5/ZONDTDmT0GLLZlC4NcrLoBmRVUH6EXMU0lVaVGW9ev
	JTPc3/r9NwzT+PvLBDS/HaR1TMJ+W6Y+El29D5VnYuMdc6HZb0qa9unNkpUoyqN3lJ8iX1MZ68x
	bNVSgPZG+xOuea4D0HFqhcITU1tBmFf8fO8W5rgd5vxzKM1EcyrvaU5Vd0X3P/AxG1bh/0Rw106
	xPTdM15GvNxDyNXmclcoj+CwY5Fjpba6BoKeTj18NOj2YoZZuBv5fotENnU3fG2I6ZXzos56018
	PYe3G9SyAXALJGkMYYaEptg8XG7NXHMDFsnujZM8mYdUub8d9sZPbqDAfDqG4V/8xfb2brZCWMK
	gvSrWjQ/L/97yKPIc7
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e772 with SMTP id
 a92af1059eb24-1c9b8945a45mr10050048c88.22.1798160002606; Thu, 24 Dec 2026
 16:53:22 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn> <ay1FMCgoOU9QkMaX@google.com>
In-Reply-To: <ay1FMCgoOU9QkMaX@google.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Fri, 25 Dec 2026 09:53:11 +0900
X-Gm-Features: Aa3M54rb5CmTCtxL7fhxZIuR4R7MYf6-Dd_Z8zqhFEJqZ9nCktDb58Q2w3JSur4
Message-ID: <CAFr9PX=u7JqPDmHWk1hAwvxXgWKSRU5gcWRcdY9nQdHLwyK2kQ@mail.gmail.com>
Subject: Re: [PATCH] m68k: add "memory" clobber to arch_atomic_*_return/fetch asm
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: wangyang <wangyang25@otcaix.iscas.ac.cn>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kuan-Wei,

On Fri, 25 Dec 2026 at 01:15, Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> > Not build- or runtime-tested on m68k hardware (verified patch context
> > against current mainline).
>
> I believe maintainers expect all patches to be tested. At the very
> least, they should pass build testing, and ideally, they should be run
> verified in a real environment.

Or at least get the LLM to use GCC to show that the code generated is
wrong and explain it.
