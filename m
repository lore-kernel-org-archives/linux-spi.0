Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477808;
	b=JG6Anlvy2dosQmRImBsj+IyIYjRYqKOrB1XCEuOF6GaUBRpQayVrDfvhzwpME5DQ2iPe
	 1v4cAWfqFHhKYwA887t9N4zxi7TXJtob25At971QhMWcR5SrihIQsL6gPfnSoVzyH7/Wl
	 fG5wvvDGp78M5ah33ETMNEcbh0+JIkYPvS7emLBoEt89O5nJ9SP5nqq23Brv0cwXpo7YR
	 mRivz5IOVDP4DV+kxfCeq1RQ7qvkr5myWTs8If9eYs0lnWU3H8wY3ObCULCsWV2znCv93
	 pTK5RUoruOx8WXZQEAalTRFZgjg98m15yINR4Gy+46ICJqVlNQdHqaQOPFhTZN2tajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jd5MW/s+1a7s+r3+0823CV3PsmIu8J/vyAMrqknw+rU=;
	b=QGsXBJCPino6il2tfW40xcgz2SlDV68zCBiEELspZ+WFq2VO3g54Y+a92+Sg669yPbpH
	 7PGfEBnHBcbCjbcU79JSkcqRtGupF+FSiLRt+1sgUlkew69Ir7MP7YP4TKc4x0+//V3uj
	 2wrdakRoFscED11b5yn6nEnz/2joDcRWqOHmKe/10M8bbLiy1W3QMV9AywyEcF+8ecXtD
	 XEzYu5+IaNvC6WIBIDUS1JRA5xo48Vf5ED/9nYD4NKfbNC2KiKWhco5egaV5FWr01UwEf
	 I2U6cK1/sTQAH+bwRCsB6oM1J1nUyr7530HYUb1gpN06Cn+q/Ga9XM/GhBK1ZOWMSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owxm2728;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43418606A32F;
	Sat,  5 Dec 2026 13:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owxm2728
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718CD1F0092B;
	Sat,  5 Dec 2026 13:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796477808;
	bh=jd5MW/s+1a7s+r3+0823CV3PsmIu8J/vyAMrqknw+rU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=owxm2728ysjcyqt5FKNGG02/+6B0XxjNIKMpE6jl9UHHrXzgTmZZ+JlJEAOVE1t3A
	 SVUrdSQnLn1hZata3bIO8YDJxbpmMZK5i5BQEw9L6L2viA/1M1b7CignD8Q10YL+s3
	 ecA81IXbv6tNR6w+XGVYikOdrVVET0vtk4ojZJIQfqDFvweSAWLVilNLqGQBbA7s8j
	 xuhtjDrBrpi38QJJ2NGpszt4dUv38QJFLQl97qwWlwM13oy3GSQXlHtgZkqIowYWGo
	 yJbAWifxwSahXqcQ+2jWESO0R/iCn+jGw9PeH3c9NT49809qfXeTb884pN2aSMOyaL
	 rZ5sZTc42woJQ==
Date: Sat, 5 Dec 2026 14:36:45 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Ray Liu <ray.liu@airoha.com>, Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] spi: dt-bindings: airoha: add AN7589
Message-ID: <axQTbY-KPH022gns@lore-desk>
References: <20261204185823.3797250-1-john@phrozen.org>
 <20261204185823.3797250-2-john@phrozen.org>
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
	protocol="application/pgp-signature"; boundary="ZYQMGtJRxLsHdnEM"
Content-Disposition: inline
In-Reply-To: <20261204185823.3797250-2-john@phrozen.org>

--ZYQMGtJRxLsHdnEM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The AN7589 SPI-NAND controller is the EN7581 one with DMA addresses
> wider than 32 bits. Document its compatible as a fallback pair, like
> the EN7523 one.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> Changes in v2:
> - Use the subject prefix of the subsystem (Mark).
> - Add the Acked-by of Krzysztof.
>=20
>  Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/spi/airoha,en7581-snand.ya=
ml b/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
> index 855aa08995b9..e8f73115e7a4 100644
> --- a/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
> +++ b/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
> @@ -18,6 +18,7 @@ properties:
>        - const: airoha,en7581-snand
>        - items:
>            - enum:
> +              - airoha,an7589-snand
>                - airoha,en7523-snand
>            - const: airoha,en7581-snand
> =20
> --=20
> 2.34.1
>=20

--ZYQMGtJRxLsHdnEM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxQTbQAKCRA6cBh0uS2t
rDRUAQCUOOJZ9tiG4enw/sYnou6k/sMuX3KXmOrMi9m2Hvxt8gD/aZtzRgzFem0f
KweBnW2MKrm6WXGJcEhsgfj4C/5bjQU=
=Ocsg
-----END PGP SIGNATURE-----

--ZYQMGtJRxLsHdnEM--
