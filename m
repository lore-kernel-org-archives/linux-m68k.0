Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334974;
	b=gl/z4Y2DNvVfmE6Ee3N5IuVS/exKHLB18dmk0hS7wvD5m9fLj+0zkw+UPf6VfzUQAwMx
	 J9u0037kLLwTX+Wh2t5It5tWDrvvE5AYOqEAWSHtSJonDNtwV9bd+SSNskt05MvDzfPat
	 UBJJcqDXdVueNA0nCA45xNb/BZQODMwdjtKK8nHsz2bk4GQ4TH4x6i6QWJAUTnn3KXQOv
	 P0GkLe1jDEg+tzA+BiEmtXMDKF3YgWEKHhfPvXJNmarn3wvqbF7iiFne31zKrXjWNn/uw
	 p94aEy021PzGJXwI/wa+zquVNGjndxnQobIoF3eFwDp86cx7NKfr45FsRUzuiKLUT8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
	b=lUMkRf9gqv4/tqZg0uFGxdihucDwJLMqjzja7MLuOwRpCgBp3BQtGLC0atO5uigwD8sb
	 D1Y6oMTK0qqKj/aj4o50A08Qvh3Cg4rscTzkJELbJ1rwXTQa2kXrZ429PaYLPkXtM0WHF
	 CjkAJma8FMO4ncfqb4ra8V0sOPnBQxtyak5h11z4Miqx/sd0UTX+mqIiMDIi/SG3lBpmk
	 NgdVdIqI2IAtA/ZlqpQqFJulNRgDcjQJX7oOzFPm56Ox9lwpHEa5fDDGF3YDm0SuJO/vg
	 OZ9GYSWN0G+hrSoWA1gs569l4qYvSyHLQ/i06bQ/6wdjllBWono7Q3KBvNd3BBUZHdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b="Bq1QD/4S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769DF606A329
	for <linux-m68k@lists.linux-m68k.org>; Tue, 15 Dec 2026 11:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 769DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Bq1QD/4S
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso840779eec.0
        for <linux-m68k@lists.linux-m68k.org>; Tue, 15 Dec 2026 03:42:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797334974; cv=none;
        d=google.com; s=arc-20260327;
        b=ON/iB3wsPkR8LMkTulLo9CsTbZreV50kmbCo0dvyh0KhzpH0+Z1CjxFK/zgQyhhvXb
         pGhWUa1iZUfLHJPH7SKUGJ5fNEXhJ9z9Y6rFTjbyBklzGxHxJm/GNw1ccgSax+I2mSpy
         cnBX/+0NvFdEYgkRLEYK8zZJQU63fYahVfXNBZarPAPPN80LeJROls7+6J9YXaj0I3dd
         rStQpcsulXRZDpqPoXdQZpuEq1iNdiS3dnbLda5qO7UgBXfESsQAZ7m0S41+jAIqcJtO
         huGica4tcnOzRDAT1k6kSz8J/eePRBNKUtiYSkf4njIiNi4V09sHxuLvYp1FwpJ3Pst2
         /qzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        fh=mGdcI/l4e9xXRD+4Zr+KnBH5u23HZk7MWNpOzLqFb6U=;
        b=nyso4eH2X1l8+/4fDnElwYaSnIKmLNsr29jlj1qMHjVIaA4d9S3KmreccgNpGEOl86
         H2s6WXHr/FGgTX68V0r2UImThWTq7vV8r+cLJI71l5mPqb0qr6LdlATU55q01NN4/MRf
         8+kZIjGRRUwe/1T5XFdFkZn8fCBfC+OsmulVs44hCCX5jkLfbvWb33og139HAKYGdEp4
         Zsh4i1IYC6cAZ/zF0ELV7JOgGFv1H9TkznnI78p17bb4hiJTsOQD+xi+qYB5jszvoHnD
         PGkFNrbkR8Cv3ak7OsMyvKyOpNILQ8zHK7jcHQYp1Zr5tn+RGJQtnNNZwja+eDvHXak2
         MDHg==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797334974; x=1797939774; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        b=Bq1QD/4SDxOJRPzQP6GwPbCIvOHZUwyVbudnyDzzRYDO5BSlA2SLjyBrUTKw8nble/
         CxovPqFot9jXonNh20b1U54Z7tZ4U3TgHP/mSSCygnT88RmaNo0Z1AGB7MvmpQ64zyI6
         Ivq/hP2YNaG/WT8EEiJ8s1I60HLwIey7w0OOQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334974; x=1797939774;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        b=lCu7bj5V9+4z1HBkDLYl8fMZ1ylLc1JfLjmNaREuWj5Pp5P6oAB5ksdGIVCiTw4nti
         VrOkeUiUl7G1AjKFGD8H+d3jTJpGZztH3RjzQ71+hdnZ9DS/+rex7KUymsqTh4P/6QKf
         7sC6hYMg+kCXL41w2KEoTL4KliKiqhrghMfOiEcHcZebTuvmDptpX6n+JIJXmF+Azqj5
         QiNd1Te7wXDwV2oAIXhOEAg3AZ2pIIRQYcGxOZk2sGjHwvEpGgjcmr6yscE25HWKGDCq
         rdQ2wrThL4It9DiY5vhhKeDMpVaA6h3Pd2JTOgfDj/cDm3Iweqavm6re4zfRCASYoGbp
         RDCQ==
X-Forwarded-Encrypted: i=1; AL+hErEJUV494dQxX0lYMoKnJKq2J/Wy39GqTcRxkGcF1qx5KF0Aei7LqEERQY8bs4SK6MPxG9fJcsW4dUBl@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHQtaBN9mhrZfFJjDuekq1nqAMOvYi+v0RK6lO8x18SN6z2rlos
	j053fmdJHuGBkGSbHr+E/rI3uK7kf6VC5k5LxqiRu3xgnpFOTRV3TH7Ou9fu4UX4y1ihFw2DJnn
	70q+cGHtRLcRTkYLqihTMZIIEMUkzsJY54BUFwLQJXQ==
X-Gm-Gg: AZFdTZe3NjVvyj8XugHQA6t8HkzWk2OJGt9PULO0fGXbp31ai8YbRXs8iGiAFiNxiLs
	6HIh1j7jVY5GQrJKV5gmtZA2hhLNz/pETT+sqJzBeUSEHSKriyeZqIlebg9U9cFLQniWuBsQ/SL
	1t78jFjEn4fjUOrvpZlFMGjOKRdi2Z966eyKybBXALTLSf62Uk2OnsJqhnKj+p30PoZ10qc04aD
	06DW5eUg1HS5L9stXy4rYNOf+jQlCeoChKjWenLT8Cl+E0ml6ghRodz86gCfFF5c3pQGp5aeifq
	LExT+DXcE9NXHcKZCbu1ioV576gHyWCB93l6Jbg9NABIHNzL1h2UDbLfZzU3yHwjcAoAVFjUGe7
	LQRGw2qo58kLyhUbGb1E+9tMumDgYJKEmaHzYAnSNN52rQlx8r7O9pIawRZg4
X-Received: by 2002:a05:7301:9c95:b0:387:13e7:d0bf with SMTP id
 5a478bee46e88-389fc9245eamr10255762eec.12.1797334972038; Tue, 15 Dec 2026
 03:42:52 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-kbug-l2821-v1-1-d860f6573661@gmail.com>
In-Reply-To: <20261215-kbug-l2821-v1-1-d860f6573661@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 15 Dec 2026 20:42:40 +0900
X-Gm-Features: Aa3M54qiR7FeTzae3oVYLBBgWtBWaRm1Jj5LJLyitpJcRhbT_6W-xfdc241PHeo
Message-ID: <CAFr9PXmJbtHC_q=-b8JGrJUh-8rZ9WW2fLT5TnVguWOQd5jU6Q@mail.gmail.com>
Subject: Re: [PATCH] m68k: Bound the frame format index in mangle_kernel_stack()
To: anhnh.4work@gmail.com
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

On Tue, 15 Dec 2026 at 16:51, Anh Nguyen Hoang via B4 Relay
<devnull+anhnh.4work.gmail.com@kernel.org> wrote:
>
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>
> rt_sigreturn passes the 32-bit uc_formatvec from the user's ucontext to
> mangle_kernel_stack(), which uses formatvec >> 12 unmasked as an index
> into the 16-entry frame_size_change[]. regs->format only keeps the low
> 4 bits, so a small positive value read from outside the table moves the
> kernel stack by an amount that does not match the frame format being
> returned through, corrupting the kernel stack, while a larger value
> triggers a usercopy buffer overflow warning.

I have a few patches like this in my pile of patches. There is a
really nice one where the LLM was able to work out how to write to
kernel memory from user space.
I'm working through the changes to make sure the fixes are correct and
don't cause regressions.
QEMU doesn't quite match the hardware in some parts so testing just on
QEMU isn't enough really.

Cheers,

Daniel
