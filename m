Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992583;
	b=Yc1nUrEdz7d6arLvZFlNEMK2VMLeDtwoqezutlGVKM2HidscC7n2iavgIYjaduljZyRf
	 eeZRn7Dv1qVD7eTsFNQZrWT6lgpLhNA3q+ImcKMH81wQHqKAoELGHh8dCZ46/tqllszRp
	 MsYTfDc4w6xc1lqRDh9GNNaQqioAlpU4N48t91HvW3BZdqMlbLPPrMnsC4m4FxNueH9a5
	 ex5JqIFsWoEEQjUr/LtGrjkDsufPDllusLL8ntUOoR/rW2uxclaVVuRxohcqoDRwFO8H3
	 VRarIaAk0zj3z8Z2NhtMFgOmUIf5vDkj+oSkyHAxQ6MxADSiFdwyjnakLtSkkIONm+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=N0lVp+ll8kwKyVHZPwlMiHlzHahlW9jn/SyHMnerQb4=;
	b=KnZHGaQ6e4Ar0ae6Hve1DnbVIcIx079ixg6ybV6B9kJ1MJ2YNC2Ciy4ZWd5Jhfm6TX3n
	 Jgviw3M+qd4YTWkJwv9WWCyXOtIpnjvrK0G6ldbmJZ0IRRQsEhfrD0nGyGgyv3zmn3+S4
	 ruk3ZRHDxFI54VxaYlCPjdLJF0G/mcug2PtCK53j8xFMCuRBeqMj1mkMAy+Xs1HK4U8oc
	 SPIBd4JDmt9F445oCTARVtvOi+e3cnnx9JhdtmAbJG9cuGYl/OTD/BqpRBQdMkvaKpL5l
	 3WLJMRzLxlUT3uZXPmjicnB+KAhL0eH3sNHvWCYZ1gEjm+5tsoTFZwrhx7Ke+N6boQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQKKhhdB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADCC606A69F;
	Fri, 11 Dec 2026 12:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQKKhhdB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84791F0092B;
	Fri, 11 Dec 2026 12:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992582;
	bh=N0lVp+ll8kwKyVHZPwlMiHlzHahlW9jn/SyHMnerQb4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FQKKhhdBu6BVxbMmYRQucdWpj1eZaEbrb13GfE5rDw66yg53PEvwH6GcgicpcJz6N
	 3HbJYAivk7wbGEOGpHa5kfzubNB+3QU0KO7SYx9txAQOnDIaWLaKCHk0hZ0Zlq2gPA
	 QSjkxYF+gwp66mzoMQKSgAPNXS1/GEPxLtVYPJwP6cGCfo23btB/1CQgA4ozSv20ii
	 LXrTlddg4vJsFhFQV57QKz1391YdW2s1mh183/xXB1t1eOT9o/lXNKuG4n4Ipnt8CO
	 ZvpDYbFGHgHMqSUtV1mY1YvSkLSQEZnubIZ+cQaDpSeR8G6hYbjxsU9mnm3vCvx489
	 D5fJsns8qr+nQ==
Date: Fri, 11 Dec 2026 12:36:18 +0000
From: Mark Brown <broonie@kernel.org>
To: Jacky Huang <ychuang570808@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
Message-ID: <8e654b1f-061d-413a-8c75-267687cbda63@sirena.org.uk>
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
 <e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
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
	protocol="application/pgp-signature"; boundary="tjqUm7CertCjl9j8"
Content-Disposition: inline
In-Reply-To: <e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
X-Cookie: Never trust an operating system.


--tjqUm7CertCjl9j8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 01:19:51PM +0800, Jacky Huang wrote:

> > > +             if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
> > > +                     cond_resched();

> > This won't trigger for NUVOTON_QSPI_MAX_TRANSFER_SIZE or smaller
> > transfers but the driver asks the core to split the message into chunks
> > of that size so it should never trigger.

> Thanks for taking a look. I agree that the condition won't be reached on the
> regular SPI message path, where the core splits transfers into chunks of
> at most 4 KiB.

> For supported SPI-mem operations with native CS, spi_mem_exec_op()
> calls the controller's ->exec_op() directly, bypassing that splitting.
> With patch 1/3 applied, the driver passes the entire data phase to
> nuvoton_qspi_txrx(),
> so a data phase larger than 4 KiB can reach i == 4096 and call
> cond_resched().

> Since that's the path this patch is meant to cover, I think the code can
> stay as is.

You just need to pick a slightly different number (say subtract 1) here.

--tjqUm7CertCjl9j8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb7kEACgkQJNaLcl1U
h9Da4gf/eGSnkQhFWCeH8UgiqUznSvAXzgNLmVapqNiESOpjnn98AY2qRsM5KfxQ
C1+LplP2wXeC0eOEDFOR1pU7wVj4P3+IixNJI7ScAv5r7EV7JshlCDjNT34Yi4ew
ksSTNoPV9BdB+4Djpd4Do/uDr4qwOlm+5xFLAlUNtgA6ylLaoVdOaF+eQyw2jDil
8XM4NvD+ENXTQv3FiUPWg7+PtgXsjaVGRf/4pnga+Sm0Ms3CqYgJbdj5ec5mvDqp
D9jNmsiherljox2rjn4tl9FoN7npeodJIk5VcAztrbuVkqbSgioz+vUpVV8zw206
D2YSyNASJzi0QmrY0aUDrB+WmWF0+g==
=O012
-----END PGP SIGNATURE-----

--tjqUm7CertCjl9j8--
