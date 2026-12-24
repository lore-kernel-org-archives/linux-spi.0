Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133534;
	b=Yx0p4lZWzUqXJrLNsSGlpAJPsVVLhiROlGR1e63FT/6MgV8OsMtJpz218fB84YV2ogCZ
	 bl6/NSKy3RplKOtMTQh1kShosDE3rXHiSP5K8j2cr21upjdaUGfMShDmt4tP3BeKUevUR
	 D4SduwvFgIHF504knv9Sw49fuXQ4ugjDQNsiWj9CnhCXtMnGHKSXoayaWCkV1efmEPAAT
	 ycJ19Zb6mK6cf+pGnbQS0k9YxXpXMLwkiQj6+WVi/Btm4KZhNCHr4TsGRmfK6JUXxUeO3
	 16b6B0IpEzMLNAS2qtwBsl2lkdvA4lmW2kmwX50TOLnKOLIyq7hM07jWfWP+e+Zyd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133534;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wgiU12nCwUUApciCbube7frPUdE3fmB/S1/YuTBPTWY=;
	b=BH/FR/UD1szt4ggGXbqgHIFg6tz1cRgM5ek+hjLV2b74zCzNdO4dI9fYiUCOFngcLKGw
	 RNTxVF67zx174C6Y7xBjG722NsaogspIChSnx2WeCx9/OUJ2UiNR9yHIG2ARmWaW89Pho
	 nliiwdTdKazGgVtguPBUp2HFJeItGvqcXL1tBTv+oO5oRc3qb91yg+ggaYunxt+iwuZJm
	 HC6a24DprTF2pKFcBNWQtBbw8QncEwAZRd+4kIleB8ZY4It6VHqUZsvRQq2i0XDzq/WOL
	 luG2B/teNNwSyf2VvYvu9pVqDgdgpKflbG7C3+nJSC2aBBOvUSz8Xcz2wWrblgNjYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxPPFewG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7939606A31A;
	Thu, 24 Dec 2026 17:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxPPFewG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E811B1F000D9;
	Thu, 24 Dec 2026 17:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798133534;
	bh=wgiU12nCwUUApciCbube7frPUdE3fmB/S1/YuTBPTWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AxPPFewG/h6nbitx4jBdf6S6CAXiDff8jJLK8FTbEIM0AwakeBg00aL5Qg1P2Mys+
	 aAw6TBGSpPFt6N93BnjAgOpp3JwnbLndxrOeGCYopp9UOCChsPIlm41h3Zo3UTZVkr
	 hDc1YB90ogQTcmcJtoaiUpgrwCKzhYIAABJqQmZOzdKtSbbJmc7I9oXLxgiP2kxF7n
	 /NF9TA4BjkO03lvcTjw7s5uB2z1prGx9pownnuJDZvINUxmwI1tz7uz/+TMQyPj37L
	 Q/Wbl2/43ZepyPsOD9uXpSNhvIYc5NLAOrHXx66n2cYG8rgc24HYrtUc/2zlp7ZNFj
	 yfKdUUFy9qGRQ==
Date: Thu, 24 Dec 2026 17:32:10 +0000
From: Conor Dooley <conor@kernel.org>
To: l1za0.sec@gmail.com
Cc: conor.dooley@microchip.com, daire.mcnamara@microchip.com,
	broonie@kernel.org, linux-riscv@lists.infradead.org,
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] spi: microchip-core-qspi: honor chip select level
Message-ID: <20261224-mouth-unmolded-93e34ef34d6f@spud>
References: <20261219131959.2165831-1-l1za0.sec@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ho4lBHKEHufNfZxc"
Content-Disposition: inline
In-Reply-To: <20261219131959.2165831-1-l1za0.sec@gmail.com>

--ho4lBHKEHufNfZxc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 09:19:59PM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
>=20
> The SPI core passes a line level to set_cs(). Inverting it leaves the
> built-in chip select inactive during transfers and asserted at idle.
> Use the requested level and adjust the spi-mem callers accordingly.
>=20
> This issue was identified by a tool developed by our research group,
> which combines static analysis with LLM-based analysis to identify
> potential bugs in the Linux kernel.
>=20
> The issue was identified through analysis only and has not been
> triggered or reproduced at runtime. The described failure scenario
> and impact are theoretical; we have no observed runtime symptoms or
> corresponding kernel logs to report.
>=20
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manua=
lly")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

I'll test this after my xmas holidays.

Thanks.,
Conor.

> ---
>=20
> diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-micr=
ochip-core-qspi.c
> --- a/drivers/spi/spi-microchip-core-qspi.c
> +++ b/drivers/spi/spi-microchip-core-qspi.c
> @@ -164,7 +164,7 @@
>  	return 0;
>  }
> =20
> -static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
> +static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
>  {
>  	struct mchp_coreqspi *qspi =3D spi_controller_get_devdata(spi->controll=
er);
>  	u32 val;
> @@ -172,7 +172,7 @@
>  	val =3D readl(qspi->regs + REG_DIRECT_ACCESS);
> =20
>  	val &=3D ~DIRECT_ACCESS_OP_SSEL;
> -	val |=3D !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
> +	val |=3D level << DIRECT_ACCESS_OP_SSEL_SHIFT;
> =20
>  	writel(val, qspi->regs + REG_DIRECT_ACCESS);
>  }
> @@ -508,7 +508,7 @@
> =20
>  	reinit_completion(&qspi->data_completion);
>  	mchp_coreqspi_config_op(qspi, op);
> -	mchp_coreqspi_set_cs(mem->spi, true);
> +	mchp_coreqspi_set_cs(mem->spi, false);
>  	if (op->cmd.opcode) {
>  		qspi->txbuf =3D &opcode;
>  		qspi->rxbuf =3D NULL;
> @@ -549,7 +549,7 @@
>  		err =3D -ETIMEDOUT;
> =20
>  error:
> -	mchp_coreqspi_set_cs(mem->spi, false);
> +	mchp_coreqspi_set_cs(mem->spi, true);
>  	mutex_unlock(&qspi->op_lock);
>  	mchp_coreqspi_disable_ints(qspi);
> =20
>=20
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --=20
> 2.43.0

--ho4lBHKEHufNfZxc
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCay1W/QAKCRB4tDGHoIJi
0icNAQCV9tFHbs6ajRe5oJYkdddDb4iChtxBLZE1YvV+L/4PhAD/eNLmbIMEG5o6
eAatOyx4NtsfLRh83/7jXmMHxjdFeQU=
=195f
-----END PGP SIGNATURE-----

--ho4lBHKEHufNfZxc--
