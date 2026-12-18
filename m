Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613877;
	b=lR0PUOwHURZST0Hxo1x9M+Azy2Da70orWK8ZW3T5D9N3EoRGxE3OrK8bla4/W/U9igO4
	 7Kcq+tdBg7+mCjsn8YoYvJwVyKG19/o857tBsg6XtcJ5TVQtwcsCQEdgnjw2tfJOjDNpx
	 PbNo0j+tb+0kx4nde7fblL5bvZ8a7XH4mTG3QqY7IFT1aSVOoKubk+fEUFBEAqaCywDhK
	 cym0TW/MIzLX9DD6zbXAjcAT17SVGGJ5vmu5iWxM1GDJNFAlsAZ9/q4mO0WOaZhz4yUq/
	 iydn1cKzjtIHE4/S4HVkjQIjMYN1seOZNoTns0htNA0NDVHKsoXE65sRn+SfvUtGVFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
	b=RqC4EEYMePt2DPI5Qifk1mNl5Zjz11qOD90jYjpevaLyREsHoFjZQbZBb/l8AP7enEw5
	 phHtvh0DrsFJJ3wxRRV2lIoX6rw8Xi7Ug2LCARkbXxuFEp2mFGvwOiJhEuIcbqgM6CqkD
	 3F/1rlrYgLIr+CZclNpEnFrqVfOJAqu/+W8nmEwGDZEy96LMplPTO9mU96FM+kdzWM2fS
	 9WR3okqi7vWDl3UhssAlbsOFU+Q3QFTH1pzaTYflfzfjIvJR9WkjYXPOYpW0EPSTev078
	 4pWckm/N69aqdX+9g3h7IO8ml+rLOiRqDfZc1sILjwR4TMLwhWZqtLModdI9m5nptlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U1D6wxuG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4B3606A32F
	for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 17:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U1D6wxuG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so570458f8f.2
        for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 09:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613876; x=1798218676; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
        b=U1D6wxuGC3VyhvGWVb/iy7sRAg1zcqbFoorrUXwtK+EW5NDWtNL6R0hiqRZLR7Tec6
         fZV5U/JZQC2KulKvutpDS9uoFhwlUCCPKQxTvmcdWxN6346+wjBTjAfLLhhvPod1lNad
         IpkmDcD6VITgmOWtjPXR+G7pj4B2fg9SLouoTDSOSHpWUkgDZbShhtzQFPfgIBGMZdnM
         n80nbmPDWhUBNdXVl+DPQfNR8hERLGWJElqBsussUiR2ICn9DXMCUINzWsMGye34toae
         2WLl2bD0/qsonlRg2oBSmOVnickaj1W7NKDCtUy0UaYIgY+aI7HBnV/QZ1Bw12xkSNl0
         oQRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613876; x=1798218676;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
        b=ZDAVzdkjYUzizXH1i/7O5rxtU2ZV38Za8jKgYCpzPbV3lcRzUopgxCuLDWV557Tatg
         ndhsRvFfwWXFR40Bdrmplcl/yie7AvC6ZWArUIuGdWgmEVTEYcMHNhn1xrfNd+fy7Ktr
         BKEUo9wNvuyBwDTrTqkkayoWP3tCoMaipZ/E3uDsM3e2ONX4xzhyPrtggXr4FTpL4N7E
         6ZjF2ezfHBywCU5CXYq1tud15TpzWf6jWWSpHTnv7o7t1W56ZuN6ijl6eLMtKamDPGgm
         ZAkAPUT1kAQtyx2Q0AUe4zHR5aSlojS8gXPByU92Q1+oQpDhrBO2ImtxtXyCwMEJIE5u
         aFQA==
X-Forwarded-Encrypted: i=1; AL+hErGHbE/gkYGhEd4hQjW7YLT/e7MXZzS9WHx7OD5/Xls0Xp3vCFPERPcA6+OXSuG//zuo0QcaEoxhXx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ+xztp5/iHnHEQpg248WyGp7FMK8AqjKt+SBSC+VMC5KCdpbz
	c3EtJa7+M02QTELeYeBzkxOXhxPowbQVcL8iVp1vcjGNsPJaCLevygNtqbe+twnVQMcozmxCfGT
	wjroHTTs=
X-Gm-Gg: AZFdTZeIxgGBQ/hNOymTSJcN020JiGOJ0dzaNEDC0grSwXbqDFF25CAs9+Yv+EWoiSU
	fkMWiVY/NO9b3zfei5UPBuRogfJIADE0BNHRtPPuj/CtUVbdZHrU5DciIJ+B6tAjOYm1m1eFPjX
	eyZmbN44NM9O8fZI05jrQYZKRGpujWWkxhQpWd4xs0rWxrEcyn4OKESTWb4iWvR/DPFBPoY4B7u
	WtRxLpssWyPW3MuHtMdt55iQauhWX4RmfibjezKcsc6ItGmFGUxLuyJrs3eXtU7l4ROg9um2/YS
	1oI0MRMICybdmkCWVcJCk/RO6u/NhZv67JIPnV4kd57GLhfFLlSkjij+GfoOzHsnLzatZp3jSOZ
	jgxxRjwtS/V+szb07nGCRjkL4uYy6W40iVn+hekg1gI6tany69Xeg/y/rkbQMZGx2ndEn/rk737
	SXEthQo0AlEdnGHPMvesch3mohoui+9OYTs1HCLSQ5EENV4YDmYIXCmcUjLtkM1M6q1pRgtvL9B
	RlkQ897I6i2WbRdejHMqa2g0P6A6CHJvivmEXt+fBtbmZyLKhi3KeWFhWJuSpLZPfUCq9L+7f1h
	eGTHRe8DpbImrqznrEl2P8xEv5qjYPZuIDv9CI7+jNAnG5EJY42vnLAZNfQdXoceBwhC5OdS8AU
	EhdsYVx2/kKU2akQfh8JzkOzS6a9dbmE1rBSm1A==
X-Received: by 2002:a05:6000:2311:b0:4a7:518f:bea6 with SMTP id ffacd0b85a97d-4ec1edcba8bmr10889842f8f.28.1797613875715;
        Fri, 18 Dec 2026 09:11:15 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm19384611f8f.42.2026.12.18.09.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:11:15 -0800 (PST)
Date: Fri, 18 Dec 2026 18:11:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Siddhant Kumar <Siddhant.Kumar@synopsys.com>, 
	Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com
Subject: Re: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
Message-ID: <ayVovfkZVZeJffwB@monoceros>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-3-prakriti@synopsys.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="zgvspzltxmwpxe4g"
Content-Disposition: inline
In-Reply-To: <20261218071053.127477-3-prakriti@synopsys.com>


--zgvspzltxmwpxe4g
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
MIME-Version: 1.0

Hello,

On Fri, Dec 18, 2026 at 12:40:44PM +0530, Prakriti Sharma wrote:
> diff --git a/drivers/spi/spi-dw-g2-mmio.c b/drivers/spi/spi-dw-g2-mmio.c
> new file mode 100644
> index 000000000000..a851088fc3c5
> --- /dev/null
> +++ b/drivers/spi/spi-dw-g2-mmio.c
> @@ -0,0 +1,159 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +
> +#include <linux/clk.h>
> +#include <linux/interrupt.h>
> +#include <linux/kstrtox.h>
> +#include <linux/module.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/mutex.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as it provides more stuff
than you actually need. There is no need for a replacement, as you
already get of_device_id via <linux/platform_device.h>.

Best regards
Uwe

--zgvspzltxmwpxe4g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaSwACgkQj4D7WH0S
/k6/Gwf8DRgYcDqP9IsYRFkCSuGC3lVEvyInV7J6ty4jOPI8tB1Ioi7agpS4yu7Y
pi7ba3SxJjwcyYxsV8jPrKSd4l7KGRSoIuZyef5/p/a7f72Ruqf5a2K5fwfE22RO
wM54jJYc+Ln3pED/Qv7AtFYpvnzUEWXBgkFB53HVDO+hp+fGcktMOTtirJ4sZ43a
uRVaX8HbMbSTB/bqvSMZ+1j/DCW+Nm85+JPcfETfEk2Y6bK0wRhDbBdoDVQFSjlz
E6B0/X5CQH3v7gKkWenagCHlzYfLPgpHZBRGuxyxyyPLyxUi6P3kprextsFEJ4cv
SMnr+mqH3/SQfB3y1cmjWo5s0+7cJA==
=pvj6
-----END PGP SIGNATURE-----

--zgvspzltxmwpxe4g--
