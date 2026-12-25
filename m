Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167406;
	b=Hy1p+UtnhEF8UG+K9d82ts6ONXiFM/g6I2JbLCzvXQHbv+wQ7YFBUWz6viGEoQTzhMZi
	 ynGNil54Vciava6UtTeEyL95nawrwYmpLb2w7kBO0qBV2PhtU/gkdXE33j5byvso1M9n1
	 ORyBXUgpi8gKi/I9XR4+fiEz56v6pyGlK6yYBnEjyDcb5bU6SThE+C35wuKiBOl8fXa2i
	 jLBketno7XUj3Q99TXq1AQRfQyaAt+aorKHE4UCJi1ZqdkOsDQ9lkPGF6RsqNKZ5DTj7b
	 ZAzhebDJ7uhg3eQghyxVthoT21JAfVdWJrIuT6EGYqQvA3nFog8rdrUW4gik3Azbg2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167406;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=GTXa2DJ3dkoLveIoIKRHB4/jO9lBw3dkdWd7iUXmwgI=;
	b=fjmRMMflfZe7G2jW3zJpfDhQke90PO2GYQfCO/tpBvCNRtwTUO9EstigyCWK43npnDTT
	 DFnabixdogLN/RAWUX3Y4LWZlGp33cCO5yChvDJCSdhWTVhqnENzn2S8DudnZK2NDzqej
	 AEPNRkSOAfyJBjs8ikyAyd2CFwnBAdfp+vDb+PhU2+wa4J5K2Y7H3hyEgYZA6TUXaSO17
	 DYEVmNwUgTbE1+McvvynbdG9JGkiK6cblTcydMJxl3eVDyCzOiLy8UbIxruitFpy8fw1G
	 n/nlfoXipIdgo9WrfePwkqUqBChI8EjUv65PbrWvK5uGpKgBK10jH3PVYuRKnWmU5fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D495C606A31A
	for <linux-m68k@lists.linux-m68k.org>; Fri, 25 Dec 2026 02:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D495C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowAAn7exn2y1rVZXBAA--.8756S2;
	Fri, 25 Dec 2026 10:56:39 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Kuan-Wei Chiu <visitorckw@gmail.com>, Daniel Palmer <daniel@0x0f.com>,
 Bradley Morgan <bradley.morgan@linux.dev>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] m68k: add "memory" clobber to CONFIG_RMW_INSNS atomic and
 cmpxchg asm
Date: Fri, 25 Dec 2026 10:56:39 +0800
Message-ID: <179816739937.3834036.11569809351645487445@otcaix.iscas.ac.cn>
In-Reply-To:
 <CAFr9PX=u7JqPDmHWk1hAwvxXgWKSRU5gcWRcdY9nQdHLwyK2kQ@mail.gmail.com>
References: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn>
 <ay1FMCgoOU9QkMaX@google.com>
 <CAFr9PX=u7JqPDmHWk1hAwvxXgWKSRU5gcWRcdY9nQdHLwyK2kQ@mail.gmail.com>
 <179816558962.3764100.2664548409042475584@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:qwCowAAn7exn2y1rVZXBAA--.8756S2
X-Coremail-Antispam: 1UD129KBjvJXoWxArWDJF4UAFWUJF1rAryftFb_yoWrZF17pa
	97Ar4kKFWruFn7uryDuw1DuF45X3ZFvryj9rWYyr98ZFnrKr4UJ3Z5Aa429ry5JayIvF10
	yFWIgFyF9r1vqFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Fb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7Cj
	xVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7IU8t5r7UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Under CONFIG_RMW_INSNS, the inline assembly in arch_atomic_##op##_return()
and arch_atomic_fetch_##op() (arch/m68k/include/asm/atomic.h) and in
__cmpxchg() (arch/m68k/include/asm/cmpxchg.h) lists "+m" (*v) or
"=3Dm" (*(type *)p) without a "memory" clobber.

Linux's value-returning atomic RMW APIs imply a full memory barrier
(at least a compiler barrier() on !CONFIG_SMP per
Documentation/atomic_t.txt), matching __arch_xchg() in
arch/m68k/include/asm/cmpxchg.h and the !CONFIG_RMW_INSNS
local_irq_save()/local_irq_restore() fallback in atomic.h. Moreover,
CONFIG_RMW_INSNS selects ARCH_HAVE_NMI_SAFE_CMPXCHG, so an IRQ/NMI
handler can update another field of the same structure concurrently with
these primitives.

Without a "memory" clobber, m68k-linux-gnu-gcc 13.3.0
(-m68040 -O2 -fno-strict-aliasing) folds repeated reads of a non-aliasing
struct field across arch_atomic_add_return(), arch_atomic_fetch_add(),
and __cmpxchg():

  struct dev_ring { atomic_t refcnt; long status; };
  long f(struct dev_ring *r) {
      long a =3D r->status;
      arch_atomic_add_return(1, &r->refcnt);
      long b =3D r->status;
      return a + b;
  }

  Before:                          After:
    move.l 4(%a0),%d0                move.l 4(%a0),%d0
    ... casl %d1,%d2,(%a0) ...       ... casl %d1,%d2,(%a0) ...
    add.l %d0,%d0                    add.l 4(%a0),%d0

Build-tested with m68k-linux-gnu-gcc 13.3.0 (ARCH=3Dm68k, virt_defconfig
plus CONFIG_ADVANCED=3Dy and CONFIG_RMW_INSNS=3Dy) across 33 core kernel
objects (kernel/locking/, kernel/irq/, kernel/rcu/, kernel/futex/,
kernel/workqueue.o, kernel/sched/core.o, mm/{slub,page_alloc,filemap}.o,
fs/{inode,dcache}.o, lib/refcount.o; 192 casl instructions emitted,
0 warnings/errors). Comparing before/after objdump on those 33 objects
shows 2 real codegen changes where GCC previously cached a field across
casl and now reloads it:
- kernel/locking/rwsem.o (rwsem_mark_wake, atomic_long_fetch_add):
  `move.l %a0,%d0` -> `move.l (8,%a4),%d0`
- fs/inode.o (inode_set_ctime_current, try_cmpxchg):
  reloads local `now.tv_nsec` around `casl`
(Both specific call sites are protected by wait_lock / stack locality,
and runtime execution on m68k hardware was not tested.)

Add "memory" to the clobber lists of all three CONFIG_RMW_INSNS
implementations.

Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
v1 -> v2:
- Built and verified with m68k-linux-gnu-gcc 13.3.0 under
  CONFIG_ADVANCED=3Dy + CONFIG_RMW_INSNS=3Dy (both standalone reproducer
  and 33 real kernel objects) and added concrete before/after assembly.
- Folded the matching CONFIG_RMW_INSNS __cmpxchg() clobbers in
  arch/m68k/include/asm/cmpxchg.h into this patch.

diff --git a/arch/m68k/include/asm/atomic.h b/arch/m68k/include/asm/atomic.h
index 4bfbc25f6..bd5bf30fd 100644
--- a/arch/m68k/include/asm/atomic.h
+++ b/arch/m68k/include/asm/atomic.h
@@ -48,7 +48,8 @@ static inline int arch_atomic_##op##_return(int i, atomic_t=
 *v)		\
 			"	casl %2,%1,%0\n"			\
 			"	jne 1b"					\
 			: "+m" (*v), "=3D&d" (t), "=3D&d" (tmp)		\
-			: "di" (i), "2" (arch_atomic_read(v)));		\
+			: "di" (i), "2" (arch_atomic_read(v))		\
+			: "memory");					\
 	return t;							\
 }
=20
@@ -63,7 +64,8 @@ static inline int arch_atomic_fetch_##op(int i, atomic_t *v=
)		\
 			"	casl %2,%1,%0\n"			\
 			"	jne 1b"					\
 			: "+m" (*v), "=3D&d" (t), "=3D&d" (tmp)		\
-			: "di" (i), "2" (arch_atomic_read(v)));		\
+			: "di" (i), "2" (arch_atomic_read(v))		\
+			: "memory");					\
 	return tmp;							\
 }
=20
diff --git a/arch/m68k/include/asm/cmpxchg.h b/arch/m68k/include/asm/cmpxchg.h
index 71fbe5c5c..db96aa344 100644
--- a/arch/m68k/include/asm/cmpxchg.h
+++ b/arch/m68k/include/asm/cmpxchg.h
@@ -93,17 +93,20 @@ static inline unsigned long __cmpxchg(volatile void *p, u=
nsigned long old,
 	case 1:
 		__asm__ __volatile__ ("casb %0,%2,%1"
 				      : "=3Dd" (old), "=3Dm" (*(char *)p)
-				      : "d" (new), "0" (old), "m" (*(char *)p));
+				      : "d" (new), "0" (old), "m" (*(char *)p)
+				      : "memory");
 		break;
 	case 2:
 		__asm__ __volatile__ ("casw %0,%2,%1"
 				      : "=3Dd" (old), "=3Dm" (*(short *)p)
-				      : "d" (new), "0" (old), "m" (*(short *)p));
+				      : "d" (new), "0" (old), "m" (*(short *)p)
+				      : "memory");
 		break;
 	case 4:
 		__asm__ __volatile__ ("casl %0,%2,%1"
 				      : "=3Dd" (old), "=3Dm" (*(int *)p)
-				      : "d" (new), "0" (old), "m" (*(int *)p));
+				      : "d" (new), "0" (old), "m" (*(int *)p)
+				      : "memory");
 		break;
 	default:
 		old =3D __invalid_cmpxchg_size(p, old, new, size);

