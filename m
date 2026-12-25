Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165600;
	b=OR1ZfxteKL/pxRcxPGfGONc5Q7HPzADkCoYMvyEfdQVDbApjVrcOEIr4MzN5LBND+sgn
	 U+8M5UXVlH1ppRpD016MUps5uWtxdbUnAX2y/kEoC0IafKMOhMk6VMzqBbcZBrYmsMlhT
	 N6Ld59eKfep4ydBnxybCNVDhxco1WaVGD61qEz8FzcjBzCkH4jyAt5MsqIUXmV+onqDsU
	 JLFaBiLSe8UWva/PmjvQ7lSAyRLUnYT3s0i3b0ClkU+xZtzA8kBlug0mFM/GKYd8XLqeY
	 J+gFDQMic1x+Ur7Do2RUUc9V2mP8Edi607tIdde7R/VLB1vzFNFN5cInNrZgdshtveA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165600;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=KOirJQXo6VeWbNXkGtN0UFul2CQbA0NTZTm2l/+2Wrk=;
	b=wubEgcpOMrZf9UFVtfLYN62EM/qvQmmsqlvuabTdr5IS+rqGrPI3MpGh1Kwp+3nhYSYY
	 wLQujsP9pH0BFy+mDhAmZ/f3irUYo1s6jKmIXZG7nfySFBMzDJG38qgQSGfaQ18hohhbU
	 1ftwN8X9KkNvpEf3yFwKPB+wAYx1YB0L02KvpkNCl+5iwb0g2udbEC7P9IjqBci/aWQra
	 WoOJYAeecp1adhOHvqXE/SQT/X8GB67x3fOz1tgbuOS9J4DRBwqDth5sMpcpAAsKtmrWU
	 ymfYzGkXcD2qE9k80G/B3PlDA/K9ONSVR/sMUHD8L5Wpz2AypUoyf+3tMAwNn6NLg3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356D0606A31A
	for <linux-m68k@lists.linux-m68k.org>; Fri, 25 Dec 2026 02:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowABHpj9V1C1r9u7JAA--.8550S3;
	Fri, 25 Dec 2026 10:26:29 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Kuan-Wei Chiu <visitorckw@gmail.com>, Daniel Palmer <daniel@0x0f.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] m68k: add "memory" clobber to arch_atomic_*_return/fetch asm
Date: Fri, 25 Dec 2026 10:26:29 +0800
Message-ID: <179816558962.3764100.2664548409042475584@otcaix.iscas.ac.cn>
In-Reply-To:
 <CAFr9PX=u7JqPDmHWk1hAwvxXgWKSRU5gcWRcdY9nQdHLwyK2kQ@mail.gmail.com>
References: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn>
 <ay1FMCgoOU9QkMaX@google.com>
 <CAFr9PX=u7JqPDmHWk1hAwvxXgWKSRU5gcWRcdY9nQdHLwyK2kQ@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowABHpj9V1C1r9u7JAA--.8550S3
X-Coremail-Antispam: 1UD129KBjvdXoW7JF1kJr1rXr4kCr1UXrW3trb_yoWxZFb_Xr
	1DAa1kCw1UAFyUGw4DZr42krW3tayvqw15Aw45Xr13A347Xrn5G3yku3savFWIkFZag34f
	KFyYvF4xAF429jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbykYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r18M28IrcIa0xkI8VCY1x0267AKxVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK
	67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv6xkF7I0E
	14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc
	02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAF
	wI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r
	126r1DMxkIecxEwVAFwVW8JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8-zVUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

On Fri, Dec 25, 2026 at 09:53:11AM +0900, Daniel Palmer wrote:
> On Fri, 25 Dec 2026 at 01:15, Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> > I believe maintainers expect all patches to be tested. At the very
> > least, they should pass build testing, and ideally, they should be run
> > verified in a real environment.
>
> Or at least get the LLM to use GCC to show that the code generated is
> wrong and explain it.

Fair point -- sending this without an m68k cross-build and compiler
codegen verification was my mistake. Please drop this patch; I will not
resend it unless it is properly build-tested and backed by concrete m68k
compiler output.

Sorry for the noise.

Regards,
Yang Wang

