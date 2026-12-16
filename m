Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422460;
	b=AkA20Yd2OfEa1xRRP6GJ2Hcz8rcRMSeu1IiB6WIyUUzcy2rpnEbuGq08NLC0OJ++dcFL
	 RBNoSjj82FlahLOKxsZ152ysQB/oUMfjG8vZihPv+WZ5ww5/Qz4APUW1V5EofnkbLEog6
	 B1vdjxliJs7W6ja0UEnJbuELI67rd29Gkm5Lk9qtsgyd584IVgR9zAw8JtCPZY7HBPsMz
	 ZBAUiMgdH1+zhdCo21GI4YrcUXwP+9DOha/9ufK4aOp2tQ24znQ3SwOI1C3+LTlW2v8Yz
	 OoIDyxkNpzmtWVbTQa4ZV+5AU9h7S0J4Fx1Q++6GJJu8eYAwHxj4HKQ4wQ1MTLwo4uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422460;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=z7Bov4lJipRtjFpr5ZikdjdpMWYsCBWWlBIaWGXBDls=;
	b=PR1RiVCIK7kB9lb2bGBYosTZFi5nj7aU3vmsIS+JZbe07NCFzUorlWLsDfmCsaVEOVse
	 z5rQ1Sg70KKsdcmtQYzU3N3bd8QJj8m1EJ3xV3km6OSq6jC28p/rdutxSsiewBBBSeWCG
	 un6U8XObbBh4i2b/N12VYOA1q8Y9UKueNOsxHc0m44Up4TuCeSoSUMJscOcjNzUADyYDL
	 GxQoBqGwVAy8lSjH9PqUl5zbwAWC5pJyp/A6RoPTvTI2Ia8latVAnAMiEBe3jJT/Xd7/5
	 GnT6vfIf60YhOT1Xz7e/WTw5UiKhe8NoToF7R2/piPzYlUE5SvVJSLGPDNIIBn8YlBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cQE0a/u1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CD4606A31D;
	Wed, 16 Dec 2026 12:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQE0a/u1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C881F00936;
	Wed, 16 Dec 2026 12:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422459;
	bh=z7Bov4lJipRtjFpr5ZikdjdpMWYsCBWWlBIaWGXBDls=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cQE0a/u1T1Tsu3h1o2mp1rSXyBlQvS/pERpOTmwGYZHH4J1X8hKzP7XiGdWtE7pOW
	 AGel+cNvFmqiqoFbygw+9HyUdwv2jq+Qmf6vI3S0fLRSqB3U85Y/NNpFY8DHxNWmbZ
	 JcjwCBK5lJwdokH/adVeztYXUKhGCkmTZKFbdZWR4k6ySyVNQVOPfKxtzvY1utVmXs
	 YyDrtqCqB3/RLxnXKbUNXvb4B+NFrFgkr26t5pXoelmSt/yQxZwD9bi6Lbca1tBdNb
	 uy39pkConePgPLfywJ6GGLtUhoJJZz7vbZPLhJg++LREn++Yi9zeV4u7CGZV0sd9us
	 vWBqikIR2K9JA==
Date: Wed, 16 Dec 2026 12:00:55 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang570808@gmail.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
Message-ID: <c352e98d-18d6-4fc2-aa06-76a31407d9f4@sirena.org.uk>
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
 <e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
 <8e654b1f-061d-413a-8c75-267687cbda63@sirena.org.uk>
 <874icdebg9.fsf@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="Xj0/RXo8zgiSAHWw"
Content-Disposition: inline
In-Reply-To: <874icdebg9.fsf@bootlin.com>
X-Cookie: Auction:


--Xj0/RXo8zgiSAHWw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 12:01:26PM +0100, Miquel Raynal wrote:
> On 11/12/2026 at 12:36:18 GMT, Mark Brown <broonie@kernel.org> wrote:
> > On Fri, Dec 11, 2026 at 01:19:51PM +0800, Jacky Huang wrote:

> >> For supported SPI-mem operations with native CS, spi_mem_exec_op()
> >> calls the controller's ->exec_op() directly, bypassing that splitting.
> >> With patch 1/3 applied, the driver passes the entire data phase to
> >> nuvoton_qspi_txrx(),
> >> so a data phase larger than 4 KiB can reach i == 4096 and call
> >> cond_resched().

> >> Since that's the path this patch is meant to cover, I think the code can
> >> stay as is.

> > You just need to pick a slightly different number (say subtract 1) here.

> Are you sure about that? I tend to agree with Jacky. Regular SPI
> transfers are not concerned by this, it is mostly to allow scheduling on
> big spi-mem transfers (several pages, up to a block). In this path,
> spi_split_transfers_maxsize() is not called. The only size limitation
> that was enforced (through spi_mem_adjust_op_size()) has been dropped in
> patch 1/3.

This is also called from _transfer_one() which will have an issue if you
get something like a firmware download going through the device.  It's
not going to be the common case, it's far more likely that a flash would
see large transfers, but for how simple the change would be it seems
reasonable.

--Xj0/RXo8zgiSAHWw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsifXYACgkQJNaLcl1U
h9Dd+gf5ASVFC4emOCYzCEi0Yqr+IudR8GgB3x4LN+/OeVmsEBUVhRb/UsPDAmRY
P7f3u/cvmEVrTriJRsaVgIvL3HwnRN0LKFto3QwNoyGKehX1hF3Y5WWnd8mQXHaE
SSgJCeWa6BKjIDOoHqSDHhqkfRvXT/Nn1lyksaE70pcY02heIBshdlzCLoTsm34i
8a4zGZI0jjaQ4Xs8iMtvTN4UbUBalklX0BcoM+fgWG+iElPC3AG9dUUxUwihf1kQ
XFC8HZsFSyFwtwaWLN6ApbM6c8GNaKstkCYHnTLz/unaicF0QXsnw3j/Shph8ZRz
RjjUC3MgvxJ/y9E/GN8whC+azQrJIw==
=+TPc
-----END PGP SIGNATURE-----

--Xj0/RXo8zgiSAHWw--
