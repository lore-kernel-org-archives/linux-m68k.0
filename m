Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129130;
	b=002b4bJQx5+uGGreiB5E8KEHfWqs0fq+rwA4+4kCgkZ7jAWmCMHDDSgrYpIWBBzcZlRP
	 z5NhhwDUzRecxoVXrOoCZ6uG0ZMLZnskvTzEFjrBxNoKh73LfwW05q4x+ugw/AmFkLwgF
	 G0lNHqdPzXTcA90WPUBX8qPxe8CboN5MkcvxEBjkcSA5A/LZ5QqqFY+85tufJDMkZGk49
	 PF+WbYAqfun1XyFSl0lo80EXu5BDsk/BCpHbqHRGfpQWGWopKb4Og1uh+3PY81siQrD+N
	 btxShtCUTeqpCTn6+C9/5rZ4OyJHN9S4dHXad0tctrUj+hNUXWktG+InDVNc0qieoYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129130;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oZTB7yh2hXkf6rt4QiUm0JDTfgmWUacl6uB7nOYkPP4=;
	b=VM6LUZU0TANijCBipFHEkHQ3CIS6pmiUl7WlWrfAOTvS39q1o8hNIMdlO6SUZAh4tJxl
	 U5h6l8vgSxvls7g+LR74NbNveDbNwioJVrvrvH1o7BevlkvpXCLibniQBIZr8Cnj1k+oc
	 iPJG78a1pZFAbVDRizp7ndP1IQ29gD5neumAzk51KTdgDlRUVLozmxd2+BQIU2g2duaKu
	 3GOPVeTeAMV2wv8DQL9wwpY/l0koxnEUxuP6cDV6EZIAdZ2Fhyc6zqDBh+OAzbAgzEy+n
	 Zd62+rwLDdSe3BpB0pv8t3Cj4djHQRCihMamLJ8IR0saOwDOMsusoFs/HfL59sEbcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZQhDgFTs;
	arc=none smtp.remote-ip=95.215.58.105
Received: from out-105.mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E9F606A31A
	for <linux-m68k@lists.linux-m68k.org>; Thu, 24 Dec 2026 16:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZQhDgFTs
X-Envelope-To: linux-m68k@lists.linux-m68k.org
DKIM-Signature: a=rsa-sha256; bh=cqTKWVnXgZCzKhFm13AKfWXTYjxDulMBMGZrNSVf5HI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798129126; v=1; x=1798733926;
 b=ZQhDgFTsybuIYwX3qxAItl6hCsAJAI3DQnI2alg/109LBeGXR1u9Bbdcz1H8W7uEQDhFrXl3
 c9YGxvnd5kFxnRpTSO5tFdA3BVVUksU0lb47imKVftDijJGpY7/IMipvSEO2oUBcdEkKZe0mc6n
 gkCT/RRcI4biKyw7jcQRE2pY=
X-Envelope-To: linux-m68k@lists.linux-m68k.org
Received: by smtp.migadu.com with ESMTPS id be61db36e1e5f41f;
	Thu, 24 Dec 2026 16:18:46 +0000
X-Mizu-Trace-ID: be61db36e1e5f41f
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 16:18:44 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: visitorckw@gmail.com
CC: geert@linux-m68k.org, linux-kernel@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, wangyang25@otcaix.iscas.ac.cn
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_m68k=3A_add_=22memory=22_clobb?=
 =?US-ASCII?Q?er_to_arch=5Fatomic=5F*=5Freturn/fetch_asm?=
In-Reply-To: <ay1FMCgoOU9QkMaX@google.com>
Message-ID: <C45D07DA-4DF3-4FBA-B981-42287B50135F@linux.dev>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 24 December 2026 16:15:44 GMT, Kuan-Wei Chiu <visitorckw@gmail.com>
wrote:
>On Mon, Dec 21, 2026 at 09:30:27AM -0000, wangyang wrote:
>> Under CONFIG_RMW_INSNS, the CAS loops in arch_atomic_##op##_return() and
>> arch_atomic_fetch_##op() list "+m" (*v) but omit a "memory" clobber.
>> Because Linux's value-returning atomic RMW APIs act as full memory
>> barriers (including compiler ordering against unrelated memory accesses
>> observed from interrupt handlers), add "memory" to both clobber lists,
>> matching __arch_xchg() in arch/m68k/include/asm/cmpxchg.h.
>> 
>> Not build- or runtime-tested on m68k hardware (verified patch context
>> against current mainline).
>
>I believe maintainers expect all patches to be tested. At the very
>least, they should pass build testing, and ideally, they should be run
>verified in a real environment.

He pulled this stunt in powerPC u-boot too:

https://lore.kernel.org/all/8D5B5EB8-3CAC-47A5-A304-FB068645CE7C@linux.dev/

What a shock, same exact patch type, adding a memory clobber, also, tom
had a bit to say:

https://lore.kernel.org/all/20261222181921.GH7757@bill-the-cat/


So itll be your decision whether you take it or not.

>
>Regards,
>Kuan-Wei
>
>> 
>> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
>> ---
>> diff --git a/arch/m68k/include/asm/atomic.h
>b/arch/m68k/include/asm/atomic.h
>> --- a/arch/m68k/include/asm/atomic.h
>> +++ b/arch/m68k/include/asm/atomic.h
>> @@ -48,7 +48,8 @@
>>  			"	casl %2,%1,%0\n"			\
>>  			"	jne 1b"					\
>>  			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
>> -			: "di" (i), "2" (arch_atomic_read(v)));		\
>> +			: "di" (i), "2" (arch_atomic_read(v))		\
>> +			: "memory");					\
>>  	return t;							\
>>  }
>>  
>> @@ -63,7 +64,8 @@
>>  			"	casl %2,%1,%0\n"			\
>>  			"	jne 1b"					\
>>  			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
>> -			: "di" (i), "2" (arch_atomic_read(v)));		\
>> +			: "di" (i), "2" (arch_atomic_read(v))		\
>> +			: "memory");					\
>>  	return tmp;							\
>>  }
>>  
>> 
>> 
>
>

--- Thanks!
