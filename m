Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457967;
	b=xwsLjCfUqMFx58mnRJxQeRB0taBRsRJjbH718Vfv7NyIqom8Id6lxSwQyohujMAGvw2Z
	 cuncjzA76bJfsuWXiSfS63/7M3uvUZFTYBXa3hEzYWt1mZ9MG35/ytOSW7vTKolfRMyY+
	 si17zbP40n94Sqz75N0arMXrqaTF5Ed6RdsQ/aLE4v9iMDLvNNDZ+QqqByBUHP+/+merO
	 nQFbIi8Gh3TcaTYk8X6LLcjHARwynFRFep9WXI90HWpDGV6E5OJE+iL7UMHdXq61n2EYD
	 F2QiALUYbOptgYOEv2GPje0By7qVgCcaW91hCSmTEJCoRbUxEMOPL2LISdVGtjXtdFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
	b=D0J/RFp1wMoaXualg/H6tRxxpWq1UVZU+qM0TB+KckWo0Tvq46scUCdMYlUIKMiJxrtz
	 MlhWIZjtOFMd11i8mtvl2/sZBBIxBRaSkjEtQNGDfs2XcJP1pKm9tfr+0bU0H5P6OMA2o
	 uZMTSyvS6Nnfe2nt58bTZ2VLAl5+7ZKqgzYUjbVI4lx1ahQlvyx5CQHx4lJoeIRgCg2F3
	 yu+x7JCEaOg0gzKWY/7gQBvgBgle0euYue+1CO7yELH1Y3z8dr4q+rgwsdpAO/0xz/4dR
	 5lCTbYAUJdd9kT7VmvcW6exCr1U46D49skBqfxoofG1DQJwDI5LfxyEuwtGMD6US6Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfKgcDq6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28463606A686
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 21:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28463606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfKgcDq6
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so1136531fa.2
        for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 13:52:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457965; cv=none;
        d=google.com; s=arc-20260327;
        b=JvDZqoWztN9UmTTh7yV1TyjPQtY3sYvmrHTc/78RIlq0aJ+wyqNFzsRmT+IkBvjuRj
         OuoCq3sxoAv6+b5UdRkMoq2U02P24vf07JK5eUJ3Hfjzv9FplYGStEkxqWv+pIu+tMKY
         mg8qhpgJF+3c9ilDdrz9cTUwToUUuSInoAwEzWMhG7o6ykhgSeJzbG9XMNO7mzOolAuQ
         7SIBbj+qp0Nvx6yknE8jLRBNhN9byatQkaFYbp8QKNZdRCF8CaR009vWEfBH/MACNo9v
         02Im9tIlmGwIgY9NGa3Ebk6abqY2cAsWZVDbksYYc9QaPIgY13r3bKACfKR8QFqC2Km1
         B1jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        fh=UikHFvm3DTpJ0Gx402NwEZaSlzh64HXlmHO1FVpUM00=;
        b=OyIuomOVje85E3zIdBeajXVEdxEmXQX1Xc6dWbhr4lxF1w/mg/wBjV4DuKqe11rTDt
         JVSN09VInEsw9CCi0waqh6lPlLujlpzEW8b+VD0ciAVODzSWZuA8HiubgoUm54x3TW1b
         HfalaYo8wSBwvYJlkAgZDQBmTIqZ8LtHn6zjhfJ6J5CrcFcZ2xfXJhGcfP3Wk0QcLczw
         Y33ov4e4j7LzmdobUilyXeEtXmwGdeYfT9eDGmKw3YsTXCFjAV1qPob9vuGBXBwV0NDr
         hmhdTeitRH4fwcJfpnM6WHX/F0S1xkp9SBSiAxPx0+mAkxGzpnf1dv7mSDH0UwXa/8WC
         eABg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457965; x=1798062765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        b=mfKgcDq6Yv1kUXgGqI0fWgvzMX7SZIy5ERCWhK2uc7LmlB1mJYW7BZ4tFfZsSQhysq
         Sv8zYeCDQ6KDfQwgSUxRStAJRUbcspAQf/EeAcXVnGkf6YppKAGuwBTWdWDlQy9IDIJ8
         RNB9vF3/vheBqWm5h7pL6fCxWeOioai+iw983oBi4GdhFb1Nq9ls3GM1/3gsMxQN/ALe
         tSQLu9SiH7mz61fzV8zSNB6k3vAla6ahHwjcNLNnmmeLTZECIVpz8KejJWKldvl//sn/
         V33iusns9UBKcnUt+YRyZR3KPYGPoreZUQPhD572AimNzyPt3u2yIL/5kANVpjinP6df
         vy6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457965; x=1798062765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        b=SINrDT4dhWALtu6nkU+aXBPsQbbm00OoBeOlGU6jraLwfDosuz+1Is40F/WF09k4il
         S9RGGUbVSTLqxsq+3doqEi+mZqAE3QfPTRmwVCst7UGoNYGKMRINWO06VcjHlfCflSu1
         C7tWhu2W7Cx/QcJt75aMhDPhnoHmJj4VYfXKbdK9p+groQzgKUkr/WvYsTAznb0qa0KU
         M1Bl88FwIS87EkxXOrJdfc0Qo5dngbQeOQzaoXU3FuhFk6sQMdawgW9QksRvPMwB0yR/
         6U2kCnKu4QJnbMeOWGVEhnNgZcUDirMY+oW6E5rSlE9343b2li9rkWxsFiXT5Q9my9j+
         udDQ==
X-Forwarded-Encrypted: i=1; AL+hErE/tva8W9xvCEPUmIy/5qUWLlHirQ3hhAFQli0OdPDb/FV6gPL9pcAJXwfGH89ivjlHyyWKf1Of7VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9xF60z9Z5NUO432dRUG160RMP05rHxuCjLoHff4Tfwe0B03IB
	z9zBciGTiwMeQuKjzfNpV2JeuY+Q2LbWiJEvMGNFpOSNu+0qh4CoZBckyIA5bgKmxwUeL7SZbbW
	zuPNDfoszYYESrOskKNBpjhQ+AEnN0SD9D4gIosc=
X-Gm-Gg: AZFdTZet0W68VzmrFF6tTelJitYqJu8PDNnb/FyMkQVTMJtOeyPbx1UXsxUkN3BPOBz
	lHqJUoDM3rVtYICTLLJ/mbTd9yT/Fw8HlJcIiBCA8q48LUPhSfjW2K7Vxrf5GAd9vE8Ku1voRFv
	+mdsgpZVPt8nkeBpCl9CLjlLxO44o64SUJpmK/amsIJ7Ujf083lUWuAV0E5AAiakAlcN4kfe+yV
	YZH5ttZRZWYNDfip82pVFWPb6X0BinBet2HHCDUr7+G+OGO9x/2WYIG0iF+G2lC6m4jIjJxifz8
	Qo50muLBR8ez+xZxJqtPQVep1c+jNE92nDsWbqpZenjOuPl+gk47K+ngdd4ZN8I1Pn6WssRZfdT
	+3moE4ejkPhisbZuEjnOUI4mgQrr0acVAkAG5igQx5mgKV1Jv7/VIwVnnRM54kg0NDcvoe3zF+l
	4PuK55PFkS0xynk66mGloBhweS8AznuczrNJ/pZmUyEQ1cVyTQEQ5nuwxqcUibxSbzuKRuboiZU
	dajq1dv
X-Received: by 2002:a2e:bea5:0:b0:3b0:1d6e:da45 with SMTP id
 38308e7fff4ca-3ba09a30241mr11028011fa.29.1797457965174; Wed, 16 Dec 2026
 13:52:45 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215232227.2415847-1-christophm30@gmail.com> <ayHZ6xRKswCgFldZ@ashevche-desk.local>
In-Reply-To: <ayHZ6xRKswCgFldZ@ashevche-desk.local>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 22:52:33 +0100
X-Gm-Features: Aa3M54rV2Kw0WoowG5C7nSv17lwxfblF_teN1StrgLatj8xAoX6ZR-AxAw1y35M
Message-ID: <CAHB2gtQqzKGZ_44mLNQLaKvLjJjnUO0bLt-mDeav__oyu4e9VA@mail.gmail.com>
Subject: Re: [PATCH] spi: pxa2xx: Load idma64 before the platform driver
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:23=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 16, 2026 at 12:22:27AM +0100, Christoph M=C3=BCllner wrote:
> > On Intel LPSS, the DMA channels of the SPI controller come from idma64.
> > If both drivers are modules, spi-pxa2xx-platform may probe the controll=
er
> > before idma64 is loaded. As it requests the DMA channels only when it
> > probes, the controller then stays in PIO mode:
> >
> >   pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO
> >
> > This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
> > Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
> > idma64 about three seconds later from the root file system.
> >
> > In PIO mode the interrupt handler can't keep the Tx FIFO filled. On thi=
s
> > machine a loopback transfer takes about 4.5 us per byte at 5 MHz as wel=
l
> > as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. W=
ith
> > DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.
> >
> > The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
> > mode: it drops the end of a reply that is read with pauses or at less
> > than about 4 MHz.
>
> > intel-lpss has a soft dependency on idma64, but this has no effect if
> > intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
> > with an LPSS SPI controller are probably affected, too.
> >
> > Add idma64 to the soft dependencies of spi-pxa2xx-platform, so that it =
is
> > loaded first and gets added to the initramfs, too.
>
> Yeah, I saw something like this but on the platform with PCI enumerated S=
PI.
> So, what about moving these soft dependencies to the core module
> drivers/spi/spi-pxa2xx.c?

Makes sense. I moved the line to spi-pxa2xx.c and tested it on the
MateBook 16s: modules.softdep has "spi_pxa2xx_core pre: dw_dmac idma64",
dracut picks up both modules, idma64 probes before the SPI controller
and the "using PIO" message is gone.

I'll send a v2 with that.

Thanks,
Christoph

>
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
