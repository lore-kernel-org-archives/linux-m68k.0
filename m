Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503550;
	b=GeRLIvREf17UNbhL/sh1eTxdnLgojO7kdMuP1axu46k1t6GmQD5h29sDSm+3NheMKTzq
	 NSEu36iwQFAuEAXQlj00u/30mCCFfk67cCoepACS6OfmXRmY6N5LvyqGQAqG7en8LiQqt
	 khCa31RZmGZpRcIrBX2OgkQdYYpKI7msg0LBo+XO4wbgjSa1sHE7uEEfPVkq3nx7H0cMx
	 HxnYrFiMNiQgO4gQxPKzyyXWjMXhZUN36a/LeqKN3AIanar+5sPwrjVZkLV+KbVjF3XE+
	 uzb8twbn39dePvWPAfat8qDiCKjWhxrkAFBHCmt3oFaIvzzgptNXDJhy7jylPV2kqOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
	b=P3Wm4h3ap0LA14NwWVfTny55x5Jcrt0HJ6DzUoBrfDJ7yJaAloojOpac9Nnz41hsiKcw
	 preKOLh37RPUi48YUCCN/zDAIYcq1QoXAvciOUNHNHmDPxYvyLy3NcVM1VSixt+d7uUlK
	 NxwcxrKtwBGKeqNeB5wPfrmPHawkKFd+w0HbNT/YGHUufyc4zhaLDiHeslKx89CH6iKFv
	 96alu6MTQiG2AQBh51gNTqD9m2sThsBZLHMWJddhkyJLJb+8HzMt/T1OGGa0+KPeEPX5S
	 jtp3i9YQwqSqX6iGM9CxusvpI7ZmLjEa2xLk6tgYi+LjSY2ljlqnb4J+WGd92E51mAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iG15lSv/";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0650F606A32E
	for <linux-m68k@lists.linux-m68k.org>; Thu, 17 Dec 2026 10:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0650F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iG15lSv/
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so280670b3a.3
        for <linux-m68k@lists.linux-m68k.org>; Thu, 17 Dec 2026 02:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503549; x=1798108349; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
        b=iG15lSv/vPTtgBr/sqW1rmCPhLVPP3L3BhfBBAeC2z66MBmUCo6LmkDRvhE2JmsSxC
         3lG3Uj5EcN4pve3yEC9rsWDBGckcuxaR8qxgxhtnKN0TU3gRagy+u5PupJpHY6Y2CXrM
         aicDOc+5NY0vqfSFV6Ig2QiqIO93ks0jfzDgb1F7CmoTZudMuSXD0AEHxqZSdSshrnZZ
         wpQuilTDGrTarlHi7uHApTOKhcVm0arxtZlD2vmcg02JiBhJnV5GarZp4Xg0rsDJQJQJ
         VA6MpZ47mMuPk8iFZUX3iz8iBzcupLzDs8/r6mH6BlzgaoP/Biqivb6HckeN/7ynne+G
         DpZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503549; x=1798108349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
        b=uqANrNN60wbxTd2fFPQWYWcV+CQUVYddt/uItwXWNa3i+fhP78vgnW+lB4u9KRAw4s
         xVga5DIThvC6hNNhzb/0MDCFI2ObygscJBWGX8IqKPjzTRN98UpD6l0/QIYR98cTUXKL
         B/gOpXbb00q/Q8clETDjeascJuTDYXPMW5aLmsHhQxfKk0wbw/8+cdjm1uBBSgN1q0bJ
         VCpY3bhX4R9u9/zXzIGrYWp/D6vjzHHd5xU+1oEuwymcle/AQht8xjPGTuHQCHvLfYpv
         pd0u1CiiPrqhZnZZWI76Bp5dt3gyO6ItONdskqtIjQPvayT4ExqjdzNajYkctKGTkme2
         IW4A==
X-Forwarded-Encrypted: i=1; AL+hErHv7lsktKLYEV4RoCrB2qYmU+Ajdiy+3hA+ROqCY+Wu06a6xcwVGi1UsEEmyElS5ejSux9ZB09/V7FN@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEz6u74UysLreKuZk0a4n+oWF3AfNYdxl2YEEGrMhAYsgz1clBL
	wh8365qNl8DNubCxLjF1iUVVNVrQzjrZVwqLfthcrMcdG+6vUEExDJl8
X-Gm-Gg: AZFdTZc8MYJ8IF3bGgdy83vBkxlBvUT0FHUiR8yZmVidwKr3wn099zFVuWevJ7ich7K
	jG9dNZwSgYAMNKPnBpZyNIciPx/V5Y0wHmg3lJRKhw57qRAklA1gnUngVJRPItnDRWjVOL+0jaT
	KiS4ioxQkIggrbcUFvlSYVygjfVr7Fr+sKx6Php73YYh5ZKky/1nnbaNvfylz0Ywx89fO5aR2kE
	wvgXudDzVt3b7VMZqME+je/wruT+kemu52FbqbP9AP8lheSYFspXtFahtLTwxZGlxuyWruxbrkv
	nMjN5jlUFxiN+m7tYPBr+pBUzqbvFDGUb/FZuApTpNCE8uYcZIUxDuF8pAslYsaXay1o1uIR73p
	ceCuL8OQTLMkFODLTFrZBF9JLikjo8qKjAO/O9vlnnTsjUiiz5ZsRtM9OZPKuRx+0mq3lJU5z0L
	e7lIL5u6TmHDTNXN/6QqKcawWYQTKWOQZWW/UHhNQfL9LY/JTHxRxFdrJNeamSH3aq1fPHY//Vv
	XahhS96KcDupbfJ7u84EPsndMYGXg03qUwl6i1+rbBbcv56E4kA+RxfmqQ7HQJPtciUNgp8tc6O
	uQm4VvMEyhQ9ProwIjUiniQoqMgh4De/8RwXkEkFJSw6mHYtSwEPXFA=
X-Received: by 2002:a05:6a00:bc0b:b0:8a7:3c62:30f2 with SMTP id d2e1a72fcca58-8f210f10b97mr1104014b3a.36.1797503549313;
        Thu, 17 Dec 2026 02:32:29 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a597247sm7752061b3a.45.2026.12.17.02.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:32:28 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	Richard Biener <rguenther@suse.de>,
	Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
	Jeff Law <jeffreyalaw@gmail.com>,
	Kyrylo Tkachov <ktkachov@nvidia.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	gcc@gcc.gnu.org
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Thu, 17 Dec 2026 18:32:18 +0800
Message-Id: <20261217103218.2626381-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ayLAE2gDYMPNG-i3@yury>
References: <20261213072819.2694518-1-shingekinocore@gmail.com> <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com> <ayAqXTAhftCy0MPm@yury> <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com> <ayLAE2gDYMPNG-i3@yury>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026, Yury Norov wrote:
> Tzu-Ching, meanwhile, we can switch compile-time users to the builtin
> version, and switch runtime to the more efficient
>
> 	__asm__("bfffo %1{#0,#0},%0"
> 		: "=d" (cnt)
> 		: "dm" (x));
> 	return cnt ^ 31;

The builtin works with the xor too, and covers both cases in one line:

	return __builtin_clzl(x) ^ 31;

GCC 8 to 16 give the same find_bit.o as with your asm.

Please let me know if you agree, and I will send this as v2.

Thanks,
Tzu-Ching
