Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811461;
	b=R9uLPXnmGZUQg75M+Ibgud2ZMZE9hFAlEnZ5MLdj+pYr41NbCvyP1dhp9zzeT45dmaUy
	 p+YiyK7MG1ATNAB0RDNnyhLmSJgStcABA7PelPfK6jtE1q9gPt5fuFoEfhj7/XS40RcWr
	 7ZMhh4Mbca+iNwlfYVOtO/qJCkAWaCpw9tZcAw54ftL3YhxV4ebV+vK2K5tqX/hwFPmcp
	 Hq5qAMTzE1btujIIiyk2Btnjcoequuc6NPdEoUPDf1SL7IjBfzkWVN58LE6/ylxhNX2H3
	 rpnQZ2yPu/fcDJCDURgAT880Sp6CvCMtTGgkAvTgle4VjjKA0jT+U4azxg8ha1iEF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qMZHpsGi/4saFwDjoLztlTSsf2fF3QGe/11DPYcqKJw=;
	b=dKy2k88AWDYFxBIJnGBdL0RsEOoBydPSG3hhP39ulfThP0k9xWbCRXo4QB5CtaUjB3tW
	 mqCOu2kuFwCnkh2gMzEEnLJeKnmgjMnm2otcbl4y2wssKmp4p0mZT0XuWyTyoKiov25FW
	 ORuUCMY3Qzj/VRfDdSFyNZ+Uz4W8VceNCWEGOFhkfC6rz/7jPuxirXAHUiEsd08N6kUel
	 yNAobE0uwMjCLldapW+eug2G1267CQ4WPIcUsary+AzWz25CxJkWILBhccvoWJQ/TewbV
	 LLl7DkYw2k4dufDR2tLXRJmQdfGXozhyUrpSMeEQXu2PO6OPNPoIok2CoTRmMNoc7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6dgWkIF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C289606A31D
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 10:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C289606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6dgWkIF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so581837f8f.3
        for <linux-m68k@lists.linux-m68k.org>; Wed, 09 Dec 2026 02:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811459; x=1797416259; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qMZHpsGi/4saFwDjoLztlTSsf2fF3QGe/11DPYcqKJw=;
        b=t6dgWkIFkw7dqR/EYYwRgfLVjMU6LctA77La9ETiAlbSh2b9hBq8uGRz0Tw7DcHaSk
         UEh4alSM4JcJFhhZv3461BaXupmMDO7qtHfqWF1F70SzTu/3CsjG/Ey6uF6YWuk+7kIr
         sVhVL3GY5gGuZ1e/MEDKkvlhUhtCQETgBymx5LmvgK9dVIwG7Br9jkDhHJ9JLs40kNfD
         jdvJhYUwLVguLq7n8elJN3z4WJWeEpAjqPvz02w9WGnxSHk+GlOxqkFicSRoe8XpcAOp
         d7RzOzprgFkdNWolTzWPc6W2DEZkJPs7Nr3Mt4W+RO942eJilvHisPRoiq3q+KJoGLPh
         XwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811459; x=1797416259;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMZHpsGi/4saFwDjoLztlTSsf2fF3QGe/11DPYcqKJw=;
        b=Bb9Eo25s4Zw1iSS0DFH92GYs4RuumbHV9JtefG1+FyIckqW46RaG3LkdlORxyVUDR9
         VJ4V0xjm5CoklJOHBkEbWYgLB9bPU8LrggW8E6oCQzvinDasE2ynkAEbZD+Rurmo7yhp
         td5RLaK7uNyOjcnjWXjaU8yLXb57JSR8xnU0T0uTVXdKAjnD6uXeT54qIekzWTDuWDHX
         9LeSSbme6d5kffuO38hT6sNcXb1pgYAHlrDJLA5TCGLOp7Uq0clkMmOhqEfrk5Xlr8oQ
         MBy7BhQ4Bf38Q41DHOb2W9BLID7KkaGMLYJyuEzvHWwEVZ3M1/tf7oxzBFQ/M8tQby3g
         LjmA==
X-Forwarded-Encrypted: i=1; AL+hErEN1vePJ+PPpD+XUVwyXC6udzoknvl/oR2srWaEaljS44Mq5JTgvLCOao4EcCsVbBnow6ue0LcIe09K@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uFnr2WnrD0sjHxb0MUJN0aSUNn45ZEEPdPWdOuFVQR0K3pRWgeM
	fFx/Rx9Z3QrUuTxZnEIgGz416Z3WfEaH2OvSravbCwu/RQfQqgHaiVT4
X-Gm-Gg: AZFdTZcPJ/cAJjLRzsBarAcA9Gv5a7iWj3Zag5qRY9LqlW8Pr1MtPixw6jA8cmW95T/
	96hS7MdWNrwcK+84y2EfFyXZXRAdy8e72Ozpmmj/d6FMiVga6Wro2DvL0lsRgnuHqvrxinlfYU8
	gmAmjekCne5OQxAIUt6TNRuMjZ0aKLgn6x44nZ9OAVqBWGCBby26vIDuo/oRneaxlH/cnAeCz10
	NtAdNOADrvcQSYI1kQ/DFfaVdZxxRJN0NXrrPlQK8LHQlmJX8r2sE6Gu/z53Geu4In8GXos2SP9
	mMXMYCGbyxGx5fQoNxmByGy11XrbJGxIHclP55c42+gHYljiVMGXqtlAtUcIFvTDNE7zY9n1zO9
	rwmH6nAqpYw63eunUb8k2u8GNAl5NjX/ovucfIiAXgBWMvcAsJv7PWAwB/sbiEgA3g1SA7NhGgk
	W0nNtm6FdTZE9aU79dwox26LzzgffokvHAXcuBd44Fdveqc1P3hEalxueHXaOVF93NhVIx4ENmS
	Vx9ZevGq0I3YiLyle229YGOOnkuyMhR2LoRfeKlNaKSHSydVsSuMFMlV/zJdfK8Za2V55SuNRhf
	uTdTF+B70cnT5BND3H21fXFxZnmB023CfOtKQcbk2sqd8aHEw34FBpFpsTjFrJ4q
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id ffacd0b85a97d-4e04a82cc13mr3431908f8f.54.1796811458754;
        Wed, 09 Dec 2026 02:17:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm5767040f8f.6.2026.12.09.02.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:17:38 -0800 (PST)
Date: Wed, 9 Dec 2026 10:17:37 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Daniel Palmer <daniel@0x0f.com>, gerg@linux-m68k.org,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] m68k: Add and use wrapper for FPU inline asm
Message-ID: <20261209101737.50b3a76a@pumpkin>
In-Reply-To: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
References: <20261119123558.2108296-1-daniel@0x0f.com>
	<20261119123558.2108296-2-daniel@0x0f.com>
	<CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 6 Dec 2026 20:57:03 +0100
Geert Uytterhoeven <geert@linux-m68k.org> wrote:

> Hi Daniel,
> 
> On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> > The assembler will refuse to assemble instructions that aren't
> > supported on the current "chip". This includes the FPU instructions.
> >
> > For inline asm blocks that need to use chip specific instructions
> > we manually set chip to the one needed to get the assembler to take
> > the instructions and since chip propagates to all of the following
> > inline asm blocks in the same source file we set it to generic "68k"
> > after the instructions.
> >
> > The problem with this is that in a kernel built for only the 68040 or
> > 68060 "68k" doesn't allow for the FPU instructions. Currently if the
> > above pattern happens earlier in the same file (maybe via an include)
> > chip will be set to 68k and FPU instructions will fail to assemble.
> >
> > FPU instructions are a bit of pain because we also need to consider
> > coldfire. Coldfire doesn't want the same chip as classic m68k.
> >
> > Add FPU_ASM() to wrap FPU instruction inline asm and do the right
> > chip dance for classic m68k and coldfire, and use it in signal.c
> > where the fsave/frestore were duplicated for coldfire.
> >
> > Signed-off-by: Daniel Palmer <daniel@0x0f.com>  
> 
> Thanks for your patch!
> 
> > --- a/arch/m68k/include/asm/fpu.h
> > +++ b/arch/m68k/include/asm/fpu.h
> > @@ -21,4 +21,10 @@
> >  #define FPSTATESIZE (0)
> >  #endif
> >
> > +#ifdef CONFIG_COLDFIRE
> > +#define FPU_ASM(insns) insns
> > +#else
> > +#define FPU_ASM(insns) ".chip 68k/68881\n\t" insns "\n\t.chip 68k"
> > +#endif  
> 
> Yeah, an alternative would be to provide static inline functions.
> Easy for fsave() and frestore(), but much harder for fmovem*...

And more of a pain for anyone reading the code.
You'd still have duplicated asm blocks...

David

> 
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Greg: are you happy with this?
> 
> Gr{oetje,eeting}s,
> 
>                         Geert
> 

