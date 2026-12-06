Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587635;
	b=ZfgY07vK7xbU0ys1/T0v+DRVdtSlE2zp7s/msMbFVNXG8Lue/wRoINyUBAeNaaW7QnMx
	 J7hxMhUxrYoUVZlZgRMI2gwkg9xbtO5UVrHP4lUCRgwe07yvyGSbSpnc573bMrxuO/dEa
	 8nga4saLCegTP9v8pd8B0KFYvmMsovmnl/R0BbIa/UL8GEFV8aWkb4ykE+8lgXZZY8PnE
	 Bkx2i0T/EA1O9spjRoVUscD7YYZjoOcvEQVhstxRFf4PVjc+pfiV9PL4dYbiijxjEShIg
	 h0g6GJAQSmXxVUCe+cPkW4fRBbzseIY7CqpUQpm+wmzahVpxCEsykMHcxkAOEoD6NQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587635;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ZT1Y1gNPvPmaNm8gx5vPqJNJYWrs4D7mpLx05LzIBJk=;
	b=quzWeoWcSCKZkrYZYAzrXZPIfL/5ZyOvGlyt7oKqwlcWM43eG93wG5eNYSL3QP1yUeW5
	 ouFvf6IUZbqZ4vyj9oHFdVMFpbfbaROgZsGFUN44HdmqnN3/LBVaKw7FZ7nBPlno/bJIc
	 PMyWv5uOGWLVbjUE5L3OUbrwE0cRd8uiQvZnkeSwzXzf9Nlg5hBOBVCXHSwVcs+Sz072T
	 AmmX5RQYxJ4W9HCL67eEqcZb9yoO+aI3003Y3qHOecZysIUW6Ld7t1rY+XA8jCL9fyZCn
	 6PjbExU0TlA7zw9eNAsZ3mK9IlzRoCOFIMRkCg3YHczyTKKehGricnjq75EzfhAY9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F0F606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 20:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f037541aefso141300e0c.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:07:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587634; x=1797192434;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZT1Y1gNPvPmaNm8gx5vPqJNJYWrs4D7mpLx05LzIBJk=;
        b=YiojkonbnOCxgkl/aHaGozYEZFksnzkZAO0Lm7qZvOzLooYNWtU/Hu9OX+PSTXgiiZ
         0/nlTMP7ma5hJ5DDg4fuJ9HvY69xiC8QPCAp/VhAwxV+TBn5OgtlSqtB+7fmLK6c16fm
         VFP9Myfzn669ZV5ewItBfqkwjLO/5sQpAuX608+HnELe6gWYktN43pKaJFD/O18pvYkK
         CWFprnd2Ql0tBaPSfMHMIuqGggtfdWvpTMWLvpjzJYqK86kjYqu/neIK3VmAc5rL8ad4
         gWRnJmCd34pAJdbkkGWJY+DXMGgkPR+NHu72lu1r3nvmmwoOx3lWTMBJzksOCYHWuBDd
         XWWQ==
X-Forwarded-Encrypted: i=1; AL+hErFTIh4EdH/BKkHfORz8STJ/4INfqj42Wu6rjGwAsJYNVX0t8Nl2kli8heDZrcC4URhYsMnI9qwaLSh5@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEoixG1PvOnzIQBVhzKHs7r69VT7l9VCXq8suIEcqEK3NZe6fAV
	mYHPPmBHsY3+X38thUKgck4bntr2Gp96FGL9DFqumUUrvEjM+NVXLcv5Umg1tTt2
X-Gm-Gg: AZFdTZdiz/9aGAyFhpQpJI+55nclRMhE5eD589BrUX+5oOv/48fsHwfem+a5ycsmW8p
	9HpckveVBSCryOPR2R0FkD869ALmt2Fqs8ILK0ss1jEqxi6zQqDqJFfFLwCgzJ7xkD6H6pnMGfG
	GWO3l8sWGaGjI0ayX9XoxP6Sm+3Tj8DYns+mH55xE7/u+uLEmj0Wee75T6Q2Cxz5iwdBJwgR0AA
	5E/IKWEFSJYT8mHEnksbRFkTL3q3VhheruaZZa/GBZib9L37eYtp/dQEYGX8J2BEcNF4vOLiGQD
	Ujvlp1gkrisq0cIwXVoDQTVb5snNMcIjvYJcwuKF5ZnMo3GV06gbnjC/n6rXEUrpsK/4J0zG+2q
	bQbvEViSA1fPxuclD2X0hwY2PoVTzJ+FLOfF9wZd8OwPTVugko0MNHgPHOVe/2tdWRmsfRpeYAc
	mwUrBnvvUvE5WU2WWaBrODzaS8sc6HoOMXafeS5JvHm4aT9UskFr132yb7VZt8EfGJqmcpClt/h
	2dZp7y4OVtoPQ8FMkpUV2ahXZkjiTXK54mV+W2CHUyry997BUAunt6tHW0Qpz6LXn0tu4k64Mlp
	C/W4rz/Iqi+5hE0h3PBS1BFN/YAohRDn0oDIGasSpYf7pYR6KrQnDzqvPby+/Kvovg==
X-Received: by 2002:a05:6122:6b0d:b0:5f0:3a4c:dc1f with SMTP id 71dfb90a1353d-5f03a4cec8emr1079016e0c.17.1796587633718;
        Sun, 06 Dec 2026 12:07:13 -0800 (PST)
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com. [209.85.222.50])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f035a0bdb9sm1268502e0c.3.2026.12.06.12.07.13
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:07:13 -0800 (PST)
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso641255241.3
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 12:07:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFmsh+Gnofsob4vgfG4YJDjtVm9z3UwY5Or21EWPal6aOimmSE9Ku/WU/h3krz/B08JXGo7uphJNssA@lists.linux-m68k.org
X-Received: by 2002:a05:6102:291e:b0:7db:d7c:d5da with SMTP id
 ada2fe7eead31-7db0d7cd917mr2487429137.4.1796587633417; Sun, 06 Dec 2026
 12:07:13 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-4-daniel@0x0f.com>
In-Reply-To: <20261119123558.2108296-4-daniel@0x0f.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:07:01 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWOLpqcuv0ND2xo-97mmqcNbTBozB9rzno5f+Ap3AQxMw@mail.gmail.com>
X-Gm-Features: Aa3M54qOqiI52KKwhTLwWcgTUBRsJoLp_XgJ3TvZYrAygoo04lwNRUd6xnONZkQ
Message-ID: <CAMuHMdWOLpqcuv0ND2xo-97mmqcNbTBozB9rzno5f+Ap3AQxMw@mail.gmail.com>
Subject: Re: [PATCH 3/4] m68k: Add helpers to read and write the 68060's PCR
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> We access the PCR in a few places and the next commit will
> add another so refactor the PCR accesses into a little helper.
>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
