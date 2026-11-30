Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061188;
	b=I3IdPbzH0GtjAqCN4cibt2/t116oHv7WYUf2J7zriO9obGtzaVB/7r3TFiGzoXJJj7p6
	 IlTwhhQLM11YmqWtmthxikJt/9Cnz6zMrRg7V4gGaGRvPsOB7F2Fw2AZ7ntRa7t8bQg7s
	 DJ1rjJi7I4QtK+hF6Ne8Cu7MbS3jxxqYfG8hDBsLo5HmYP7YOzCGKxfwCO1VMjn+Owxbz
	 NbJSQ/X9b81FaBWSgY+w1j96V6uzTC7lAkbRyTl1v5bBFWZGRKLK6uaT4xWZ20wF5F8Ve
	 Qj62F4z8N+z0mfNJzxYtxuGbjEiWzYQKQCOsNKo4Kmbj5/U1VeCadGYgP6DYo/0Lweg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061188;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4L1CDh6++3dFcpcftxpcVaTbia6Fhckg1/ASMuKBM3I=;
	b=KoXrTmVPRDosIDl2i0H5igBNYudQE+g0e0XgrnAEMzabq3A5AAl2yGac2a9SsbOC3Mvq
	 sFwB/N08UiSveFgh41vaXXjCpazIu1OwXJBqgXRtA/EOts3+8ch1WT75J0zWPI/fRA3Vz
	 /HfbShhfwTDhuIDzvN8yy7tOh43+9UH8/5LUcfDXdWrX4pkce0cpC1TRdI3JgbZQk+lT8
	 RtenVveDXKiwXBJ/ou98ombZRXxgF1Y1y0jxW/uletw7z0l9oNY8h7hpHW1Fl/c31JzTK
	 vICCnw2VqYzg/CN5W8xsa4AVuwgunOgAdFXirJ5eNvaV+nbb6GwT0j4Q4cSBRVnmRUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOpk5S9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7218606A31C;
	Mon, 30 Nov 2026 17:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOpk5S9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF64A1F0089B;
	Mon, 30 Nov 2026 17:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061187;
	bh=4L1CDh6++3dFcpcftxpcVaTbia6Fhckg1/ASMuKBM3I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hOpk5S9YhvmaWPgTRzW8vB8Bag5t6mbjGa6tv93Bz0OAIPkSWsZFZ0mNet7m5OcLi
	 veYqLbAawfoSG3apkwm/az2+OiYRVxAMQFjmBqTL9aPbbBiX/tnBiQLFsJZlDaQEya
	 BweL98Lor2tF6qHvYeE6hHGGwjrQKoxqP2SODzxLlAsQyC+Bh36dYjyhtF2Hlh3chv
	 pO2q3YmrijYMfT3ucQh8FtWHo65v51B2+7f8TjBdDNldLjecm4wACOFZCSgn+ZfH71
	 97h785qC22SNBzgzcSq5y5HKym11CfvPljuUqH1iCIVO8OsZWoWfvHpwZV3GBT+dZw
	 f5w6M/3m6koDQ==
Date: Mon, 30 Nov 2026 17:53:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Binbin Zhou <zhoubb.aaron@gmail.com>,
	Huacai Chen <chenhuacai@loongson.cn>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yinbo Zhu <zhuyinbo@loongson.cn>, Mark Brown <broonie@kernel.org>,
	Huacai Chen <chenhuacai@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev,
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
	Bingxiong Li <libingxiong@loongson.cn>
Subject: Re: [PATCH v2 1/5] spi: dt-bindings: loongson,ls2k-spi: Document
 loongson,ls2k0300-spi compatible
Message-ID: <20261130-rocket-broken-44afed17c091@spud>
References: <cover.1796005812.git.zhoubinbin@loongson.cn>
 <2e9e45a031c4b65e36756cfdf0e575b46ccb34ea.1796005812.git.zhoubinbin@loongson.cn>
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
	protocol="application/pgp-signature"; boundary="fFpGE9J82gEk9wA1"
Content-Disposition: inline
In-Reply-To: <2e9e45a031c4b65e36756cfdf0e575b46ccb34ea.1796005812.git.zhoubinbin@loongson.cn>

--fFpGE9J82gEk9wA1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:33:00AM +0800, Binbin Zhou wrote:
> The SPI flash controller on Loongson-2K0300 shares the same register
> layout and functionality as the one on Loongson-2K1000. Add a dedicated
> compatible string `loongson,ls2k0300-spi` with
> `loongson,ls2k1000-spi` as fallback to allow proper DT binding.
>=20

> Also add an optional interrupts property, now that the driver supports
> interrupt-driven transfers in addition to polling.

Driver has no relevance to whether or not the hardware can do it, so the
explanation should use that as a basis.

I assume 2k1000, 2k0500 and 2k0300 all support interrupts?


Cheers,
Conor.

>=20
> Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
> ---
>  Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml=
 b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> index de9d32feadf5..8a36dbece788 100644
> --- a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> +++ b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> @@ -19,6 +19,7 @@ properties:
>            - loongson,ls2k1000-spi
>        - items:
>            - enum:
> +              - loongson,ls2k0300-spi
>                - loongson,ls2k0500-spi
>            - const: loongson,ls2k1000-spi
> =20
> @@ -28,6 +29,9 @@ properties:
>    clocks:
>      maxItems: 1
> =20
> +  interrupts:
> +    maxItems: 1
> +
>  required:
>    - compatible
>    - reg
> --=20
> 2.52.0
>=20
>=20

--fFpGE9J82gEk9wA1
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaw23+gAKCRB4tDGHoIJi
0nS1AQCKK3gzVOeA26rzt2dZXx3ZDLDOdiN8ohvB0l/3CinqfwEAmyYgzeYPUfGp
f3p6/Y/PrrNX6xI5RkvvMI3M/APU2Ao=
=TkPo
-----END PGP SIGNATURE-----

--fFpGE9J82gEk9wA1--
