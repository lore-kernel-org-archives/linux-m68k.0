Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789097;
	b=ibvmy8GAl1BRm/xEc1nCxSr30sLWqS9z1uPeppAhGbf8N+fXgmvkfXo1fYgekPgwsX3i
	 pGyIKGX2qenjkdmgiE9L6LcR1WcBo3FyjN3zzPsQfE9LQksS8fR5U31hLgrRc3ylBnjle
	 va0XPqHgZHg6Dh7lBOVAmAfcewMeg9OeeYT17eF1Xz2aZiGthYV++8pI9RZFUVSaxMzzt
	 11q2EXsAbjtWc5ljkAfqaQdww1XuItcHqdm14LnRzK3+ggVfSvHAQGAjlBNgdxK4b3svD
	 dJCduXx+bnIMKpbY4CFClvVu5H1ILAIeT34PVVQJzuWQPpVmJ1DyZX/t06eaGtl1fzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=B2E0189xEcbfXgzRCLhaZYA9wIZaRRXAQTycFncYLB8=;
	b=xSvrfYEGvfXUSRi5PtO6VQW1nV/WNVAuHV0FEb0wIxmmlL+1e6ZNIma34laI8VLRWWIU
	 I781y1Y4B07PMsC7v7lsePgNr2f3H12lm+Oq9y0UrJMOJHtvfJ2/cyZaqS6kVEgJtSA70
	 5qsaOWYP+Yccef3v2t8MKqrU+HlTuQX9FExZu/maXyyKzKpz+VU+QAcwyhvVhLuWBb7ry
	 5mFW/DvSxBKlReffW7luIx5zd7ntXmoSxwVkFrddpXkliuX3/M5jen7s6fSk5v6A5enu5
	 VodG+xkF4iVRHXxPY/AiS11IJIi2EXiagAxBL6tnvo4Nni/g01nFDcOwIINzCixe6rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5sDRmwa;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8C0606A320
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 04:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8C0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5sDRmwa
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so180191eec.0
        for <linux-m68k@lists.linux-m68k.org>; Tue, 08 Dec 2026 20:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789096; x=1797393896; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2E0189xEcbfXgzRCLhaZYA9wIZaRRXAQTycFncYLB8=;
        b=K5sDRmwaQHJnD0f02VZDZt7Qy9PI0EDtIqhGwpYblzvyCSBxtVRuNrrLe8QXyvbqpG
         Lg8t4wrSstYZaNDd/gOM8UqpBW+aq7Rxo600fBsLIoGgb+rGridrXz1VuK1k6wVzJJhJ
         V8PwmDx3rrNl9C07c8ym6cMCdqJROmm6yvDk7ebmuf+BoFSdvUGgeVssahO4kwhIr+0W
         tYguXSBBdq5Bs34QWf63BJMQ5tlpe2XP8w5uyTknsQ9uh8X9gcgfyHaK9eyPYTfAK/8D
         8TOkbyDD37qqaArB/erKKr/r9D2ZkLOIuPh4vJKk0YGiYxo6M84jo6DVkljiYjylV5Q6
         H7aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789096; x=1797393896;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2E0189xEcbfXgzRCLhaZYA9wIZaRRXAQTycFncYLB8=;
        b=uSbdfrZsJ+cUpDgNhowsVjFEx3kTCthHeWQc2lDFPWQRs4SwROjW9fUVsje9xOfMM0
         rFti9s2Xj4NriJVLcb6hQHnR4IsrGY5ROJopvR0SeT7Oz/FbHwY2NJvf/V4KEGsVagO9
         4Pwq9rf9VOw3u8kdwoNnbiLxoZeaX3iPcsBEETyJUExTA0De7OBgue44TirFjB+uiHE5
         rfM70WhI3SC5m7XRn7efaq9pzxBVXyCgVmUD27292XkfnIw9dOCc+PfNldEzDdI4NlB7
         o1Of3K7pCcQKlK84n7RIAo8F6GrTC3ZBOrbL0egCsea0YgvFDHBLp+0u6X5IsMuQhVyL
         BD0Q==
X-Forwarded-Encrypted: i=1; AL+hErF0Dcb/OhqiNEmRC1zBGSgKXjQrEWVpx1D02g7tNZVHbtFMI9RB/i7a7OANT920nEglldttGhvAag8x@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEXMWXWSXeeNlbcEAI/E7REGH8L/Auv8PNdC0KxAga4y9uXdcaJ
	Dl+EZGIoNh/u4eQdTS4c5sHgCC4demF1Yy95NdaHjfHeA8ipN0hrCdCb
X-Gm-Gg: AZFdTZcKOQrg79yQoCLMPQXky9FMp2eLV5UMO3ifTOwb/Fb7JQj9GB+KrCGph8P+/hX
	X87h9FjevGhbmddYrSbyvn0zi56mZ6i/1TcYTX1QtjCiXbymYpdtP3mQmqwQCfclzcZUY/swTWR
	EDThd0vHdoJECkM5f2wE6yHckcdYvLpD7xMIks/ugxSjsS7vHR2NXccS4fqBG8FWs0clC9isFVp
	ze0/W/ZqcN1ohr1DVqA2c7UfXjZ0wicQMOUMmQkMFHVvLQUFsEIl6E0DZYeHBsSLrVFDKfNVf2G
	m//yRx4/6Kgvx8qNT7Cs3qcZm39/RxUmQt9oeCd4lnvuyannWWj92R1PIjQpZ7RKK8YlmzeUpxa
	qdYSkyjD9jQE7XxEmHX6rBHUBQxJ7XRfdpvoJbhmmPoAS1WXVK0bKLtCf76kQL8Sayh5qimtwKq
	JeyXv1617tceSXk2+ZsAzEAOncdEOmQW7aNY/hLOojBd6hC7/3hWDRat2h+mjX8Og4APjE0o9Ba
	wpjMGHv3WWJzavy9I5WQsjy9Am07HGbnqVaSXRVgFVt3VrR7JCSvsR+NG+qag/Usze11YboRtRj
	+3YPt/uv6IQ4bovwc9zJqQL/mBfS83051wCCMJwIXHst/K7GOZJkQ8TPvaV6y43u37dEo6V1fuR
	uhpUwHqNp+es6lzMQaC5lT0Oe5IGvdU9C09QpvkMgwbM7OOWX4IwrkYE8z0MRD6V1ymvpmz8qeK
	0fEMRsudthBQ==
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389bc3af106mr2091206eec.27.1796789095631;
        Tue, 08 Dec 2026 20:04:55 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm2998169eec.4.2026.12.08.20.04.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:04:55 -0800 (PST)
Message-ID: <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
Date: Tue, 8 Dec 2026 20:04:54 -0800
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot compile
 for supported HW since 6.13
To: Finn Thain <fthain@linux-m68k.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Dominik Brodowski <linux@dominikbrodowski.net>, Arnd Bergmann
 <arnd@arndb.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-m68k@lists.linux-m68k.org, netdev@vger.kernel.org,
 Greg Ungerer <gerg@linux-m68k.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
 <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Finn,

Thanks for your response.

On 12/7/26 15:37, Finn Thain wrote:
> 
> On Mon, 7 Dec 2026, Ethan Nelson-Moore wrote:
> 
>> The fact that no one has fixed this indicates that this hardware is not
>> being used anymore.
> 
> Apparently you can't build it, but that means little -- absent A LOT of
> flawed assumptions:
> 
> 1) All users build mainline within 2 years.

There only has to be one person doing so for this to be noticed.

Don't you think that the fact that no user of any of the nine board/CPU 
combinations this driver supports has reported this in the past two 
years suggests no one is using it?

> 2) There is no stable branch that pre-dates the breakage.

To me, the existence of a working stable branch provides an argument 
*for* removing the driver: because kernel 6.12, where it was perhaps 
still working, is supported through CIP until 2035, anyone who happens 
to still be using it can just stick with 6.12.

> 3) Users are unable to fix broken mainline code out-of-tree.

I find it hard to believe that someone would do this without reporting 
the bug, especially since the fix is quite straightforward.

> 4) Mainline users replace hardware when the mainline driver breaks.

In the case of hardware this old (note that newer ColdFire CPUs have 
built-in Ethernet controllers), this assumption seems fairly reasonable.

> 5) Mainline users will not resume using the hardware once the bug is
>     fixed.

When embedded hardware of this age stops working with newer kernels, it 
is often just replaced or left alone on an older kernel.

I understand that arch/m68k is to some extent a retrocomputing 
playground (an idea I empathize with). However, I think shedding some 
dead weight can help it survive in an increasingly fast-paced kernel 
development process. I'm not proposing that support for machines with 
historical and sentimental value, like the Atari or Amiga, be removed. 
The less unused code sticks around, the less code there is to adapt to 
kernel changes (e.g. a potential future requirement that all drivers 
support Device Tree).

Would you be open to removing it, but restoring (and fixing) it if 
someone complains? This process worked for two PCI Ethernet drivers that 
had been thought to be unused but turned out to have users (and to be 
working), fealnx and sundance.

Have a nice day,
Ethan
