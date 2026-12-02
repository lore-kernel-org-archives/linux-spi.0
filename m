Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236287;
	b=SufaJ1pKEwXK6vDqlF9bkqU5LFMd5i4gVh+9Kq4xFcHBnbIyed/ZU9AdLplQHHKYLddS
	 W0/NeuecDGvLi03YoI9zDkWqYWQ580l46N4j1YTfXwUGgftLiy3jNZWOrIV9+wpCZ2fXf
	 UQNtELTskRyu7WeAFFlvrQ4VvExr9O9+6XYU0hR8kLdIQlNmbyCLYoTy5z6cWxbwOrZ1G
	 yl9Uq5V5HCV0lVTRAjEcYSjWFGlPIB9vPqBTfcKAdUha6TgyoV0tQ4f0LmJBSZ71qbrjU
	 6UBL5Fvh1b0YGSZvj9G+GN2ZLP1QIEb/5eicrSOpsXeDwK9zvQ5mLuGY7CzgJg34A/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236287;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=QImgy1NhtJZEYnPmoX0ucySHnvmTGx6NHN/qYzbQRbk=;
	b=ulyXPct/J/83Dplzvo8ExmHXcWQiZcN7MGfIV00gU1KTvxE6sS5CHMToLkjmDLs9RKdT
	 2sEtYi7LVrPTeuPVe57e2XtR1iWfont3YsI1OyiubSJdcmDFiIWjpo24oSTN1304S6ukd
	 YY4Sizvou6BJGozJwFP7Dli25Kuzp7v+LlwiJtsV9CpdorLVap72/vUFy1m/djHkinM5+
	 s7E/Ure4as+OReArlt8S4fpPV9TJf2OWwaQPqKnwMDd28uXGN9D4AMNM8JpyX4EGr5b+3
	 oMUf1/22R5riClvDzOKEA86bc4SGW7U2TX+ydt34PLOdQ4dU0XuURqSwOpZSURYL59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdRMD1CT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D367606A33B;
	Wed,  2 Dec 2026 18:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdRMD1CT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9221F00897;
	Wed,  2 Dec 2026 18:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796236286;
	bh=QImgy1NhtJZEYnPmoX0ucySHnvmTGx6NHN/qYzbQRbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VdRMD1CTuGacy7FJjQKGRJ3zQFRyqF+65YXo+RyArRrgoZzog5RFKWPtg9AhTaQwm
	 h3lk/bg3ah/HeeJWoTumCrMyyp8zDqNADXJfP4MDXVa8IsmiqyykSuv9iBabXh3Ghn
	 jtr+Lv3JXE5GP8XzodynnPX1NNMOPHrKvnnEmlZmN5UO+CIcc0ZcCM+C2qKmfxvBET
	 0/JFngsei2wVdwgvgEdVLgUamPXY+3FUYfyyZ7RmKLiD0ATeWDoAtHZXBXg9vLP5N6
	 s7Yost5EynWpoS6b3Wt8pC1+PvocOj/3GX3Ye5ALh8Ymi7H58iVhx7+qRIc7N+KoPv
	 mqBYCmbkhFC5g==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id D008A356AA67; Wed, 02 Dec 2026 18:31:16 +0000 (GMT)
Date: Wed, 2 Dec 2026 18:31:16 +0000
From: Mark Brown <broonie@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH 1/2] dt-bindings: spi: airoha: add AN7589
Message-ID: <6b435a2c-34f7-48bb-b08b-60f60812d3ed@sirena.org.uk>
References: <20261202180735.3591430-1-john@phrozen.org>
 <20261202180735.3591430-2-john@phrozen.org>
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
	protocol="application/pgp-signature"; boundary="9b9hliaOWJSO9c/r"
Content-Disposition: inline
In-Reply-To: <20261202180735.3591430-2-john@phrozen.org>
X-Cookie: A watched clock never boils.


--9b9hliaOWJSO9c/r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 07:07:34PM +0100, John Crispin wrote:
> The AN7589 SPI-NAND controller is the EN7581 one with DMA addresses
> wider than 32 bits. Document its compatible as a fallback pair, like
> the EN7523 one.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--9b9hliaOWJSO9c/r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxBj8AAKCRAv73Ows9A4
iWK/AP9q7XfUslXRtxvhh3UaRrZ4z4Y8YaY8HwjzKtq4BVTJAwEAxXgLMKKtNefg
swdmPXxLa+u8b5eNXI0sCZZhy2PMFQ8=
=Mo0Q
-----END PGP SIGNATURE-----

--9b9hliaOWJSO9c/r--
