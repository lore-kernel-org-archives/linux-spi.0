Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511819;
	b=MTvy6TAlfOhviH7OQf29Sw4rWYlJL4bB+ds9/6/t5ovfcK6A9jDdBoNu/n/LlhlIApx3
	 FId4431OBv2YCqcyUGuyOp9qTLjAvjq31YpKkCjrK091wvkgkyKbC8tEU5yYEglUof5qS
	 uQ2pX915cKGzFJxf++KR710+wxvTj6lKoG0CZBhlqkihALPkhkUBW1m5Cw6VEwUVR6Zb4
	 0s9Vjtu073ln3zN0wltWjCkktxNkGOE8+ctqKVB68JFZYeWMKSQHgs8kpKd7MZfuHR0Sh
	 SSiTB4nhpPno8IxJPjF8N6H7eQmsADHXOAlZiObbgMdF+HwwgXxisT3n87DN70hSpaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=SDYejg0i99Rly2QQBgRTiFN5kf8Ebz8Fwp7vBw7ocDg=;
	b=fkNWKNv03ye5iRFmDlFOjmjWYODGqHODY8W/itdXNJCVp5KFFoDAYMghkAqLY2zzIwTH
	 yY6gQIEbNsxr/aHx3sE5v4wdWlB13IVM95Ywi6SMz50+RsbnbgAszbXrQMltFGRVibbq+
	 L1V7BCGxvozaqtg3mVxhFH6gF38pIPvefuNpWuIEm8RRORVLECxw4tuFU3H5+bZKyXstG
	 LGCfhcZpqHlzBFFsDlQgUUyya307xMmcEkWFAqr6X0rIS03TYre7G4H0AtdXCGJYkPoMo
	 9lrfBtSXPFXTz+3+4yCi2d0Qz/thTBJ9rkYQx0VMwc5qIV2twmDhyB+oXiSYfaEb5jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdXq1ih5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13AF606A31D;
	Thu, 17 Dec 2026 12:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdXq1ih5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897851F00936;
	Thu, 17 Dec 2026 12:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511819;
	bh=SDYejg0i99Rly2QQBgRTiFN5kf8Ebz8Fwp7vBw7ocDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DdXq1ih550ieULLdicaKfosqf5li046V5C06RECbewSbtbWtZZViugNbDrFY43Qk6
	 3GsxDvkmyTxTwcSIwMh44YcHLm2CjtSzxaDp+l6cINoQ+JOty2of7kDIcFf5dlGri0
	 E5afF69Y4gcgZzNxCMoSH6zF3hKGU7zKHQdbwBuOycCIznTC+StFhezd4Fglgmj5/A
	 HzPi1KcHCn57mr6Jsn3ATLP4GJw6u9SU4SCJ+szkQM5cIZDBBpItnbful+hiiEf6UV
	 NdHGftv0nvd/T+jyFNMPCvaanMLLYZkf/bsRg/XYtxWXb1yW2SfdBx6tfZJQ4iIxlL
	 MLcbJByZSMF6A==
Date: Thu, 17 Dec 2026 12:50:15 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] spi: ma35d1-qspi: Fix continuous reads
Message-ID: <4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="diEULdWX8lBOoEDD"
Content-Disposition: inline
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
X-Cookie: You are magnetic in your bearing.


--diEULdWX8lBOoEDD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 12:44:29PM +0100, Miquel Raynal wrote:
> The controller is arbitrarily limiting the size of the SPI
> accesses. Patch 1 drops that limitation, which makes it suitable for
> flash continuous reads.

This doesn't apply against current code, please check and resend.

--diEULdWX8lBOoEDD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj2oYACgkQJNaLcl1U
h9BZTgf/cr4cAeNEj+dYmH1q+r+QH8BQ7f2iZ0RPSsoX5LTHriXvbjh1rd8ioxBB
eYkV5v6a7PYg1IpkcRKAOLk75BV0JqIdPr+f+iuAIZf2gGH+V8F91oHJLyFjomuP
5cf2uQaoRFEKMM6x6trt7AYVlQDnw8HC8ayKFvCUNi3NQBfKDf6Xxhcgz+d2ayqS
Ume3m+TAQrrOJ4WCOix92KyUmibKw+ADrpZHEDaZhHqT7FwwpmxYAT543jQN+xRR
NP8OcurNffjvhVKFPY0ipr5qvPcsZwC/LIiYVb//0rIEHIYhHkySTenUtCvVSOKh
WiM+ZfiVvtaf4i59pBPtB3z9U9oJig==
=ZglP
-----END PGP SIGNATURE-----

--diEULdWX8lBOoEDD--
