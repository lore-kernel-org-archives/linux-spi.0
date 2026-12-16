Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446497;
	b=lRp89Y6n90eKrMovaBTRnB6eRUWB4aeKbS5elbtXw5GeNiCqglQSAh3RA/b0dZrOahTs
	 7raCPYmShb68A2lhbl/2q4x/vboivFFg4ZPKBvIYy2nL2CsyBnMD029eaSvMUa1/dihNn
	 qx7erzqDGpJ64Ul9qpBEbF1c19163nRK0DtnxrwmWIvMY6JEhCjvsorSfSpBf75YQ5stJ
	 Mi3C78LNZtLBIWYbgsPQnzCqRGco2mLZdx7mbURJtYDhLYkqVY0ZX5KBzMxhJpAWHfMxR
	 FxgqzalOSPUIYz4j9aqA0NxlDwO8ZFnv2B3Czn/o5m7bLdmONXEUpmWpRxoxDaXVWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446497;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ECLMzGyOJZMotvL68GgKU5FmdK7oCZ8gUroMy1Ldo7k=;
	b=4fmx/wPjujDEggZYGF1hgHWTruCr0W9mfgA0dnbwx910H1q90ajxClIccFRowfiDdPbe
	 ok0R0z71KlbEvRRyTLWtWv+jbW5CUHgJbqiNwUYsftJfsO2Ijvn1Nnl/5u9w/r8a/njD5
	 Cy7BdZiWHsDAD5atXiWQdPg1hHWkDCkXAArniYA5U0B91u4gL0E87KAFvXXXKA0/ORJ1g
	 ygbVvJH3dT3ADagAIwr8mDJnuLcVI8WVkvmCkd7EVVWp9YkxzIh+jPmD/FpX/xzBxqOfB
	 0UGKrgVxgI+rFf5KpvzKevPKX21DKKEjHBTVIIcP1fYtAxjiNan1Xa0iaWyNPFI4gww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baz4VS+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63A4606A31D;
	Wed, 16 Dec 2026 18:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baz4VS+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0991F00936;
	Wed, 16 Dec 2026 18:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446497;
	bh=ECLMzGyOJZMotvL68GgKU5FmdK7oCZ8gUroMy1Ldo7k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Baz4VS+wREuTnY8vqDzm6gpGLbLOfAMtaSegZZ7pYP+/o1bVXukrhJml0jzlTnqGw
	 kKOjXJenK6584A3JboXlaE7EsVtd2EFmVi5EmoeNoXEaxWE8rWbOI6OytGxfEp/4wy
	 kl3J7xsUCQvfVuC+bgL3o9A1X7RjHvpviWHVrckKSha5yzKjC3JTVy4fRZ6i17VosU
	 JYo5dG/hH2sQD4D88GqGgxkn4A7IATD0gYKcQqPsXO32JbJATT6ppwRV2VCzXlR4Pz
	 7HecmdblWCnk0ZH4Ng842Gk7RR4KvT6YGWm0w/U5SXqsFMjQ35Gq2M+owipBqoD01z
	 CN/sP3P8edjbA==
Date: Wed, 16 Dec 2026 18:41:33 +0000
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
Message-ID: <20261216-culprit-thrift-d101bea565b7@spud>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-1-f588a5bd1082@bootlin.com>
 <20261216-dominion-clustered-355c2315dbe4@spud>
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
	protocol="application/pgp-signature"; boundary="QNUqj3mJi8wzXCwB"
Content-Disposition: inline
In-Reply-To: <20261216-dominion-clustered-355c2315dbe4@spud>

--QNUqj3mJi8wzXCwB
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 06:38:44PM +0000, Conor Dooley wrote:
> On Wed, Dec 16, 2026 at 03:02:21PM +0100, Beno=EEt Monin wrote:
> > The Metanoia MT2824 integrates the Andes ATCSPI200 controller, but its
> > integration differs from the andestech,ae350-spi reference: the DMA
> > channels are not wired on all instances and the controller registers
> > sit behind an additional platform (bus) clock gate. Software matching
> > the ae350 fallback would therefore not operate the MT2824 correctly,
> > so it gets a dedicated compatible instead of the fallback.
> >=20
> > The controller interrupt is optional on the MT2824, and two clocks are
> > required: the functional "spi_ref" and the platform "pclk", along with
> > clock-names. DMA channels are optional, but when present they must be
> > described as a pair.
> >=20
> > Restrict these changes to the metanoia,mt2824-spi compatible. The
> > andestech,ae350-spi and andestech,qilai-spi compatibles keep requiring
> > the DMA channels and a single clock, and still do not take an interrupt.
> >=20
> > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> > ---
> >  .../bindings/spi/andestech,ae350-spi.yaml          | 40 ++++++++++++++=
++++++--
> >  1 file changed, 38 insertions(+), 2 deletions(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/spi/andestech,ae350-spi.=
yaml b/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> > index 381042e07fd0..3cb12daad480 100644
> > --- a/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> > +++ b/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> > @@ -17,11 +17,20 @@ properties:
> >                - andestech,qilai-spi
> >            - const: andestech,ae350-spi
> >        - const: andestech,ae350-spi
> > +      - const: metanoia,mt2824-spi
> > =20
> >    reg:
> >      maxItems: 1
> > =20
> >    clocks:
> > +    minItems: 1
> > +    maxItems: 2
> > +
> > +  clock-names:
> > +    minItems: 1
> > +    maxItems: 2
> > +
> > +  interrupts:
> >      maxItems: 1
> > =20
> >    dmas:
> > @@ -34,6 +43,9 @@ properties:
> >        - const: tx
> >        - const: rx
> > =20
> > +dependencies:
> > +  dmas: [ dma-names ]
> > +
> >  patternProperties:
> >    "@[0-9a-f]+$":
> >      type: object
> > @@ -50,13 +62,37 @@ patternProperties:
> > =20
> >  allOf:
> >    - $ref: spi-controller.yaml#
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: metanoia,mt2824-spi
> > +
> > +    then:
> > +      properties:
> > +        clocks:
> > +          minItems: 2
> > +        clock-names:
> > +          items:
> > +            - const: spi_ref
> > +            - const: pclk
>=20
> It's a clock by nature, don't repeat that. IMO, "ref" and "apb" would
> suffice here.
> Otherwise, seems okay.

Hmm, additionally we usually want names to be defined at the top level,
not in something specific to one device. Ideally, the first item in the
list here would be the item shared wit the reference implementation.
Makes me wonder though, does the ae350 implementation actually have two
clocks inputs, but both are provided by the same source, so the
binding's original author just said there was 1?

> pw-bot: changes-requested
>=20
> Thanks,
> Conor.
>=20
> > +      required:
> > +        - clock-names
> > +
> > +    else:
> > +      properties:
> > +        clocks:
> > +          maxItems: 1
> > +        clock-names: false
> > +        interrupts: false
> > +      required:
> > +        - dmas
> > +        - dma-names
> > =20
> >  required:
> >    - compatible
> >    - reg
> >    - clocks
> > -  - dmas
> > -  - dma-names
> > =20
> >  unevaluatedProperties: false
> > =20
> >=20
> > --=20
> > 2.56.1
> >=20



--QNUqj3mJi8wzXCwB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLbXQAKCRB4tDGHoIJi
0tpUAPwPc7mYG8kCyha8pHaI0Kz5rrOKB/vd9a7t2q1LJt7X6gD9E281bDjievuH
ugsxPBuEy3rJjum4jkpA2mh39FJsAQQ=
=GrIu
-----END PGP SIGNATURE-----

--QNUqj3mJi8wzXCwB--
