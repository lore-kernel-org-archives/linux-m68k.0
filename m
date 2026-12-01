Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163060;
	b=27woLObFTAJsxiL0NYc9uVBZDhu+SrJLXyq6gTZkXu+IuMYlHX07xekEqNsUPKuU46Zk
	 d6kPRNEE4MFyWpwl/38WKDZHHd3cGuljM1GfScNZVUjqoZneb3QnnoZ8UvOYIgJ1ERBrr
	 66q2yFbEUtw4Y4OkgFi0CQbgeMKBZI9zT7fDX3R5SwnweVgiBWcy5rBmq/Qf5DJBUNqDf
	 kr8powP9I6aRxX8d3CZwt+9gwcSz1tD7OWkjwAV/JTovYdrSoORZsb5k7AGkkp2HyBi+E
	 s3+yMK7NUnNv+4fHbmNi9yqVaglu7QRtoFH7YgqGZO62wxytcRW78gqaP+geFsE6ZUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
	b=ULMbkKk1kRFI4uzvPkQkCeK1pZFHhU2IlFzZXvuQacnDDEEDykp9542/y47T3tZYMuGZ
	 Yt3Jb4NsyL2M3fG+4Af+5PNVtXSdrG2fq8Bu2PMvEgw91b/bW36sPSVYZMfjgj6YZXNFu
	 An32Y769vqByqy/D8Oskx7zmN+qj22iJYcMNnDVDk4dvNn3PUKGceZ9S7NdK4hhicpuvH
	 ueXRIvNmCGqPyHy3MiDK86Q0ajzjfznphUVwApQiBdTJETUcEtiGJXxGivycflspWGb62
	 WtteaIm+zLnbZF6Q0UbGUaAroJCt/pe54BwRJuO0NH3Oh0y+snaO2f35+b3sMALRFQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Wn7equpU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B491606A320
	for <linux-m68k@vger.kernel.org>; Tue,  1 Dec 2026 22:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B491606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Wn7equpU
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5b910c838so2665098c88.1
        for <linux-m68k@vger.kernel.org>; Tue, 01 Dec 2026 14:10:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163058; cv=none;
        d=google.com; s=arc-20260327;
        b=XIUgyPBA/565i3UZSiXAgJvxLnnFve/s1qilkWk9clLMiJwHSh6FlaYvPe0VhrKpvW
         9XZZ37Aa0E1L++mdi12RaNv+TGzbFt8JZ94H+jeWPbq8WfFdCOTlmy55sneCJpiYC5fn
         7qf87Zsz94+55wpQUgrx0DlD/ddN78B/zYhW3GwtDWRDnjw/I12hZR9YGrANiNYtEWxm
         HA1mVNxK5xU1bV/cQyCBI+8tuxuKnHwT5K2oi3ltZrWnXh9qRWrRAjtBGP3zsKG8dWHj
         +jPVglMLIWm8lUDrYVKMgiCMPIQK2QcnDBnwXIttLiyYVi9IuH6o4uIQpdz/d6SrWg6i
         sHgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        fh=3fcynVu9LYPGv4x8C9RTUE2bGvERHx1bZnNFor1UUDk=;
        b=OjSJ+phwGwymKfj41PCsimuLDw0dhsmbhHbRmDqh/5gU/xJt6SEsGUWBNpztD0fR/b
         kSHvMqLuZlijS3D/dEeG7v4WeO+AtWT4hfPb1y481cnMVpTJihnc5GxkJOkqIyOqmx2G
         QLNZMPkV4T+lv8dTpsETdIRYWeos5ZV9c2XsOM5uv/GnJq9zcKKNRAzM+AHGNKCnir/g
         jXEtoJo3j7UJgDe1dsftjr03ZbMBYl/vtdnrAxqE8DZvYabR5W8oeEffUfoeb34gNgWf
         onnidduYRkuBocb87JyLU0BkDLnDqsQR6jxFCYrrRAbGFYMrUAWdQHZ6jve16uuSG0rG
         Af5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796163058; x=1796767858; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        b=Wn7equpUW6JWNpjUZlhsqiijLVg5JI7enKImMTBbUlKSlTu5+ZNo8gA9t0yZ188vVp
         MERtP9Nlw9Qox37P035zfqYWQKjm9YHhPpcXFKQok9LZIwdbkTZDiZ99SFqHORGQQ0wU
         b4EDhD3KHIvTQ3dLAXuf09hxMkLoFAoLXmhXk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163058; x=1796767858;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        b=pVcI0/saniy2yFfiN0sh4PNdFQ5SD8v0fEAnPILpzK/fw2ZhemU8mUgmBcapcMxCgX
         JmBhHosNYKbVAREEvY/J1zezZbEvHCiD1vczKx95KGkgohU+YbssWKxyMQkbYdr/dnnt
         aGMzhFrzvAFjbnzQ3HEhPTwMmHw+yMXfZnd6Gh36zM64ynjuH1iQ0k4//6kBMAn6/Hcj
         QIi02Y0EeRXMrlJQrd37cZmK0zJ4rQJckgGqUzfvFYgQhtDxMtLC6E85m1pdFgPzb2IN
         L/KOP7vZG67YiSq2ET8PpMS/8zOneprNe4bAagcTTp3HvweOuaSEsJFl5nve1rdt3B4a
         z72A==
X-Forwarded-Encrypted: i=1; AL+hErG64gidXO15JdSDUjBQ4cm5HjuJO5i0Df2AGrM9AN6exulUXdrvPld6Gg6pWZspNYUwLw+ffIH9lPFm@vger.kernel.org
X-Gm-Message-State: APuU4Z8bRl14tEsFuBjkJEEYsJMgYrXbwzR6fRUO7rZiZhTGRfTWF35m
	MAQVvvPsuFK7SmrNdlpmqAKm0k9s/eIMlJCOymSTqGxfzLaaI2M+db6cyGFSm5Q7MbLDTAeOUXo
	JO8JVblZGoGJagqp3MlVfE2R5LBR1fAK5LPsgLsB6XQ==
X-Gm-Gg: AZFdTZdDXnkzy2MFXatS5yUQ6Hr0OAX5zID3NacETrOxZ1DVDwnyD9mQz13zqGIDYBA
	j+5byF+XzvCLSmTrdB8asvkauhloOeueZ+BVzOjJI0q5OW1c3avE7Y2XGV0/dvOw6AZG7wPOriy
	a4+cXsHUaPq6okpo/ti+bHjskMvQpwIKHayxq0swiwhnv1utqELVTeRpcEr9VgHU02QdUbgI4Ks
	80PVdcXaWWw7egx9Jyw/shj9aNgaSP3HhfkADGPGz3RBCP4siswGqZXq0N5IZYkNnGj7hHJPzNv
	Z/cnWXxnsYAf6OfOoKdA5g/S5nxlYoCqELCIMCp/nW/FTZ9p4x6fNm/T90WOYTMCMHHy6Q/5ngF
	ScqxvkjHN5uhIrgtdeOzaFy+rwX+usKUp0Xn56/5e
X-Received: by 2002:a05:7022:ea8d:b0:1ae:59d6:91d7 with SMTP id
 a92af1059eb24-1b5568eebafmr33825097c88.40.1796163058024; Tue, 01 Dec 2026
 14:10:58 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201164021.1170152-1-linux-dev@morknet.de>
In-Reply-To: <20261201164021.1170152-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Wed, 2 Dec 2026 07:10:46 +0900
X-Gm-Features: Aa3M54r9puh2RZnGbrk9pWr_UYeybop54jPV4RC1s0r9MZcToC01ooS1eCp-fOg
Message-ID: <CAFr9PXkFaigV91hEAigLa+pgVV_52SyvxHPLCFM=DLY-Ht4r+Q@mail.gmail.com>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Wed, 2 Dec 2026 at 01:40, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
> input_report_key(). As a result incorrect key codes were transmitted to
> libinput and the input event framework, while a remapping was
> simultaneously being performed for the VT console via
> amikbd_init_console_keymaps().

I had he same-ish patch in my tree. For me the keyboard mostly worked
but pressing ESC sent F10 or something instead which made it
impossible to get into the menu for Quake and play the game :).
I pulled your patch and tested Quake still works so:

Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000
