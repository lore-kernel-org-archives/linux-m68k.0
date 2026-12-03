Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290388;
	b=UTXDvdb7B/2rtWH3m279rBh5Qpeqhc7OOdtLLk8ryodkqw/F5iLmFLkjtx9LizRiu13p
	 i1j5knCqncjg4TEfSmcp8fa+pKeSVvzxpcy2bRJeBLKPEMSz/gp875ZVwE9FLGmd+FAfF
	 WPLKIp2dUQ1U/L0EjvnnBcIEWggJctYUdRC1S2ATgV3ghvA21zuUaWd19n9wdpGjtVms7
	 /mfBj/GDUFk88YNx7m4wBZeo3aQVXhsloxiI+OD1c9vam6wNCg7snTUijltDRm9ZEyDqf
	 AMGCnt824SfV2510MErAv19LS6pjNneAYHZLdgnpKvillu2RBmfrbM/gkNZdmtg+1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290388;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UhtpE+eKRaD/EpBc6zybgj+Njmnu9cYfu93wT2McRv8=;
	b=am1J3zDYZVEy8Bb+iAQmZMT+qPLXhgnJi3e0AyMBDyMbJ8b2TeQ1uje8+9NhJyq3RYuM
	 GtOqcuFaKrQiYdQT4e7UxxN2QbbmS+mV9IrS6uLh//VAydGpPw0RxwIopsuUyQiLzPKcy
	 gmC7kDga+feyqzMhnwttHmDO1ESJY+6EgO3ZNQr9Mpt7rrIjY+Vt1uZFTdDY1K2WryXGi
	 CicQAqH65FYpIlpNPJpy18xEenmFVsmAxPqzqnQY08txxNFvPaBWN5LgyVCGrtJTDS2A1
	 yMHCL8DXB+KJDP0WtPJyuyTgdfu5z6FM6//LlLWZ2ehAOnqL0Lc1XRoIdClyijq8o4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lK+AMlBe;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE3D606A322
	for <linux-m68k@lists.linux-m68k.org>; Thu,  3 Dec 2026 09:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lK+AMlBe
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4953F42383;
	Thu,  3 Dec 2026 09:33:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1761F00893;
	Thu,  3 Dec 2026 09:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290387;
	bh=UhtpE+eKRaD/EpBc6zybgj+Njmnu9cYfu93wT2McRv8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lK+AMlBeNIbIYIOykG4GMRKebnM5vFWScNy0dx6KGikia4AsfSmnJGN6CGOYTgDI4
	 HnYqK53JGKTODjnm9biGXHcwzuHkF+0M/27ItZsyXQUG/BEjOQaIOoVmTfpuc2T4C3
	 pP+eg0+5YoL6iIAqosw+nyJAS192KddhgBkgRV69XEGZ8Y+z4wesAKHfvFX7rH+Zxy
	 LQD6hTIVg2apmtpoyBmDaaKZbkJzGRdzJtSYpad4oVXoQB0UcOD7DslQH52oy2EwpI
	 vW0V3n0TlyP6SwXohJw79YjEVyG/9kqPYjbfNuhWopf8kWvY8A7/ON/20m8jYuIYfI
	 +qitOSWRUpMPA==
Date: Thu, 3 Dec 2026 10:33:01 +0100
From: Thorsten Blum <blum@kernel.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Philip Blundell <philb@gnu.org>, Joshua Thompson <funaho@jurai.org>,
	Sam Creasey <sammy@sammy.net>,
	Michael Schmitz <schmitzmic@gmail.com>,
	Miro Kropacek <miro.kropacek@gmail.com>,
	Kuan-Wei Chiu <visitorckw@gmail.com>,
	linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH] m68k: Bound writes in *_get_model() callbacks
Message-ID: <axE3TQmlsIwvnraj@kernel.org>
References: <20261130133611.1442856-2-blum@kernel.org>
 <CAFr9PXm5AoA8mVDxGYhKXdwrA3BLLXM2O65nJy3CFD5XSpW2PQ@mail.gmail.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFr9PXm5AoA8mVDxGYhKXdwrA3BLLXM2O65nJy3CFD5XSpW2PQ@mail.gmail.com>

On Thu, Dec 03, 2026 at 05:51:56PM +0900, Daniel Palmer wrote:
> Hi Thorsten,
> 
> On Mon, 30 Nov 2026 at 22:36, Thorsten Blum <blum@kernel.org> wrote:
> >
> > The machine-specific callbacks use unbounded string operations and rely
> > on the caller to provide a sufficiently large buffer.
> 
> I guess this is to just clean up unsafe string function usage.
> I build/boot tested on Amiga 4000 and MVME147.

Yes, I should have added "No functional change".

> Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000 + MVME147

Thanks.
