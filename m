Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248441;
	b=Y3/6hFAk0EER0vIrd4rvy6pZ4Cww2UjzQvwX8A2ewhmjcp8JjP/s9dX29OAEefUPnfE1
	 NXJYIJwdF+9r8q9RosW5149r7DKhrqQ7Ot/FKBh2XgKb2I8qvZu6Bdym9vn4tm/I+3SUj
	 p71tDnLdCHd6sHuxE3LjQA/0+OtxcuCpVrp+hYlKsbCaBAUh1q5LiLxa395Wx5As22M7u
	 6980t3mGuzAAYKlfQX1TheoqvEAtT1St3VnQn+Xmoa01aTkMzFagMjU6djXLEcWvMgLtk
	 zCxK6aDvYlyWxz5zFA6MlCppokuhOlP1DOok327HMw1OWpVSSa2Q93jkPYyVb6lC9Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248441;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=flG5Ucwp0ASoqzwXQbezZBtWlnOa76XtZG6VfWMSia8=;
	b=shDyYLXyjaH9FXSXuoZw+t2BnWImZpUpC1JNBc5mwF1tyKOuSJXscDwPptLnnCW5Rzlr
	 6qlByRtyvR/9x7OmqJ4IgsW1KR+aTnuiueuIKxg0gZxWx4wSOAO2Tl+Lwe8pzvle0w8bV
	 IMLo2EqhhFCNxAi8SqHnvS5oKjNUdStQZaKVcD05u2uzCUVJ9DeN5gdlpOg/FtETM3zBF
	 179pL0BuaUIi8zbO9bOqHEsfdvGoRJkt4PhFOjeqzoJXfHvk3n8rH4ek4EXaa5c0Qdd1j
	 auaKURF86lTtKeh+Vh7t6MFtQUuT2Z18ZjL1e4NzQPDz02Rd86KjWLulUxP6+yw0uSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lz97Rc7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8669B606A31D;
	Mon, 14 Dec 2026 11:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lz97Rc7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA95D1F00936;
	Mon, 14 Dec 2026 11:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248441;
	bh=flG5Ucwp0ASoqzwXQbezZBtWlnOa76XtZG6VfWMSia8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lz97Rc7WRu2/7N+9lyiT9aq8uyJIjZ60U9gQpetaOvvBwzr37lAVaV+GGukU8ohSm
	 XGAYDeCXIRnl+dXjtTbnjuvoPNDfBxqoZlC/Au2Wh7IjHHm4j0VQlV4w/GBD+OCWu/
	 9YxmUb8ZD7l59I4xWlGYpKecuvInawC2da9vzQSb2Q2j0mbOZy8IkOBE1fd1y/QilK
	 lPJlF3CRWMZK1zM5RSQ/xRHDuI839e5L1q5ueTc1w47eqyimRRgcKQoSJ9SEBEmOii
	 iPZ8vOB+6k0DPuOrcdHegz+bEpbOOmct/EdTUN4/9X2PJI5q05silQJvZOquuLu6se
	 QeMPVXffg61vw==
Date: Mon, 14 Dec 2026 11:40:36 +0000
From: Mark Brown <broonie@kernel.org>
To: venkat.yadlapati@yahoo.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Leilk Liu <leilk.liu@mediatek.com>, linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
Message-ID: <d895f500-4b27-408d-b5d2-1c34361f4858@sirena.org.uk>
References: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="nli8nXWcwl3jfg5Z"
Content-Disposition: inline
In-Reply-To: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
X-Cookie: You buttered your bread, now lie in it.


--nli8nXWcwl3jfg5Z
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 02:03:24PM +0530, Venkat Yadlapati via B4 Relay wro=
te:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The MT6983 (Dimensity 9000) SPI controllers are compatible with the
> MT6991 ones.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--nli8nXWcwl3jfg5Z
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf1bMACgkQJNaLcl1U
h9CwfQf/TMNxyTv0CXSOJJWm8nIAQU2ASt/cviPxyKZgYLbGKwIk/6rDQ3SKXomq
KiHCsj/u1Ay1cenHAEOX+lFiOyUUsp39FnLImlBbcK5A8zS2cSu21O40bYcDKFYm
NrdRxphhW7ThNwK/MSoulZUgyJ2RNPsTAY6gLP+gq66MPN1NDpyAQHgIPXuVtOtU
5k4Baai1OZi1ZBFFfEYgyxs8al4+RXvJXbc3/AzTjxowYhFtG/bLmiSE+ibvxWKv
iX6lLHXetfJbW3Wv+2Xvoa2HlmLq84KsT/aLGeQHJCzL9DBs6jhGiGTkQYMSgxJE
RL0EpM3c93KUvrmTsVJlxGA/ys49Xg==
=k8Uk
-----END PGP SIGNATURE-----

--nli8nXWcwl3jfg5Z--
