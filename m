Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046339;
	b=fqx9qaoCCL543Pu8voNn9vRfAnCIj/mctzIp0f5Bp652Tyeq5wimxxVqmV7m5Oy9FGDE
	 fJ3txO2nQMcl+IJGQYMl/xQHXygeWMz+ju+Dfre54CeJckXpybUf0JDg/6MFpL2E+0D4X
	 XqgPS8tD1a0agnyDTp4ncd48ohraUBWPIj1+46Vo33bxYWqFHsmzIgmlgmP8iYXrBnCZU
	 fnzBibtWtlosYNxGXPMQke7IqeSUw7lqs0BIHZce2roEC6h/25WzH6NPfrcdK8drTI4SG
	 4muulmYY9nmoLQnddzVDoPzp/8EpbGJRBXcmbN7RS+pRKTeUSeCUyshVSkPd0+GWLPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046339;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=XkfR908DYvR54NGEKsm4D3sj29FyKOZWCiZhUaUP/Mc=;
	b=LNkyfOTiJF0ZvHuIUFH0MxfaUu2gcjdHVKPmSo9z4VfEFpjv7sFFWsR9qREnXr+wE2wY
	 T+OwsaogFkZrTUO6ZzKe1ykPQDskxvLsW3zjk6/Mb2UArFv1ShYQ3tpcKaqEIUGkYt/au
	 vVNQH8PykCve9l60Hn1LLCvCUcCCiz9IwAKb8MmOYEbrpNzztPUf9HA6oxPhR7UaR+1Eb
	 /1Jw8WoUPHd7xEtxTgrr0+Uem0MpG6N8RXbdJ8ZFCfOJl0YAR/FfRZwgh7QRNAfCf5KFJ
	 1/m9SPZf3h9LjxltZrujkctL0XRBK97LmppKpx6jSk0WAamVmhRVhCfxIvi0YlnGNAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HES612Bj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330C9606A68B;
	Mon, 30 Nov 2026 13:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HES612Bj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC6E1F00926;
	Mon, 30 Nov 2026 13:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046338;
	bh=XkfR908DYvR54NGEKsm4D3sj29FyKOZWCiZhUaUP/Mc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HES612BjSRc3DxmQcWrGSfz+Os7Lw+Fcq8nhyOMA8NOYEtsHP7pbKxlfU0FMWoEuO
	 9+ArYHx1WKPbAxylGKwjFeEKYd3r/gkqP/LS52WsT/wseT93uicAIJmafhbxq1NXsn
	 bOdDbDgbwwtniYwgWG5RayBKpkcfSdu9NzjR2bWPu1dgP8cJ0XLwa3aGpduRua3gdO
	 i6UAh7isusURxQHpRqnwwtAaqhlVpL259xX/xH81J3M3kdZIgLIejwxq/vIObQ/W9H
	 V+tZVlN2ctJ/EFOT17GD0ChAlOoXJDb3u3wh1QWsCjZ5D2NrVIlkR+NJyAdxPii6m4
	 ltyCSnpmwgA4Q==
Date: Mon, 30 Nov 2026 13:45:35 +0000
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Yinbo Zhu <zhuyinbo@loongson.cn>, linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] spi: don't mark the controller suspended if queue
 stop fails
Message-ID: <0072a1df-2671-42b7-9689-7b24901a8080@sirena.org.uk>
References: <tencent_E3561AD45714CD407AEA6E39D1013AFDEA0A@qq.com>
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
	protocol="application/pgp-signature"; boundary="uJmkZWrSZfjTxzV3"
Content-Disposition: inline
In-Reply-To: <tencent_E3561AD45714CD407AEA6E39D1013AFDEA0A@qq.com>
X-Cookie: One planet is all you get.


--uJmkZWrSZfjTxzV3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Nov 29, 2026 at 04:38:06PM +0400, Jiawen Liu wrote:
> spi_controller_suspend() logs and returns spi_stop_queue() failure but
> still marks the controller suspended. Device PM does not call resume for
> a device whose suspend callback fails, so a caller that checks the error
> leaves the controller permanently marked suspended and blocks further
> transfers.

This doesn't apply against current code, please check and resend.  Also
the threading for your series is broken, there's two messages as
separate threads with no cover letter.

You might want to look at b4 to send the patches, especially it's web
submission endpoint which avoids having to configure mail:

   https://b4.docs.kernel.org/en/latest/contributor/overview.html


--uJmkZWrSZfjTxzV3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNff4ACgkQJNaLcl1U
h9Dn3gf7B7k6j+KLcbWdXN9MzljXvbr11dwWiMwzruUGUm1nkrTcoPKp4T3nQlbS
fw+x2if10elLTiUHYdsxucjQe+7qGu2woeoqVd2c3usJNBNq40s7x5KRToRvRcek
1LaXryilctkW57qaINIJ5wbG860NPkWLw0vvNsXso+sDbtSIRMJpu+T+qqWH/yeu
ko0KYCp2USGjXVZ7J6YGUBQSptB8FoJaDpFUn0TdyGrALUQpGCoOKCw30Q3JUf4v
W+OWEx7B9QOM6hMAnCJzWSMUITwz32raVesE85Rv6lU9eFbaA6N6nY2EMsC5ih3b
05gX5B5DZxNbdWdma93nLhkuMy16iQ==
=Pd09
-----END PGP SIGNATURE-----

--uJmkZWrSZfjTxzV3--
