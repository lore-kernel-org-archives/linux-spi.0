Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236604;
	b=ovkhxdotojBfPjl7yfl+Cyhah1lyS04ehqS63vXsrrWCns2oXlcj8Rx7XNJuxucmjFkv
	 nke5f96Oee0cF+w0CSWTZ6P9SIh2/oOcTdQUvGXEPgIziaOA/jF+oF+wxgGJ4ncfLDFXL
	 yBKnAblrWpWyHXZqxofI61HTcbtzs8qmLSSmQOsNqB+jmEmyaNAm7hlSEBqDRugN5aUY0
	 IisxgPx7sDdiJ27KinzeNINA49i9O/w1mbCXnlxm/5Ozfqg19htH2u/tzEel42z3eoTbN
	 y5DkMbI569HBhB70kyKS8tIB9HhGj6+xBGxsg2OaomSzN0voHYtZOfA1IKsnJ8T6E9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
	b=j1YNzCJRXupmnxw80BIMLfUNx4/p/+Cg5oa8XdlyPxisxOKDxHokdUHX0ye65YArSPq0
	 ndwA/deTBar1ibJiuQzUh/yPUmVcRR+GsDD1w/1RXyB3qntV4LSOizT69gcBFE9bmYjKf
	 rYBGFNotlaOKRzjTA5PWbH7fBiKYXFQJkGwZhRiEF51RQTl+P7snR37GaA12izCewucEY
	 xm1GPdZWz/49MGCGoIMKGGfSAALj1RE+Qji9n1gwullXGVOwhnolUAQqsY3KWD0LNDEE9
	 0my2XqYlUjfuq27YV+JGNer32NIPWDxvmyh236uPU88FkPYd6lBOvTNndPATgdtmtCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TORIaju5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A320D606A32D
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 08:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A320D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TORIaju5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so9315115e9.0
        for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 00:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236602; x=1797841402; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
        b=TORIaju5fHwhZQ8h1Bga86rKNYWFUY1vv15poO6q+0qtomCnR3QV9vr1BvAizjmVv6
         4zJJ3DAnBGHhmnXC7pziIb+5mzD1bmIekXstkBtmiMiF0FUveKoSnKbSxNNZSWAXn5AL
         v9dtb/FJKv9u6Ss8MR1aOGK18K+CPxgQMmCN47SmIcNCh16xFbLkPMMqWBqkAQLGVpEo
         GKYmvTkBt5hDJVmUhId99zigFC5OlOpp2ScqMPFu2D9qjvRw7Ip9Yr3K114peNYGFaYO
         itiHwlpkUhBA19V9pBlp9r7nFFpowoP6ttCWHEaq8kerD5NKQUfxxwNH+nheFyAzSS3M
         /zyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236602; x=1797841402;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
        b=UtGRisP6VMcYooi0ymxMhIVxDCRZfsnVpzaXwqfLO8RLAPbQXLkepJV0vGLGjzQNZL
         t5/3Us5eJnRqCq7ESEuXWg3q1xWLbm01RQk5gn1KNqaAeVdz+F4TidvnaBZTyB0yaHEJ
         dsez19gBmep/oU4vDOhUYwWHb7O16xM/1ybD0piNBv+o01rgE4dh6OYBXEQDahzGBUy9
         BYU/swQYZDtfMCzyXe3jI3A/D7+a4mKYPDdBJmUqwRB4ZZqUSJYXsDci98CNihHRSTue
         ngwaYLqgTc7BlomGqOWkXCI5X6KQcZvXcyM9Y72gFckBozJuuVcPaxioCwaAJOLjbjtQ
         Zcog==
X-Forwarded-Encrypted: i=1; AL+hErGMNdIABv4Fiv44csnU6zhgiu0N3iDSp6irHG4x92z0PhOuvdU9MbHsQD4nhMrz+uuxMfvVb4g3/AA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4gTJbQncCCF2DbCBuHYDfVtW7BpPZq38AcAwoULh7dRY3+QUv
	I0mTuTNiuayVueAqUtpLFJ+vx/Q410vCD6YdIt8qyNdAXrFojYsIEUu+DpNrIp5QwkQ=
X-Gm-Gg: AZFdTZfrNGEa6rs4VK9iRJrbgpbKQTlVxjUch36wgP0Vo5IigZauOnMGpof2YMvllS/
	IwvFbA8eOlgqqWdMdVTM/oxxo7N8X7sKwqnFAyLFCTE1+5U+Z780eVzYwWZpJQ9A9VNNZtjJwjS
	6GITBjPcAjhi9jt1PHqwSmBtTUdBND6TMyEsTU6wz60s7LTqH+K34NM3z3Ke+k4kMN09cyBOsK5
	0g+fwPsHZKPmlTkCVdXXQspetrUMRGDIA2OQDjqcz6JvhsKCx1zOZs/oy5CBW36MZwA9HjTGI0B
	ldwdl2/txop1QG2PnGwjYxmXxbqcs2LuEC16jdie0ZXuz9i29Sg8NE34WYk8ulQmO9QNMcmiPFf
	ESuZ1Np47sevsbpLt6/ZDYjIlhCXfQSP+fZ14CX41Shk426GmynobjRXaEoxgr4zcX0kHXMj8hJ
	tyfwgpGryP0D+pbyQ7SnZ46tT1X0npZIgda7AnpvhbkIiW9KhAOl0fLJijDfMqCilc07yAznm/R
	pIJfo005gcZn7+mJ9/qN49VByVmu6iyFs0kwb86nrVCPDCl63iJ8TRPBpWvikC2qZ1pf29mtIsB
	CzRPNGGACbXlXWY6K9mO1RpNvhQNrav4gWIoqfh3S8owAqVmbJ+ckBxucgLOtK/nQd/90Z32nPM
	mWD1CUD8s3xhekYoNADrp2W7E9nJT+RERyCA/OPpu/s8ETuKoken3ceMGpVE=
X-Received: by 2002:a05:600d:8650:20b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc31c2569amr90567455e9.8.1797236601990;
        Mon, 14 Dec 2026 00:23:21 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83e8c221sm45050085e9.11.2026.12.14.00.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:23:21 -0800 (PST)
Date: Mon, 14 Dec 2026 09:23:19 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
Message-ID: <ax-nRwr9AtbbxmXT@monoceros>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
 <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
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
	protocol="application/pgp-signature"; boundary="wd5dpfhk65r4ak5g"
Content-Disposition: inline
In-Reply-To: <20261211204902.2497797-3-angelo.compagnucci@gmail.com>


--wd5dpfhk65r4ak5g
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
MIME-Version: 1.0

Hello again,

On Fri, Dec 11, 2026 at 09:49:02PM +0100, Angelo Compagnucci wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. You shouldn't need it in the
presence of <linux/platform_device.h> (for a platform driver).

Best regards
Uwe

--wd5dpfhk65r4ak5g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfp3QACgkQj4D7WH0S
/k7fegf+Jmw349YATMkwJy+CSTjYO4wUmW+KSgb19XhL+ITxLb/roBzwCAcsvq4C
VaDgYFuUDwCllL/6so/gqTLLdVUU/b88WIZQJrMUQP24EWyCa+PJlVqXzpRVBFbe
bqFfTXQNC7Qiqj563n6FWmCUAnpM8PpZhFxv8W+f2W/xhhIqqaKeLWIzejDeemjc
/Ar8LhFutRloF+lyPfcNfVzvMM6RejHZq4ACMnnRpvR5jmICmJh432sTELjm35kf
nUb/9RKnlXqQv4vSSfKfIxCjqKiJ4joqkhAsnO0EDDBWR+Zl4wiUGW7mIPOrTs2s
ezwm4B0aW2IC5KqODK4X1hKgUrsm0A==
=svBL
-----END PGP SIGNATURE-----

--wd5dpfhk65r4ak5g--
