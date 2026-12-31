Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677139;
	b=iTqKPJg0zJcTOSrID8QpZqEjcOayUhwTLemPrW8C0fvt+9a80yYPeZz0c+rUynPxaE0T
	 8lfgvxx7wTehmP63ixcJuQWU/j0iK5zxJcJ4I3mlir4fLBh5uh8StwJxf+8QJODs3bRL1
	 9LrANY5E+SFjTwhVRzOmZxTaC+94qStjhB7MnSBES4gbYCI/0x/p6xlaBfB4F6XQ008xZ
	 /vjwX4Ju97gOUojVtT9Ql7S/aqf3cxU6FNKrVUrH8tArEkozpZjgddUrfEwT0rF6TNIG4
	 XNr+J9UxzGuckh8KGVYpXYR4kwp+jyNTjdTL8W8fqpJBt9Cg4QRSYPnIbDnz5lmDYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677139;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Chocolate:X-Operating-System:X-Uptime:User-Agent;
	bh=hmYRhpDP8w7RQnx6IKrGg5+QKlOZ2GIgzowcgdM3UEM=;
	b=Z3lDZFG8VblmfoeJg0HLgJYyznfuirOz3PcSt7BlYb8zKQBYQtG4Sk+fRIMoc8EC/Gid
	 SXVgzy7IH5tH3gt1ocWuCBkNJy7S6jPZkJgdo5js4Iyh1jXLAFyv28yrUmBB1JjunRS/P
	 +EgFHZVRGMfgivrDwxtaWVom2TRu/sihdWqAEgF40V1tVT641xhM8gw+YsK8X78wAJKbC
	 gPlrpUfTlwZX+/DM/9VyundaEDKyyUNdsFWL87z6vNN9ad0Odm2Pt0aZEom8GCBJlmV6s
	 X1+gG+Jf4GNy4wpAPCDsRf7NnafjFNxKm8neFCLj4gcy05559M3EHGUDKKEvQ8Ccv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=VQXfH+uA;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB43A606A31F;
	Thu, 31 Dec 2026 00:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB43A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=VQXfH+uA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=hmYRhpDP8w7RQnx6IKrGg5+QKlOZ2GIgzowcgdM3UEM=; b=VQXfH+uACajdPz8/
	cTplAVZLFb8cntF0ApeSutzIQeHIRcpJW9FxNEgZjYMv2yUe5p+37KjWB/YiqUNIYPZTLmTZZ6Ii2
	iNNPOCnB4NkqFjpJMh1/eC6DITnp7p9jW0qSNj/0QzgdCBbXkCRlp0xorcTqShWnbah35mnSO/Yx5
	e8Yq7PcX2Njep7ctc24awR3PbliWmWPolY4haOl+KAyfviGXQZ2BnynIRn2QiG6Wm+B5i9Tg2/Jt9
	TUJTPJLW2NjHX0rTFBFxKwRUk/vNCpsgwoSKWG6eI+idf3LbZQNYPlNBnhgkljdJcXh3rxW5nlqar
	eCVLVv4QDR4Jrmy6xg==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xj45R-000000004Sm-47jD;
	Thu, 31 Dec 2026 00:32:09 +0000
Date: Thu, 31 Dec 2026 00:32:09 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: Daniel Palmer <daniel@0x0f.com>
Cc: sammy@sammy.net, geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <azWiibkZHDtSAlSe@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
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
In-Reply-To: <20260924111851.3501100-1-daniel@0x0f.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.123+deb13-amd64 (x86_64)
X-Uptime: 00:15:38 up  5:52,  3 users,  load average: 0.03, 0.02, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* Daniel Palmer (daniel@0x0f.com) wrote:

Hi Daniel,

> Short version: Have a QEMU fork that can emulate all of the supported
> m68k machines via the magic of LLM. LLM also fixed the ones that had
> bit rotten. This series makes sun3 work again. Commits are cleaned
> up but I have intentially left most of the comments intact as the LLM
> debugged it not me.

Nice! I've just booted this on one of my real Sun 3/60s (log at bottom).
So,

Tested-by: Dr. David Alan Gilbert <linux@treblig.org>

Some questions below:

> Longer version:
> 
> I am reworking some stuff in my m68k tree and have added SMP etc.
> I wanted something to test I haven't regressed all of the other
> machines so I gave claude the qemu and kernel sources and told
> it "emulate all of the supported m68k machines, try to boot
> their native OS first, netbsd if there is a port and then linux."
> 
> It took a few weeks from what I remember (emulating 030 macs is
> hard apparently...) but it was able to do it mostly. Some of the
> natives OSes use the MMU in weird ways and it gave up trying to
> model some of that in QEMU. It's pretty sure it can boot Linux
> on anything with an m68k CPU now. It even created Palm Pilot
> emulators and tested the 68000 Palm Pilot support.
> 
> While doing the QEMU work it also fixed up some of the machines
> so they work again.

Is this a separate qemu from:
https://github.com/MelkhiorVintageComputing/qemu-sun3

That's the one I've been using the last few days and some of that
was posted to the upstream qemu (but I don't think has done
in yet).
(I'd spent the last few days hand finding the memblock_ fix 
and was stuck on the min/max_low_pfn when I found your patch!)

> I sent a patch for Apollo a few weeks ago.
> 
> This series fixes sun3 to the point you should be able to get
> something to print out over serial.

Yep.

> With some further patches to add a real serial driver and
> it gets to my nolibc based userspace:
> https://gist.github.com/fifteenhex/e97322216d5e85e7a54a2adfcba08e32
> 
> The real serial driver is a lot of code so I have kept that
> out of this series.

Do you have a git with your other patches in - do you have just the
serial or anything else?

What config and bootloader have you been using?
I've been using Sammy's 2006 build of netboot and found out the hard way
that it crashes if the kernel size is bigger than about 2.2MB; and it
took me a while to boil the config down until it fits.
I see you have compressed kernel patches for other 68k, are you using
that here or booting a different way?

Now, to find a userspace!

Here's the real hardware boot log (Note the 4.55 Bogomips!!)

Thanks again,

Dave

Auto-boot in progress...

EEPROM boot device...le(0,0,0) 
Using IP Address 192.168.68.34 = C0A84422
Booting from tftp server at 192.168.68.10 = C0A8440A
Downloaded 27324 bytes from tftp server.

>> Linux/sun3 netboot [05/11/2006]
Using IP Address 192.168.68.34 = C0A84422
net_open: client addr: 192.168.68.34
net_open: client name: neutron
net_open: subnet mask: 255.255.255.0
net_open: net gateway: 192.168.68.1
net_open: server addr: 192.168.68.10
net_open: server path: /export/neutron/linux-root
netboot: trying vmlinux
4496104Invalid Page Bus Error:
  Vaddr: 0823F86D, Paddr: 0000186D, Type 0, Write, FC 5, Size 1 at 002408EA
>
>
>b le()
Boot: le(0,0,0) 
Using IP Address 192.168.68.34 = C0A84422
Booting from tftp server at 192.168.68.10 = C0A8440A
Downloaded 27324 bytes from tftp server.

>> Linux/sun3 netboot [05/11/2006]
Using IP Address 192.168.68.34 = C0A84422
net_open: client addr: 192.168.68.34
net_open: client name: neutron
net_open: subnet mask: 255.255.255.0
net_open: net gateway: 192.168.68.1
net_open: server addr: 192.168.68.10
net_open: server path: /export/neutron/linux-root
netboot: trying vmlinux
1979216+208008+62105=0x2261b0
shnum 15
end: 0x225f21
Starting program at 0x2000
Linux version 7.4.0-rc7-sun3dg20261216-00061-geff71fa73fbe (dg@dalek) (m68k-linux-gnu-gcc (GCC) 16.2.1 20260819 (Red Hat Cross 16.2.1-1), GNU ld version 2.47.20260726) #91 Wed Dec 30 23:57:58 GMT 2026
printk: legacy bootconsole [sun3prom0] enabled
ARCH: SUN3
TYPE: Sun 3/60
Ethernet address: 08:00:20:00:fb:2f
mapped: vaddr=fd00000 [fe] pte=e000fc00 [1f800000 vws--- memory]
mapped: vaddr=fd20000 [fd] pte=e000fc10 [1f820000 vws--- memory]
mapped: vaddr=fd40000 [fc] pte=e000fc20 [1f840000 vws--- memory]
mapped: vaddr=fd60000 [fb] pte=e000fc30 [1f860000 vws--- memory]
mapped: vaddr=fd80000 [fa] pte=e000fc40 [1f880000 vws--- memory]
mapped: vaddr=fda0000 [f9] pte=e000fc50 [1f8a0000 vws--- memory]
mapped: vaddr=fdc0000 [f8] pte=e000fc60 [1f8c0000 vws--- memory]
mapped: vaddr=fde0000 [f7] pte=e000fc70 [1f8e0000 vws--- memory]
mapped: vaddr=fe00000 [f6] pte=e7000000 [0000000 vws-am io]
mapped: vaddr=fe20000 [f5] pte=c300f800 [1f000000 vw--am memory]
mapped: vaddr=fe40000 [f4] pte=f300f810 [1f020000 vwsxam memory]
mapped: vaddr=fe60000 [f3] pte=d30009ff [13fe000 vw-xam memory]
mapped: vaddr=fe80000 [f2] pte=e300fa00 [1f400000 vws-am memory]
mapped: vaddr=fea0000 [f1] pte=e300fb00 [1f600000 vws-am memory]
mapped: vaddr=fee0000 [ef] pte=20000000 [0000000 --s--- memory]
mapped: vaddr=ff00000 [10] pte=c3000100 [0200000 vw--am memory]
mapped: vaddr=ff20000 [11] pte=c3000110 [0220000 vw--am memory]
mapped: vaddr=ff40000 [12] pte=c3000120 [0240000 vw--am memory]
mapped: vaddr=ff60000 [13] pte=c0000130 [0260000 vw---- memory]
mapped: vaddr=ff80000 [14] pte=c0000140 [0280000 vw---- memory]
mapped: vaddr=ffa0000 [15] pte=c0000150 [02a0000 vw---- memory]
mapped: vaddr=ffc0000 [16] pte=c0000160 [02c0000 vw---- memory]
mapped: vaddr=ffe0000 [f0] pte=f7000090 [0120000 vwsxam io]
Zone ranges:
  DMA      [mem 0x0000000000000000-0x00000000013fbfff]
  Normal   empty
Movable zone start for each node
Early memory node ranges
  node   0: [mem 0x0000000000000000-0x00000000013fbfff]
Initmem setup node 0 [mem 0x0000000000000000-0x00000000013fbfff]
Kernel command line: 
printk: log buffer data + meta data: 8192 + 25600 = 33792 bytes
Dentry cache hash table entries: 4096 (order: 1, 16384 bytes, linear)
Inode-cache hash table entries: 2048 (order: 0, 8192 bytes, linear)
Sorting __ex_table...
Built 1 zonelists, mobility grouping off.  Total pages: 2558
mem auto-init: stack:all(zero), heap alloc:off, heap free:off
SLUB: HWalign=16, Order=0-1, MinObjects=0, CPUs=1, Nodes=1
NR_IRQS: 200
Couldn't register vec255 interrupt
clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604462750000 ns
Calibrating delay loop... 4.55 BogoMIPS (lpj=22784)
pid_max: default: 32768 minimum: 301
Mount-cache hash table entries: 2048 (order: 0, 8192 bytes, linear)
Mountpoint-cache hash table entries: 2048 (order: 0, 8192 bytes, linear)
VFS: Finished mounting rootfs on nullfs
Memory: 17720K/20464K available (1736K kernel code, 114K rwdata, 192K rodata, 88K init, 55K bss, 2376K reserved, 0K cma-reserved)
devtmpfs: initialized
posixtimers hash table entries: 512 (order: 0, 2048 bytes, linear)
futex hash table entries: 256 (3072 bytes on 1 NUMA nodes, total 3 KiB, linear).
NET: Registered PF_NETLINK/PF_ROUTE protocol family
NET: Registered PF_INET protocol family
IP idents hash table entries: 2048 (order: 1, 16384 bytes, linear)
tcp_listen_portaddr_hash hash table entries: 2048 (order: 0, 8192 bytes, linear)
TCP established hash table entries: 2048 (order: 0, 8192 bytes, linear)
TCP bind hash table entries: 2048 (order: 1, 16384 bytes, linear)
TCP: Hash tables configured (established 2048 bind 2048)
UDP hash table entries: 256 (order: 0, 8192 bytes, linear)
NET: Registered PF_UNIX/PF_LOCAL protocol family
workingset: timestamp_bits=30 (anon: 25) max_order=12 bucket_order=0 (anon: 0)
eth%d: SUN3 Lance at io 0xf800000, mem 0xffd0000, irq 3, hwaddr 
08:00:20:00:fb:2f
sun3lance.c: v1.2 1/12/2001  Sam Creasey (sammy@sammy.net)
NET: Registered PF_PACKET protocol family
Warning: unable to open an initial console.
devtmpfs: mounted
VFS: Failed to pivot into new rootfs
This architecture does not have kernel memory protection.
Run /sbin/init as init process
Run /etc/init as init process
Run /bin/init as init process
Run /bin/sh as init process
Kernel panic - not syncing: No working init found.  Try passing init= option to kernel. See Linux Documentation/admin-guide/init.rst for guidance.
---[ end Kernel panic - not syncing: No working init found.  Try passing init= option to kernel. See Linux Documentation/admin-guide/init.rst for guidance. ]---

> Daniel Palmer (2):
>   m68k: sun3: register RAM with memblock and set the low pfn limits
>   m68k: sun3: add an early boot console over the PROM
> 
>  arch/m68k/sun3/config.c | 46 +++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 46 insertions(+)
> 
> -- 
> 2.55.0
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
