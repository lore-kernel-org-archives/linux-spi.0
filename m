Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411225;
	b=2MhWe11fLLJTkJzIUXyCRpDBpIu/3SCn1G/Wq+x15eUfHrl/oF/hTCMAUiF4NqzEidjo
	 Wg3KhzagNVe+3EkUzdTWH23AFBkpT6bUPqzS1G2M5QAjzCcH041aOZT/hph3x3CqKPEDJ
	 fLD7KCDURmfITEhfZWkjTmz6pK6rv33bf5kMQR1oV2w2nojkpZB1fFuie58b++YVPHCvr
	 Tpnwvb7Sm2RlQD7V0UFYs9Ai85Y6F6edEEYVp8FRxsLZrf/n370sBkq2U/cg5Z2rCndiR
	 hvDbMY8SxuXSgHOY8wuj41RFb8sgYZESX1F/N4RzTivUq2P9qOR1WtWL5o1l+xKSVug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411225;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=vqNZit8+VCmhDdopUAReNVG7xrPUHiyrztyG+LTzhfk=;
	b=yEq/tdGZ2GV0JwbOVjI9gYpi2w02v2x2HnWKwygZuoxEOBIMhUuV0y6+Wigq234FBkUi
	 PbXhiz/CtnTiCLqXg8egtNtprZzUinl9GWJavFkr3IMahD7CE8OPijWe8zW6iNynOX5zy
	 BrEpbYD66P0R0+1w9f0Mq2mSHnL/WO1jSkHGF96qUkY+aWjtweFQNa3400xKHx1zYletj
	 B43hr7RmkkWs29nJ7z7Wd7oWoHzHsXvo/VLoY6knII+KJtFJoO9CQGcIsHlQCmPh2h2tS
	 C7wukHttaGOSbXtJGslrVNOrYU3fW0WwJd9TPUaXTPnInbDiHw6n6Y1+BeScekeURmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlDRkNA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7353F606A68D;
	Fri,  4 Dec 2026 19:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlDRkNA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47421F00936;
	Fri,  4 Dec 2026 19:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411225;
	bh=vqNZit8+VCmhDdopUAReNVG7xrPUHiyrztyG+LTzhfk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KlDRkNA2Hp4lkwiGvyohh0XNb4WQuy5ne+4p9dwj4zaiiONqZaLmjMT408j4cQer6
	 auK+dMiR/gZVHVIjPJzcfNgiZUtYYSXYVnulpu9YB1zVLT7sJzu//hxgyYJY/wCOrM
	 jmA9xnG94fES0bRoFU+BY6hDvohM2yYTMIgTkh78wPZCwaJenxu+fdho/FfjoK41zM
	 0g9J/I00cOdqDWl6c+41FnO9GiDKIsFDCI5nnk2OJXPGjHtFEuLmYsJMAjo9j8YSdS
	 ovMF+K8qx3HAs0yYrGUMFQf/5Y8lMVzTj7Y0EiTXGq1Uaa9mMDXPdgpcRGOMdkPPhX
	 w+Q27ZLcDmdyA==
Date: Fri, 4 Dec 2026 19:07:01 +0000
From: Mark Brown <broonie@kernel.org>
To: Shuai Liu <847807867@qq.com>
Cc: linux-spi@vger.kernel.org, rust-for-linux@vger.kernel.org,
	ojeda@kernel.org, dakr@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/3] rust: spi: add SPI driver abstractions
Message-ID: <50ec630e-68c1-401d-b0a7-565c0c313ffc@sirena.org.uk>
References: <tencent_5FBF490F375F4C66A2C8DD421A8E8542FE05@qq.com>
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
	protocol="application/pgp-signature"; boundary="I8T0UrFnSzYJnR0x"
Content-Disposition: inline
In-Reply-To: <tencent_5FBF490F375F4C66A2C8DD421A8E8542FE05@qq.com>
X-Cookie: Function reject.


--I8T0UrFnSzYJnR0x
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Nov 14, 2026 at 09:05:04AM +0800, Shuai Liu wrote:
> Add the Rust abstractions for the SPI driver subsystem, allowing SPI
> drivers to be written in Rust.

Are there any thoughts on this from the Rust side?

--I8T0UrFnSzYJnR0x
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsTD1QACgkQJNaLcl1U
h9CCFQf+N4QiJ4Sp0mwUUQsunK3BLb0eXBA0wz2bgP2B3FAEtriumt9zcfwZYR9F
u2m+/i+DaBhMiStOVbCXPArn5KZZvHqDECq1KFwma1fofG8ImMH51UE7Qti2mk15
ZfyP+sLYmCaFZ9dJHyuTdlshzREVS5F9AmbiFIDX0lC1V1ckiptyBwqC4cped/VM
R0b/abunzY8Wt9dV5bvLEK1Z9rU7o8pZivMEOQQB+8hXA35CwIyz8unYs7arfWHI
rWQh1oMwVSxL6/4Ka8uiQCmbX3JCxJdtOqS0YouBsSluyyJr20NL8RFZMhHsFmIE
65FPephbp/zJGPW7NIKrsHV10H5R5w==
=QtBn
-----END PGP SIGNATURE-----

--I8T0UrFnSzYJnR0x--
