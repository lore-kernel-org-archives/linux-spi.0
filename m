Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673894;
	b=OOm7I6Tf4TvamrI4KT9Un71lYXtlxeQAF2OMu1QxcN9JWOJJF6x6OMDOpJqqZ5McWsv3
	 J3uLxNfL15lBk01sMnik3O4Oj70pRoZ/KyRhSftU3Iylq17rI/DiGONNJIoCWiZXiVjFU
	 +IWcWBIK9Kjjq/acIetk/nxwYgiq+NcMcxAlyw6l8eOan84ra3yk/BhEwO+18CZPvuit3
	 L1io6NPbCEy57+y0kkNQfoIx8/7DCGxI56XcCc0VMGydGlSRcW9HngkcJhiUvZvLJjy8w
	 LDBF+lkfmTPTidDFwRYgjoATwoPvHY86NNbok5N6IULR5lPxsnzluEKcphpxstJLcTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673894;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z9nQx99w8fyFt1QbsVfxVaQlf+MUhMPV54GSlWS4HLA=;
	b=NjsUaGmaAbIZCIq38eFdFN414WHQjfe3tNIwvkR1nKYaiKxBF53uLcKRCIsfrbjC+mxl
	 dSQUAxps2oMmv9v/Zs8a79GJnvXV8RDY1Hq8wit8pTFVK0rtZxLW1T4VRmjl//e1WDZ23
	 WZ5v7aE0T8OVtWTlfajXhXn+kFzxz7UIdxaTbCG4Z7KoaFuA7+u7RNn/xrn6vDLVtM/1S
	 bFv0jP4sT/oguitx05z6v0YdHOh48XO9Zu+XizxfA7RELVv+ZcR3XTRpaSWjrMDydkFfJ
	 /UeGmqm9BEXxWxFgaIkswpUYtZaQaMiTdq7w+segwFCvL7Mgs6Fgl1VM5x0By4YMgnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1ytPZTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F34A606A31C;
	Mon,  7 Dec 2026 20:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1ytPZTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60EB61F00936;
	Mon,  7 Dec 2026 20:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673893;
	bh=z9nQx99w8fyFt1QbsVfxVaQlf+MUhMPV54GSlWS4HLA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i1ytPZTFq4Az/pKN9In96Jqe3A98s1Qp9cTItJzTTBJd0cOPpgeNHu9kkg0icY+H2
	 O008bZEzjQoKrMC6m+/zy4+NeqeM4en/osc91efwxyoQqjb0O+4sRnHaD1/ENLEVgs
	 8ksKL73Di24UicdT9+AUlpSIGuqUEl2ZaGdfKCuiCNZx982yipU0FxvVpCeI0vSubB
	 a6hKG2YCbf177ToQDrtQe5LPT0Sp8tQHvXaPBAYBTs4JT1/tOFQs4IIhOkEpiXw1Sn
	 A1EJP036xIraC+7svB8++0pdRFoFpCYIyuVWnY6RGVETWOkXF74ve5k+fY40sgKRXf
	 8okcyMhAeDw+A==
Date: Mon, 7 Dec 2026 20:04:49 +0000
From: Conor Dooley <conor@kernel.org>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
	Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com
Subject: Re: [PATCH v3 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI
 v2.02a controller
Message-ID: <20261207-unsealed-quiet-a168a1b1e045@spud>
References: <20261207085728.190151-1-prakriti@synopsys.com>
 <20261207085728.190151-2-prakriti@synopsys.com>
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
	protocol="application/pgp-signature"; boundary="R7PbYjqCSnSkKzId"
Content-Disposition: inline
In-Reply-To: <20261207085728.190151-2-prakriti@synopsys.com>

--R7PbYjqCSnSkKzId
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 02:27:24PM +0530, Prakriti Sharma wrote:
> From: Siddhant Kumar <sidkumar@synopsys.com>
>=20
> Add the Device Tree binding for the Synopsys DesignWare SSI Gen2
> (DWC_ssi v2.02a) SPI controller.
>=20
> The schema covers the MMIO register region, an optional second region
> for memory-mapped flash access, interrupt topology, clocks, chip selects,
> and DMA hooks.
>=20
> Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
> Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
> ---
>  .../bindings/spi/snps,dwc-ssi-2.02a.yaml      | 142 ++++++++++++++++++
>  MAINTAINERS                                   |   7 +
>  2 files changed, 149 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.=
02a.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yam=
l b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> new file mode 100644
> index 000000000000..2cc7d9f4b104
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> @@ -0,0 +1,142 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/spi/snps,dwc-ssi-2.02a.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Synopsys DesignWare SSI Gen2 SPI Controller
> +
> +maintainers:
> +  - Siddhant Kumar <sidkumar@synopsys.com>
> +  - Prakriti Sharma <prakriti@synopsys.com>
> +
> +description:
> +  The Synopsys DesignWare SSI Gen2 (DWC_ssi v2.02a) is an enhanced SPI
> +  controller featuring per-chip-select register banks, dedicated CS cont=
rol,
> +  and support for Standard/Dual/Quad/Octal SPI modes with DDR capability.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - items:
> +          - not: {}
> +            description: SoC-specific compatible
> +          - const: snps,dwc-ssi-2.02a
> +      - items:
> +          - const: snps,fpga-dwc-ssi-2.02a
> +          - const: snps,dwc-ssi-2.02a

Isn't this just

items:
  - enum:
      - not: {}
      - snps,fpga-dwc-ssi-2.02a
  - const: snps,dwc-ssi-2.02a

In which case it can just be

- items:
    - const: snps,fpga-dwc-ssi-2.02a
    - const: snps,dwc-ssi-2.02a

?

> +
> +  reg:
> +    minItems: 1
> +    items:
> +      - description: SSI controller register space
> +      - description: XIP memory-mapped window for direct flash access
> +
> +  reg-names:
> +    minItems: 1
> +    items:
> +      - const: ssi_base
> +      - const: xip_mem
> +
> +  clocks:
> +    minItems: 1
> +    items:
> +      - description: SSI controller reference clock
> +      - description: APB interface clock
> +
> +  clock-names:
> +    minItems: 1
> +    items:
> +      - const: ssi_clk
> +      - const: pclk

Just use "ssi" and "apb" here or similar, no need to say that clocks are
clocks - of course they are..

Does make me wonder why having one only is permitted, how does the
device work if the apb interface is not clocked?

> +
> +  interrupts:
> +    description:
> +      The DWC SSI Gen2 IP exposes per-source interrupt outputs alongside=
 a
> +      combined ssi_intr. Provide either a single combined IRQ with no
> +      interrupt-names, or all four named lines in the order below.
> +    minItems: 1
> +    maxItems: 4
> +
> +  interrupt-names:
> +    items:
> +      - const: rxf
> +      - const: txe
> +      - const: txaf
> +      - const: wsf

Would it not be better to introduce a name that represents the combined
function, for example

interrupt-names:
  items:
    - enum: [combined, rxf]
    - const: txe
    - const: txaf
    - const: wsf

?

> +
> +  resets:
> +    maxItems: 1
> +
> +  num-cs:
> +    minimum: 1
> +    maximum: 4
> +    description:
> +      Number of chip selects supported by the controller.

Property is not required, so you need a default.

> +
> +  dmas:
> +    items:
> +      - description: TX DMA Channel
> +      - description: RX DMA Channel
> +
> +  dma-names:
> +    items:
> +      - const: tx
> +      - const: rx
> +
> +unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - interrupts
> +  - "#address-cells"
> +  - "#size-cells"
> +


> +allOf:
> +  - $ref: spi-controller.yaml#
> +  - if:
> +      required:
> +        - interrupt-names
> +    then:
> +      properties:
> +        interrupts:
> +          minItems: 4
> +  - if:
> +      required:
> +        - reg-names
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
> +    else:
> +      properties:
> +        reg:
> +          maxItems: 1

IMO, don't bother with this and just make the names properties required
in general. Otherwise the driver can't really use them at all.

Ditto I would make dma-names a requirement when dmas is set.

> +
> +examples:
> +  - |
> +    spi@20100000 {
> +      compatible =3D "snps,fpga-dwc-ssi-2.02a", "snps,dwc-ssi-2.02a";
> +      reg =3D <0x20100000 0x1000>, <0x60000000 0x10000000>;
> +      reg-names =3D "ssi_base", "xip_mem";
> +      clocks =3D <&spi_clk>;
> +      clock-names =3D "ssi_clk";
> +      interrupts =3D <0 42 4>;
> +      #address-cells =3D <1>;
> +      #size-cells =3D <0>;
> +      num-cs =3D <2>;
> +      dmas =3D <&dma0 10>, <&dma0 11>;
> +      dma-names =3D "tx", "rx";
> +
> +      flash@0 {
> +        compatible =3D "jedec,spi-nor";
> +        reg =3D <0>;
> +        spi-max-frequency =3D <50000000>;
> +        spi-rx-bus-width =3D <4>;
> +        spi-tx-bus-width =3D <4>;
> +        rx-sample-delay-ns =3D <7>;
> +      };

No need to have a consumer in the example for this device.

pw-bot: changes-requested

Thanks,
Conor.

> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ce1b9e514e08..e68a4337a651 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -27304,6 +27304,13 @@ S:	Supported
>  F:	Documentation/admin-guide/perf/dwc_pcie_pmu.rst
>  F:	drivers/perf/dwc_pcie_pmu.c
> =20
> +SYNOPSYS DESIGNWARE SSI GEN2 SPI DRIVER
> +M:	Prakriti Sharma <prakriti@synopsys.com>
> +M:	Siddhant Kumar <sidkumar@synopsys.com>
> +L:	linux-spi@vger.kernel.org

IMO, drop the list from this the main spi entry will cover this.

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> +
>  SYNOPSYS HSDK RESET CONTROLLER DRIVER
>  M:	Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>
>  S:	Supported

--R7PbYjqCSnSkKzId
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcRYQAKCRB4tDGHoIJi
0l9ZAQDeT01SCZQC/TrhcuiSYhRBzIS43OO6qDWXB888ERZaUAD8DBwvKEv8wR8J
Xs0UuBFW24XDhF2qRdBl5DasxCrF0gY=
=IhYq
-----END PGP SIGNATURE-----

--R7PbYjqCSnSkKzId--
