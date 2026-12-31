Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730851;
	b=CFlTH9AIz9MT/qFauWbj+FEU/Qwi6DBLeweeiUhWwYH04SkHQREkVtpR1AaSShueWkAV
	 QG3b0Xa9eC2H+Ag4J+gwSnu0kxuF2OGpIJcd9pwsThfrF/VkX0TELYqdQ8BVi4LVdtaUa
	 3OTxD6BJfkm3RN8CbIyOi7Ghsj/HbasWBkIW16hNASVWbZLkAHGhDQBrJmPmYqwjWfq3D
	 At4DtClqasv2BDNl02icAmuM0EmI8D+a7dBWgavW5P58NqzaCFYJMyyEaNIFVf9v381wB
	 KxJI2l4MznwqZNEJuH+vfCk5fcyA1aDQnzKUUVi0SLZYtyhIB426Rod6cqUzg6B24yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730851;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Chocolate:X-Operating-System:X-Uptime:User-Agent;
	bh=Kek60dsaRqC1kAfNEAK1v+LYcDRRC6SrGqXHq0zHnYw=;
	b=Mb9ttsR5msivHikrWmOt4M/rsTbSOSlQg8JiI3UIjj7nBOYA7gr6ulGvbJA48UWPcJRy
	 n/JvInX1tuX0ZWobAw36jcoDLAuKKPEFzL2tXX/RVBZ0Nu68c6lVYzrje1ovLMucwl+88
	 z46Q25eLTZkgsAfX66U1DpZXD1Vz+zgIjRzLuNBKmyZgJtTBZDQ3beWP0e5crKlGVlRBB
	 4OV+9z47g31iTlsWzsk515+gHdph3FUutBpvL//eethgXq8DFSTfQoJXmYptqIL8OZWQa
	 d2dJgLSQUwL849rKMHTh/YW3MPZTkwFangLL1jJdKlE8Phei3BEbk6m+6xpcVdqvHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=NpUjcD7K;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C64B606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 15:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C64B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=NpUjcD7K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=Kek60dsaRqC1kAfNEAK1v+LYcDRRC6SrGqXHq0zHnYw=; b=NpUjcD7Kp9x8BKuA
	50ARjwvCvtSf73IPQkX6X4BU/o9WOs+T6OcZnB012W2CI4WUzTy8Tpc3wEEFe7S3biYuYSh/OlIyl
	tOgQ/ZaYYD+R2lW+rcuQCRiy5yMUzIFOxmHvSrboA6SLNsl0W43Cf99aewb8Kyyg7ictdvkyVZU+y
	pMskGOyEoRK4ikFe8l9ngUh+pdgDjD2M2s5Zw9r9GNBljZCdiKpgPB97VNDX2bQrxmr+EQOko2VpP
	If4z7XitDv+aHIm5oXLMRUdKYX9Q3C2iy/LItGxhME4nkjKqJ5vxqiI3cIFWJnPEEk2eoYS67FjcU
	fG0IX1an062Jox0Srg==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xjI3q-00000000EIK-2VRj;
	Thu, 31 Dec 2026 15:27:26 +0000
Date: Thu, 31 Dec 2026 15:27:26 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Daniel Palmer <daniel@0x0f.com>, sammy@sammy.net, geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <azZ0XmjoU1BWwQS_@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
 <azWiibkZHDtSAlSe@gallifrey>
 <20261231111407.075434c2@pumpkin>
 <azZEydPxKz1vjJlT@gallifrey>
 <20261231131743.38d4fcc7@pumpkin>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20261231131743.38d4fcc7@pumpkin>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.123+deb13-amd64 (x86_64)
X-Uptime: 15:26:32 up 21:03,  3 users,  load average: 0.00, 0.00, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* David Laight (david.laight.linux@gmail.com) wrote:
> On Thu, 31 Dec 2026 12:04:25 +0000
> "Dr. David Alan Gilbert" <linux@treblig.org> wrote:
> 
> > > Trouble is it doesn't have a PSU, I blew it up trying to get NetBSD to netboot
> > > a few years back.
> > > The 'magic smoke' escaped from the main power FET (open circuit), the part
> > > number didn't seem right for the UK's 240V (+10%) mains voltage.  
> > 
> > Mine was the older version with the voltage select; it took a while to
> > get working after fighting the PSU; see https://www.treblig.org/refurb/sun3/
> 
> There was a voltage select on the case - it just wasn't connected inside.
> I don't remember the psu looking like those you have.
> I think it was just a single PCB.
> I gave it to someone who said they might be able to fix it - but never
> got it back.
> But a modern PSU to generate 5v at 20A will fit in a matchbox.

Ah, in the service manual there's a note about the replacement PSU
coming with a bung to fill the selector hole, perhaps someone before
you didn't bother.

Dave

> David
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
