Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446329;
	b=MkRguHgjy1ZpquePdUKXPtGxh5E7ILWkKO38wLhGbjRxm2tOGLKoGOBwf1O6Z70s6bKZ
	 oewraVxqVkS41Lga8/P/RoXtP4vir1Ii7RdWGs3CPu0Da8KGgrUsmlZjtJle6cKCnp1S6
	 7okYOoekkj8J+4npCwIXIwY5bPMPK7QP+pppeEw1XfuuV6sbHLlgDtuAfHEOYwjsTp1xG
	 YcMS8HH0tt99lhiuhXPuQHtqPobfgpe+cy6urJfACMR9yGwjTZCdInSRR4lJghc5Yk1g/
	 WOJrJk5D8wiCJDsQh3rJj4VFZnqTiYLjHGCMfd+fBT8RqJO1wVbsok7ZE5v700YF4Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446329;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7cw+HlDsrnLw1lej+8JLdU5+vC99UliD7yjyUq/F+SA=;
	b=mRsLsWwVcU9nndteOK33jINDd6cVDYiIpDfzLzGC0wPq9unm5TmwqkXqSL3aWRhTix+d
	 ttOOgAJ7gb28SSjlHGgVMeRs+Mo1dnMOf7ktEd31sI5K1YeCxTRoDLioUMrs/wre+06vq
	 2G6/RSkd6toNzxv8QdNoWD2z46wrUsHDv3oLBvDqILIfwO2op9HJMfdSCLR7Lv1i15c7n
	 d/+0ENUD4YZi+dHh64h2WfNDu82EJ7e8nZ3dcs3PyrUuM+SM1PknRTaPr2Sh8yoYqX2ta
	 KVBLJQ92Sd7PKA7I6sQgwKBpUSUyqTLMQLl66ZNlB1iG/A5K3bFkKaRmo4YjH4YBxzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkpI9P2M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B07E606A31D;
	Wed, 16 Dec 2026 18:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkpI9P2M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1B61F00936;
	Wed, 16 Dec 2026 18:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446328;
	bh=7cw+HlDsrnLw1lej+8JLdU5+vC99UliD7yjyUq/F+SA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bkpI9P2MpV4O29ZEctTZG7VsKSO2Sjrfxepv0katyTVS/mBvilHRC/wjjwFZTYx5/
	 eG92fnj1qMmsRoEZYEcT5Do8aGvAYOvDrqFSH3Y0fGnhNUFA9huOdIDGflu3B3Dugm
	 CFlcVSy/xTiRGROwt1Y9iGhic/n907AFG/r0ghDqlimhWFHF7DEcCFVV3ESHGwuQnD
	 zgMRtWtKZbq6PjjQbXt+wK5foM25kLVr9boEb/ws1w2NbzuKa3f+uO3rt4poAS/Twf
	 jqp1RFXKuHj718DPS+h+xzQmNpDUnboJE+wmkkS4TYY3OGTdLfjF0Vh9YHSTYk7cIf
	 5bnea+OcxFI9A==
Date: Wed, 16 Dec 2026 18:38:44 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>
Cc: Jun Chang <jun.chang@metanoia-comm.com>, CL Wang <cl634@andestech.com>,
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] spi: dt-bindings: andestech,ae350-spi: add Metanoia
 MT2824
Message-ID: <20261216-dominion-clustered-355c2315dbe4@spud>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-1-f588a5bd1082@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="TLiLe4U1Imbjz6PG"
Content-Disposition: inline
In-Reply-To: <20261216-mt2824-spi-v1-1-f588a5bd1082@bootlin.com>

--TLiLe4U1Imbjz6PG
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 03:02:21PM +0100, Beno=EEt Monin wrote:
> The Metanoia MT2824 integrates the Andes ATCSPI200 controller, but its
> integration differs from the andestech,ae350-spi reference: the DMA
> channels are not wired on all instances and the controller registers
> sit behind an additional platform (bus) clock gate. Software matching
> the ae350 fallback would therefore not operate the MT2824 correctly,
> so it gets a dedicated compatible instead of the fallback.
>=20
> The controller interrupt is optional on the MT2824, and two clocks are
> required: the functional "spi_ref" and the platform "pclk", along with
> clock-names. DMA channels are optional, but when present they must be
> described as a pair.
>=20
> Restrict these changes to the metanoia,mt2824-spi compatible. The
> andestech,ae350-spi and andestech,qilai-spi compatibles keep requiring
> the DMA channels and a single clock, and still do not take an interrupt.
>=20
> Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> ---
>  .../bindings/spi/andestech,ae350-spi.yaml          | 40 ++++++++++++++++=
++++--
>  1 file changed, 38 insertions(+), 2 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/spi/andestech,ae350-spi.ya=
ml b/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> index 381042e07fd0..3cb12daad480 100644
> --- a/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> +++ b/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> @@ -17,11 +17,20 @@ properties:
>                - andestech,qilai-spi
>            - const: andestech,ae350-spi
>        - const: andestech,ae350-spi
> +      - const: metanoia,mt2824-spi
> =20
>    reg:
>      maxItems: 1
> =20
>    clocks:
> +    minItems: 1
> +    maxItems: 2
> +
> +  clock-names:
> +    minItems: 1
> +    maxItems: 2
> +
> +  interrupts:
>      maxItems: 1
> =20
>    dmas:
> @@ -34,6 +43,9 @@ properties:
>        - const: tx
>        - const: rx
> =20
> +dependencies:
> +  dmas: [ dma-names ]
> +
>  patternProperties:
>    "@[0-9a-f]+$":
>      type: object
> @@ -50,13 +62,37 @@ patternProperties:
> =20
>  allOf:
>    - $ref: spi-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: metanoia,mt2824-spi
> +
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 2
> +        clock-names:
> +          items:
> +            - const: spi_ref
> +            - const: pclk

It's a clock by nature, don't repeat that. IMO, "ref" and "apb" would
suffice here.
Otherwise, seems okay.
pw-bot: changes-requested

Thanks,
Conor.

> +      required:
> +        - clock-names
> +
> +    else:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names: false
> +        interrupts: false
> +      required:
> +        - dmas
> +        - dma-names
> =20
>  required:
>    - compatible
>    - reg
>    - clocks
> -  - dmas
> -  - dma-names
> =20
>  unevaluatedProperties: false
> =20
>=20
> --=20
> 2.56.1
>=20

--TLiLe4U1Imbjz6PG
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLatAAKCRB4tDGHoIJi
0kHcAQC5gJm5nj80/sn4fnYu3ZZYgHLAtuMnyvIKoHQXvVs7NAEAubqOOQqzVPEb
yUS32wU/lpUewXzbcd27sDBShYCe1gQ=
=nrSw
-----END PGP SIGNATURE-----

--TLiLe4U1Imbjz6PG--
