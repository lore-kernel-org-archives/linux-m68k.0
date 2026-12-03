Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287930;
	b=A5hIthuRONzlP/PG3PNGNorOCp9nhh3o+pbVzxxaEvAiXygwFgFeVTCodfBqwBE0APKB
	 H9KyFni2rKqMiGA9q+3GcEbTRopQgq0YtbrgpECZYDUOSkLcA6XGS2eETUBj1g1ni/CwK
	 GXDLXOn6VcGoX3joP/75LlaEl4FJXiDV9BSrZP5S7mk8P24+VXJ5918b4W79A3ZBlJ3TD
	 RYsUMywXMkhTU7jt9AFLKP/EhdXwG9vD6HVbkpWgm68XDib+g+KcIll3K0diBsKgDlwB2
	 9XfeJEYRXARW8ZoUJZ65vfOe2lI/k/edoqOJpnrHfFI4qxV9nSyBGTJpsErAUXYAdxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JGr4e618GJMWG7HkZfGankp+DjTmAArtQuRZ9C2sSSk=;
	b=d9RS5KIj7tXm7V/9AxuhFzy+2okE3wgSB06lHektoGT/fhx9N3D+fnRgS0mMqUFudTZa
	 8PP03zBoVJpCmC0S1Q34ma/suk7LNLvdq42w2Ijh6nTNNLd+4G23EdserdrcOyi2hKIpn
	 KvJdj/DmnDn3SoKHNs9NWJBypAPMFvPlimTriGRarV1PTD9A2yFiqyXdfb7xT+v8O1Xm5
	 X4EQ0gE2iF2yuZRmUT/SPGaxRtWC/pzH8hMemFKiQwfI22xXdWZtF5aIj9R+RhA2MPw3J
	 rHNuWb1DEqe24QPXWUiYBUG+hJQ9TqFl12LhTxAgN27rsBIuBt7tQHzFq/6x27dEY/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b="O/6XN9gF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4C5606A32F
	for <linux-m68k@lists.linux-m68k.org>; Thu,  3 Dec 2026 08:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=O/6XN9gF
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so7733171c88.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 03 Dec 2026 00:52:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796287928; cv=none;
        d=google.com; s=arc-20260327;
        b=QEdzZ8u+3W29t2DGLKEwLGcQbFeU0PXmX1Tgx48v9k7iRQVPyCgNGcOznBKzmNi96+
         dlmwv4HLSf2pwN1kihsCSGt5i5qe1PIkEhWTbs8Lsm7Z8742sAUc85uY7hZxZdYB2WfY
         FIbFt3bdEReCS1KZY9uzDaJLCiW9WZd+5+FGE+z9BT1pTrLiWhtynl30l6TNICisR3ze
         zmrhCPnEy8dzhvYsOhBbivP6lGly7O3qNiZc4JUgeuy+UwGnFElK/xi9oTKCaqxH3xFq
         aj1Bcp2Nm6qakiPwATftqE2R5VBRbR/jalXrcaqCW6cWe6+MyKBeeU8wsPQwZeEhMOLK
         nuXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JGr4e618GJMWG7HkZfGankp+DjTmAArtQuRZ9C2sSSk=;
        fh=h5ACFmqAs6aiJJX1+5skgNB6bj/MiMNkj2sRk4H5px8=;
        b=VPNz0pW+cxc3OaSp4cTh+nbts4bprNQWm0ZQn8M/Xm4tHDMa9BMfv/16WB4r8rEplN
         4wSQZkQ44ypQqGXHH2Uh9gGxBhVzkFp9/OAx3sXvv+xi5RLIwy73kfMm1P+WPnqiTTs9
         zm2svSsToLAr9W5E/y9nq2hIv/y+6/tCY5IxSybonGMbPHnNw91xDxEDdLLQ9oCOnyZ7
         bxPubUrAGs3TQ8IUxpxXWMy0Ui3VGqGlw78aeiJL1oQlz6q4cR8dO61fE7v7iulnhf0k
         5hkV6Q8P+Yq0KrzGjjcxKNX+w6TtVgT4v5mW89a3RdnHwUYwtYYp1c+d/8EvVcnucZ9h
         5gDA==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796287928; x=1796892728; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JGr4e618GJMWG7HkZfGankp+DjTmAArtQuRZ9C2sSSk=;
        b=O/6XN9gF1wH9SaHd1UjmOMoRiK1KpM8TzLN+tfc3ZK4oPpQHg8KaD3Ha1Wwasj4N4x
         sLYA0Kr+D24m6QgfNYAjHmIntzh5HDsfQqEeg1R6bEJdRoEXMn1OdVabqJbtZl5+T600
         7ssJaWK9g3m9Wc6ST5O9bfALCVycKmZ73ReGQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287928; x=1796892728;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JGr4e618GJMWG7HkZfGankp+DjTmAArtQuRZ9C2sSSk=;
        b=ZUXGrmxZa3zy0+sSCfbgN7BW9IgpZzR8KJvHjt4DcDMxgyU2/VMr3qBsmE2krFP13y
         YX7jgrVLiCYYHnl4xL+fsnXJHlbKj1f1AmbLAMM7OXZwuPRi05tRrKiuNDfRuqLrsge3
         6iC9WQHPodaTROQ9VW3oUSOkPIcjcD0CsGTqTwjkzi0OrCyEAVyVJYljPrs3/1RgezAM
         E2Q0Ps0/UNlPJOwqEwPFfFcxTQyHO4hbvcwnLsejSxVDA+l0ziqTqKfpsOuwZnfTEYqd
         KmHhCUdsXG2e4ELPWUWeqybTGkP9A8y5yC0MZTMmZ5B/WGv1sPUJzbvUCXzlkuRf8Jy9
         JZkA==
X-Forwarded-Encrypted: i=1; AL+hErHFTLKsn5WPtDtxvdYsaYciGbepSP033ITnYlYASJRFhCjPvwW7DZI3Qr9iZyFj8BJRRpMsKEBxfrQ7@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z8zLsWISLPgsglE70aazkfVqvt6ZWWUgijZVuqR5v+eezi7c+dk
	S+IRXCg7APPEQQmU+c/W0gR/x54sbd2eIyzJVFeL6QeAd7nh7pS4svnGf6+9UnIYSuIyY+qBx2x
	7OXFqeIRCx/C1b3w9dIPBorqzf1HgawiDtkNfWtLHMQ==
X-Gm-Gg: AZFdTZdO1rXnoXl2Ivltd9S2OqYQQYt3epd6IDga+/VT1nnCLTe8JUrr+xD462xhyns
	FfzUI9Kk51VgiJYPIjLHUXIQ4rlaWFgyzOBY+v0AFWT+7JgrK5tSUHU1lLOL4/6ecZBCCX+dGqQ
	5Zjje8OE7krzZ+gfvqF79UnDqJjNVp9LX0SPYMvhb9m+vh1ZDXhfuDMMQihzeOk3KpEcuVZQEyz
	hIgSB9rl20B8ECxqPnVGNCx82xufWYk1Gr0kgwwR8yg/qMcfLNtT2tImj1N2RrhkheOAjU2CrA2
	lIMOTd/lP1H+cif5FtLupJ4Px9jOOE+9+ix7v6wHa+SqFA0VYH6ZcPYX7+6wPnDiGzrSkSaQ5Hd
	bfNzUFC5GzM+3mUHYyOBHwXwURd2ksj+Vi0Rzbzc=
X-Received: by 2002:a05:701b:2815:b0:1b5:22d1:1eb5 with SMTP id
 a92af1059eb24-1b55693615emr42963820c88.37.1796287927902; Thu, 03 Dec 2026
 00:52:07 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130133611.1442856-2-blum@kernel.org>
In-Reply-To: <20261130133611.1442856-2-blum@kernel.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 3 Dec 2026 17:51:56 +0900
X-Gm-Features: Aa3M54p7tXg6knzMZMbjN0Qy4cGf8ytWQ0Y7b8ZCRcUt-Wt62tNGmFPxpZwBKvc
Message-ID: <CAFr9PXm5AoA8mVDxGYhKXdwrA3BLLXM2O65nJy3CFD5XSpW2PQ@mail.gmail.com>
Subject: Re: [PATCH] m68k: Bound writes in *_get_model() callbacks
To: Thorsten Blum <blum@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Philip Blundell <philb@gnu.org>, 
	Joshua Thompson <funaho@jurai.org>, Sam Creasey <sammy@sammy.net>, 
	Michael Schmitz <schmitzmic@gmail.com>, Miro Kropacek <miro.kropacek@gmail.com>, 
	Kuan-Wei Chiu <visitorckw@gmail.com>, linux-m68k@lists.linux-m68k.org
Content-Type: text/plain; charset="UTF-8"

Hi Thorsten,

On Mon, 30 Nov 2026 at 22:36, Thorsten Blum <blum@kernel.org> wrote:
>
> The machine-specific callbacks use unbounded string operations and rely
> on the caller to provide a sufficiently large buffer.

I guess this is to just clean up unsafe string function usage.
I build/boot tested on Amiga 4000 and MVME147.

Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000 + MVME147
