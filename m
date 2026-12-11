Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992478;
	b=YrtM4to3Z+uIqBfzR1sz719mOtF2J2xHE0BeYP2o3oaY3EGJXTgIzmj5USxYcMVs+qRV
	 rUi7vxQ2R9BjZ/1ZoZWKw8gjLBLuSFzaZousiwWL+OizNYpQOq0QZblqeHvdn5v/ouVZt
	 BrMhczXmV/Ll8iyZFhnRDUSyGIQP6yd7JxUartVC6InAd2M6G4itLY4hMbplzaEKR+Wd5
	 AEaaYH3Mb3R7k2dEdLqImN4byHy9A01o7HWxjurfe76tktN6rDEEXvaOsnDY0PDp2J5Ke
	 cp5Esw0RW4uUqdZ9toqZRl+o9JfqvsBJHjMfX6GK0rTAv4sUnRXZLvI4cHJ0Wy/1i2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992478;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=1/ibxU31bLpan63yYX23iozs6planua2QWh/Ybt4ABg=;
	b=yKlSFV18XJKidvLwSRGaN8A6WW89BVJ6HIYjV+QyCV0l7t+ym85YjZFq7qzRFGG3GMa0
	 Zhr9tPaIA/acKGTPCeFxri46KC9RA/Aq0SZ1arLS67pNIVsu9JvN17vwj68rSf62aQgot
	 vNhVoieptSXM6eoiBwEy0Y/3ur5Sxw4kvGHHSxvjGJZ2NaoPyV+k1qLwrZVfZ3gvNcEXp
	 /6EUgXrIzpc6b2fgaenWdB4lmi7EJk6EhYdQ//nLlKzpUFDAPA9jZIO04tCtlFaDsx50u
	 unVR43v+CYnPo1J4lCiV2NNuHS9T8d640UjIFFiVD51ddlEW8ZtXvZIxGqYpGPRJhRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFjtVN96;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA8D606A325;
	Fri, 11 Dec 2026 12:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFjtVN96
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8ED81F0092B;
	Fri, 11 Dec 2026 12:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992478;
	bh=1/ibxU31bLpan63yYX23iozs6planua2QWh/Ybt4ABg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CFjtVN96JP4R9sCJYR/NqXy9/BaCTYb9V8q6iSXzn0j5n/7nOk7AAjkJlaM0CI2Py
	 KOkXIxtN959nykhlCbPrAOFVDodAo1pJmD3dmln0Hks8u0Bki//y2QAfujL8xFkVV2
	 0KjR125y6CS8PUYQgWTbKVuZDV6yDT4pE6C4bBpb6r3fAp++XKpLHDKSHh5I6ExnH0
	 LhgblrzVGMbRqcMwPtfkuD2sBsO4eEA9mkeSCvkQN23+s5LxZE8xwfjXqZEEojbymI
	 6lOBvD4i1kULU5Gq5DTJkp2kU3REWb14EidaljKAi5IwcMqywy1U8Ec+/26bl3+V+b
	 YhW4EYhfAJaNg==
Date: Fri, 11 Dec 2026 12:34:34 +0000
From: Mark Brown <broonie@kernel.org>
To: zl020895 <zl020895@163.com>
Cc: Long Zhao <longzhao@ambarella.com>, linux-spi@vger.kernel.org,
	Serge Semin <fancer.lancer@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH v2 2/2] spi: dw: add Ambarella CV75 quirks
Message-ID: <03c4985a-c9d8-49b4-939c-a5e216782895@sirena.org.uk>
References: <20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com>
 <20261210-cv75-spi-v2-2-8a2d99a83213@ambarella.com>
 <179690973719.176092.1864193727101773475.b4-review@b4>
 <2b42e92c.3c89.1a2635d7b4c.Coremail.zl020895@163.com>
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
	protocol="application/pgp-signature"; boundary="8HvfzmQ9UPbyOTzW"
Content-Disposition: inline
In-Reply-To: <2b42e92c.3c89.1a2635d7b4c.Coremail.zl020895@163.com>
X-Cookie: Never trust an operating system.


--8HvfzmQ9UPbyOTzW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 12:30:00PM +0800, zl020895 wrote:

> I have not found an in-tree user that relies on an IMR bit above bit 7
> staying enabled after reset, but I also cannot claim knowledge of every
> IMR variant. If you are fine with an absolute write of IMR to 0 in
> dw_spi_reset_chip(), v3 will do it and the Ambarella platform_resume hook
> goes away; otherwise I will keep the Ambarella-only clear.

I'm fine doing it for everything, like I say I would expect that it's
more likely other devices will need it than that it would cause problems.

--8HvfzmQ9UPbyOTzW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb7dkACgkQJNaLcl1U
h9A96wf/UWVnZ1OSnU43RoA2J3H9JQkaLgAAGLdwROTK+vOrNdY62ODMaIgr4FEL
FSxRm7AUX6qNX9BjAOVuGGhueI2WNZiX+fLthM7jOQ0msFuN6C9Bw8tLCN1ICZSH
9FvZK42uDEV43OYmbmFSeeFGN9nWvhbgAfdxVN73izd3+N8xnsXjJ34Zr6UD2Nql
Pf7gAWvxIHeDI+dlY7UV+FfyibQXf0LpVkEj/LE951MLN/SwVKlub1momCDo9/JG
/nvBLUsgVAyXZ+C13k9BG+b8yOkijmM5O/Xk5erQd8pTiJNCOzHNLBZHiwBAPOTH
pSQW1POo36eDqcYVd00CNxvO6N6/YQ==
=BDJC
-----END PGP SIGNATURE-----

--8HvfzmQ9UPbyOTzW--
