Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048239;
	b=GECSq6TFoADwbeChby5bOUQvlKVFZMcvS6qC/1zR2B2qzJORrdE7AUjkG13pT6CIkDNQ
	 0eoAHThL20KG/HN0KWcf0svlxusCb1WJ7vYPTmyHV6qssOowIVU2L8qlJkO6cdn4K0zPC
	 K2Fn2b46pId08Et0VVlLrIBFsZ2LsILecOMy87vpA/BUoxhD5uob2lQmTDQrBiIppUUoF
	 RQfT30IoIhlSCA7G5NflNRFY00B0+5Q3XLKXGP81AdPXE+fqXxacsrBugNTiNP0WMn6e6
	 jLrgGmocuqORXdVPPSXEiTJBV5PcAZag9hynLcAFaY2kkisjf0KQp/6q76b2C+ns2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=8BtrMFNvG+biT4L58zqc52JS5UlbxvWeUAZFJgKH2NM=;
	b=mXaajHgSSP36XkUoWWEXDQnM43pg1myYJosCZN0g6nuRaNXP6YNP0Nuv4tG0A5GRBCaA
	 5NRwwkaktalIBzD89TpSoSPdkszC6o5butCEr/+ZAopJfnLKxo5LOsHEn3vT0RJa/oDqL
	 OR3qNYwZ1s4KuxKqyEc5ArKzuOlVk759biERVti162fLbLlxOVn0jYKnUmSPvwG3nLl5z
	 l0d7TADKuyuuWOvEdeikL69DJ3uQX+r44ipTuMTiqNWHpflLvfeKaiRSonbQ0WzcMbYvs
	 uJIxsH5oTsJs8SBgYY8xaudgshdNQaUvLGe3iv5VnhF5ZOsBhdLCo/syHurhMasFKtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovSrkobc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD759606A68D;
	Mon, 30 Nov 2026 14:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovSrkobc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7EE41F00897;
	Mon, 30 Nov 2026 14:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048239;
	bh=8BtrMFNvG+biT4L58zqc52JS5UlbxvWeUAZFJgKH2NM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ovSrkobcuFhX8FPfrW4UjRVz56KBkkzetm/+hDsXATyxo8kWWZRVnk6KjUP2CF6Em
	 yKf7UxPj+WROkTbRCor5c+zOtBhOisL1RNTBRuS2XLe7EwQbSCDMlN4pJMOhsteOzV
	 MuZa5ReODGOTyKI4N0zwZVRjg+wttsXVzQeALpoNnyD2kyIkbWJagb2/4D/yDoBocy
	 hKcB+erXRxPFPxeF/MOqamSk244E/lhLNIZDvELbI3FeO/tkrJJ4mTtIQzaRthljOY
	 6oLmln1hWaGjxBH3uyDvEeGS+rbhqItc54NAF5jzzB0aC268jEpuHOzjaqtTayymiM
	 pDOX9v620BHtA==
Date: Mon, 30 Nov 2026 14:17:15 +0000
From: Mark Brown <broonie@kernel.org>
To: Alain Volmat <alain.volmat@foss.st.com>
Cc: Pengpeng Hou <hppiscas@163.com>, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, linux-spi@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: stm32: select GENERIC_ALLOCATOR
Message-ID: <5d993c47-3e17-42f2-9249-408aa799d0c3@sirena.org.uk>
References: <20261130124050.73934-1-hppiscas@163.com>
 <aw2BKKZYx8SJEqdj@gnbcxd0016.gnb.st.com.gnb.st.com>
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
	protocol="application/pgp-signature"; boundary="dSIPUgIAGFbIZlLA"
Content-Disposition: inline
In-Reply-To: <aw2BKKZYx8SJEqdj@gnbcxd0016.gnb.st.com.gnb.st.com>
X-Cookie: The Moral Majority is neither.


--dSIPUgIAGFbIZlLA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 02:59:04PM +0100, Alain Volmat wrote:
> Hi,
>=20
> thanks for your patch.
>=20
> On Mon, Nov 30, 2026 at 08:40:50PM +0800, Pengpeng Hou wrote:
> > The STM32 SPI SRAM-buffer path calls of_gen_pool_get() and gen_pool
> > allocation helpers. SPI_STM32 does not select GENERIC_ALLOCATOR, so
> > a COMPILE_TEST configuration can build the SPI driver without the

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--dSIPUgIAGFbIZlLA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNhWoACgkQJNaLcl1U
h9AJ7Af/ew/SwJxQeMbiRY3ZivT9+BS4eTwtfGBCNfDiiAhEzn90OCTy9ffdlMHD
Ee4FMVgZZ/ciyKdNS1sSSMXyGhasUsCS8qLkTiKyHS/Jwx2B/AQwSiDZJdGUWe+O
SuAIwUSrnY3SAPY+PmdolOhZv9i+E5qZYUtt6QmMMHpqMqSsxlhsw1rEfrjL3pYj
qDO/GTd3bcNl79BarRmnOzFkjX04f4tNMdiHAWQnad355yn+ND3EwDNyQvmk/Izd
yvxpxfcZufeklIgWuOqUlyzAhwQBDrAx3GEL2w3/BbUhub2TbtK2ae0DnjR43Off
c+l2sADNpcJARsLihOLN9SG6EjsOJQ==
=iEL2
-----END PGP SIGNATURE-----

--dSIPUgIAGFbIZlLA--
