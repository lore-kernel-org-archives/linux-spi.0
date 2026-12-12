Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072998;
	b=OJ0WhGVOEz6FW3NE7jOzetxdRfvSNpjNPXAwNHXNNWyVUvIBGxuDxi0j7KM6tgfdbVn6
	 GwTCQ/CsiFAL6MbJj1TNNdK9CXP4ycYLaQ9g/3Cs3dVlNEILdbOj5BoxiLfwLLYFwLSTC
	 nl8fYaYRAZXUePXxvpx0a72rlH3Qz5hC/Rg//8egdztUdDGJ93rxFyf1iFG8So9NH99pD
	 WFSVLBzb6er1i4kVK8f3i7310YtYfl+LZ6yDaK0c6tqQgwqxXvOHj+2FrtaaLscQSAMcD
	 L8ruIPq1T4wvvWjzO3DA/aQ6t68oN6mQteWWIrZYmqY+GI1uaL97tyAgAlg/iOHF1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072998;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=JaqlpKox7qjB72XET3aE0qMTystPMWLE2LwVk+v99qo=;
	b=L0s6ZcVsKov20O7uOgh30wTTHpHlg/KBYBvrlHyuPiprzKUugjCsFiu5MnIbfoWvuh8v
	 sqaVsWz5lXnXZ4sUrpc4EyJiQgIRJdmL4Zh3T/TpkFxMx/7fgkuuo+KjDz0dEDCCTggfm
	 d3feF3ODAmut0Cjike/yF7TX/LKub7bvotUVoAgivZ7Bs/DQU7Bj/v8jJsQ8NCoorwOur
	 7ZISGN0BSyt11OTAA+a2CQZJEFpqg/udR2bakouGRWb6Apc+NtvlhQAA8GLxZ9f/e4aEZ
	 w3YnPSWQgxJEX5FwXmH/buoTDLivndXWNNqlUa8ztoO46IhMcVkV7uZqIiXYzPkP8jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fse/1HPt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90DE606A31A;
	Sat, 12 Dec 2026 10:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fse/1HPt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535F01F00936;
	Sat, 12 Dec 2026 10:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072997;
	bh=JaqlpKox7qjB72XET3aE0qMTystPMWLE2LwVk+v99qo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fse/1HPtU2rtjzqIv4P5joJjcGwBRDK7eJc1rMMCLfs9W1JigpZWbwazGPSoNVA0t
	 2UsoK14xuMtFxcSZVMWDwwU3d8Of+uyayjN/gZ31zccjQwpoL4o+RpB0IehfE3tuf0
	 NVpHcsQbLN7sJdenh9ji+rQ01A2AXLpfOa/5CliMyiXJH7ILDfub3Nw+1C6vLhEt7H
	 eXa31Y8yGkMYYhR7MpYaNhdO3ShwZP5sJw3yZIfsoCencLxfcQSGrJedRNreG0QMqQ
	 usBZYHOe75iZwIYHJarZ688LUQYKGF7fiuiVbS8I6ac2dpIdLivZHD/oUbnkWaQ3Hf
	 wncIWOwkhqZMQ==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id BC4BB378E7C9; Sat, 12 Dec 2026 10:56:31 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:56:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	leilk.liu@mediatek.com, me@adomerle.pw,
	Roman Vivchar <rva333@protonmail.com>, devicetree@vger.kernel.org,
	linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
Message-ID: <181b79a1-c0ab-47b2-8511-33e65c8ced0e@sirena.org.uk>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
 <20261201-futuristic-complex-koel-37ee1e@quoll>
 <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
 <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
 <179703744063.99178.14380896636830179432@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Vz1t+j1SwNGKf/hc"
Content-Disposition: inline
In-Reply-To: <179703744063.99178.14380896636830179432@gmail.com>
X-Cookie: snafu = Situation Normal All F%$*ed up


--Vz1t+j1SwNGKf/hc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:04:00AM +0900, Ilia Snezhkov wrote:

> Gentle ping on this v4 binding patch. It has collected Krzysztof's
> Acked-by along with Reviewed-by tags from Roman and AngeloGioacchino.
> Please let me know if anything else is needed for spi/for-next.

Please don't send content free pings and please allow a reasonable time
for review.  People get busy, go on holiday, attend conferences and so=20
on so unless there is some reason for urgency (like critical bug fixes)
please allow at least a couple of weeks for review.  If there have been
review comments then people may be waiting for those to be addressed.

Sending content free pings adds to the mail volume (if they are seen at
all) which is often the problem and since they can't be reviewed
directly if something has gone wrong you'll have to resend the patches
anyway, so sending again is generally a better approach though there are
some other maintainers who like them - if in doubt look at how patches
for the subsystem are normally handled.

Please quote at least some context from the mail you are replying to so
people can tell what you are talking about.

--Vz1t+j1SwNGKf/hc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0oXwAKCRAv73Ows9A4
ie6dAQCVCV/r+mLxNC9QenR0KgmbbQ0oXbvqB81jtai+Ft5wmwEA6thBRZdtzCvy
q12fmgm9lFWwYfqGXdfeCZAHgOdqLQU=
=NQJa
-----END PGP SIGNATURE-----

--Vz1t+j1SwNGKf/hc--
