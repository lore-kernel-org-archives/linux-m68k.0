Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259496;
	b=spMqdtWTVduEoG5kyfRqsb5VhcHKg0q1bSO51BsDvx2aL0M8slmd1haZaJh8H8oMyX1h
	 Ei44YhMrdz7FoCU13te1+ZmV5XuucGeI1Wj5Ncw1R3RAJpPpP4RWWZg7qPTuJj0SZ+jM/
	 HIrpGYTvYrfD91HKOOzpB/qSJVf60P7OXawX3DGazLGSlsTmjpbH7YZ8x7Q6KNLN5FMaQ
	 hJxAx+1rjRc59LI+4AOw8oGxc/zdYBZXfCyyDn39ZrDWJcf0pUE0ee37p3xqTC8syBoaY
	 /043Q8rUbKKpmtasVXd/eJk2Q/cihAUl4NzM8qNQPzRv9h5CXpCuH3OeHxA9q+L+o2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Xbx0lkyEH1jdcxoxNWiUBHwzx5Nfc6UsYeAtIegNYWU=;
	b=a0PBDME6ZUIG/mXGqqQ4l7jHGy5eNm5HEylXBqgPAfdWl+2CCD/xOM3uqxvJU0wPvrOP
	 jYLRK4B7WJrbswYEJcn+M7cGEK33r4i2c3ofUb0ZiTV5me/puWA+n2dNeuzVvzgyHZKjV
	 jNhJXCXdssyUNDjyfnjEg0beLulmZ7yiuBnEE3UMSb+VEPkqb/HWev54+ckCxKNBwbNcx
	 O3SR/XIdWkZM7zbXKk8XQH2rJCmqmuwZuoaWx7Aa/p52Pw0PL2eZ+SQbxjQk/x02/qrXZ
	 y5RPe5go4dsgQfjDfJ2Z2hOsIqmj7ldhNLV9m896A5ii78hsvFp1OSyxm2g3oLMvXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXTQamFD;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C1D606A33E
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 14:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C1D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXTQamFD
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B67EF621BB;
	Mon, 14 Dec 2026 14:44:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ADD51F00936;
	Mon, 14 Dec 2026 14:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259495;
	bh=Xbx0lkyEH1jdcxoxNWiUBHwzx5Nfc6UsYeAtIegNYWU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CXTQamFDfunuhnnio4Yhb7RJqbxvPRxcnnZL8H6wn/kVE2/XJkXV4zZmBtEl5ZQ/O
	 GELPk0lqSMbHucPvo9JIz5idZ3FXoftWmag/NrFtDdrsMOlsZoWNtW82RwOQSpRzma
	 YoZMN22Xb0i6E9B6EqkvWpuERDLz6RtKcNM6B7Wf7hx5Pb7NpZ4y9agBTdnhgpHwCb
	 L7tZ2PThx+nVBjBXzUp4R9wpjsRIXi0j/jZf1/40btQJ7Q5RtkFOgTs+dkNw+JPDqg
	 lW7c+g0SjnJi8S+pHoTQZqFBD8ZF81//M7psyDs3WRuxtdpxAdMxa2StcD4vc0lpcg
	 qjwN7R4XJ+BxQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 14:43:56 +0000
Subject: [PATCH v8 6/7] rust: make exports.o depend on the headers
 generated for it
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-build-speedup-v8-6-166975741d62@kernel.org>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
In-Reply-To: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
 Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>, 
 Thomas Renninger <trenn@suse.com>, Shuah Khan <shuah@kernel.org>, 
 "John B. Wyatt IV" <jwyatt@redhat.com>, John Kacur <jkacur@redhat.com>
Cc: ljs@kernel.org, linux-kbuild@vger.kernel.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-pm@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1360; i=ljs@kernel.org;
 h=from:subject:message-id; bh=19Xc0y+KWUOL2pPe/Y3BojjXrN9DHW/cJgclSTiky2k=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVGNYsKQzXK5e2vuXRmJSjtfiH/fZ/3nMs3xznldbqf
 cEla6nTUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgIls/8jwTznA55fdL81ZX2+9
 Wb9wmouCy/0nq4I6zn3cZ2/Ndr530z5GhqN8ffXOf+vL6w7KZHpfO7b6c2bu/Lla0Q1ruzt75rh
 N5QcA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

rust/exports.c includes the exports_*_generated.h listing the symbols of
the core, bindings, kernel and helpers objects, but this is not expressed
in its Makefile.

This worked previously because the headers are always-y targets, and make
prepare built all of the rust crates first, which is an implicit
dependency.

Fix this as it is a dependency of the subsequent commit.

Reviewed-by: Nicolas Schier <n.schier@fritz.com>
Reviewed-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 rust/Makefile | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/rust/Makefile b/rust/Makefile
index 0ac9ab28cc2b..cee016cd8d32 100644
--- a/rust/Makefile
+++ b/rust/Makefile
@@ -728,6 +728,11 @@ endef
 $(obj)/helpers/helpers.o: $(src)/helpers/helpers.c $(recordmcount_source) FORCE
 	+$(call if_changed_rule,rust_cc_library)
 
+# The exported symbol lists are generated from the crates' objects.
+$(obj)/exports.o: $(obj)/exports_core_generated.h \
+    $(obj)/exports_bindings_generated.h $(obj)/exports_kernel_generated.h \
+    $(if $(CONFIG_RUST_INLINE_HELPERS),,$(obj)/exports_helpers_generated.h)
+
 # Disable symbol versioning for exports.o to avoid conflicts with the actual
 # symbol versions generated from Rust objects.
 $(obj)/exports.o: private skip_gendwarfksyms = 1

-- 
2.56.1

