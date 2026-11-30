Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046218;
	b=sWxK2EN/OmkMLqJ3sE5P61X7nZsqgJFhmyiRRRUa1/YUwLI6q0vD1wp/lFOOepjHPVYR
	 Pq/a4uw9ss7OFVv2NUFDxgOEnCi4RKMKRUarMhxIiey8Soh+2BFrsXiAoAQnDPDhi1Tfs
	 rPumcDLKI7AK3KWQL6hgaBB8OAkCCw/iU8pbZPjRyyK/8BUYx+AjuVMCB8l3zX7Ilu9+3
	 43mp7y9HiB1I2JZlST2uSvIZgxWBy995AQ6Joqqmv7MBe1cetHywFXHu50GTyM/qW11E6
	 5UIH+3dRKCp2sT2mV+y/BepdVQuANTearK9RjH35QoqpapIAdozHsV39Aa3veLfdztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=svjKUwmdzhk7nl4MdpLIXU4PQS0oR6hZbMPU7C0PeQc=;
	b=kEkIXiZG3fUL+EyN8ElsI9T8u9mMysvNS2XV6AC2jnVZQTGoqNKg4XpDelKqjQMrLXeY
	 cOHWPM2ojNuI6V3O2rPiqgPV27psXLgnGPJi9Ndw4/N3Ki3rpMdleAwNHHUKML+pknKW8
	 weBTN2u41cNenkhCxKscCSCmkftQeopT1GT2kkwuvtiNyA9aAxTnbid4vbHm0sWTjjinn
	 kJQXe6OmpafhsttGH7H9cDCxteG99cGF84Qa6jU0xyjzTFmJ16A3/s0Wqdeu77OTV81/X
	 7ltNMKEUvavVWK6tlN3Pgpc/LtO1nkNkgFJkxIVABjpzDoJcfbfgsXDQ8/0EOSKnwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwwbmMxh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12D3606A325;
	Mon, 30 Nov 2026 13:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwwbmMxh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7EE1F00923;
	Mon, 30 Nov 2026 13:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046217;
	bh=svjKUwmdzhk7nl4MdpLIXU4PQS0oR6hZbMPU7C0PeQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mwwbmMxh493WbKXYd09XYJOamH5FnLWQSwc3b9jLTF9wpS5svLDKOHD6rKPAIA4AC
	 +DzsfYMLEB6ZSt/xcV7RS4edYGDbRxXxnKA8RJplLT9ON7ccROf/aRoa+gW6vijNAF
	 JB0Ol9jyqRu7Tf3m7cBb7/7vl2+UX4taDcu9HHSVtE1yYcm+/cS/+0BwmBu5zAfU8A
	 MD/p3XVW4wiPmLNlEaC21X4B6z4iMJ3BSC1yW3lboU+06Rc0md/PcleJ+6CN5BdFJX
	 Ns7O6LZJJbnwT1IUu86aLTqe2nEG03q9gHB9P8H2wzub1HXHNYFgYDxhf9wlZfGw4q
	 9NzCxcGF3M9AQ==
Date: Mon, 30 Nov 2026 13:43:32 +0000
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Sunny Luo <sunny.luo@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	linux-amlogic@lists.infradead.org, linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: amlogic-spisg: fix managed clock ownership
Message-ID: <a6c65871-bdda-4c4a-a11e-574143331483@sirena.org.uk>
References: <tencent_A1AF5465507D4851046481AE8A930A20EF06@qq.com>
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
	protocol="application/pgp-signature"; boundary="K4AAq/jsfVnFrnQG"
Content-Disposition: inline
In-Reply-To: <tencent_A1AF5465507D4851046481AE8A930A20EF06@qq.com>
X-Cookie: One planet is all you get.


--K4AAq/jsfVnFrnQG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Nov 29, 2026 at 04:40:13PM +0400, Jiawen Liu wrote:
> devm_clk_get_enabled() registers automatic cleanup for core and pclk,
> but the driver also disables both clocks manually during initialization,
> runtime PM, and removal. Devres later releases the original managed
> enable again.

This doesn't apply against current code, please check and resend.

--K4AAq/jsfVnFrnQG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNfYMACgkQJNaLcl1U
h9CWngf+MmCP4OqnHGgrUBdAblHCE2cOoWkqaWWs4CzQAcJxoyri2idPNy/HyL6o
eNi8Vb3p7nggSpFveSBuptmAjijCIP4OwxrB9gAMgGzwPce0FHcVMXty+YJjl17l
dSheEUlDgPPHgQTBnkQU71PgpYxarW6ZdTVvrROFFBMImJnuI3dl/eVUls6l1HA9
AXar3giJ7jazN8eKBk6fdKlXtzLz39AOc2gvUM046ISf9DJpgO+RHZTukhvA7qb0
kd5rPnfJ3nuJD3VJS+uEBy6ATP7RLhSRADlqWaJwbao5tSrRcMfg2MY181XrAYUz
Z0DG9Zyv33hkF2x1xO6pvBNpykWH1A==
=rysy
-----END PGP SIGNATURE-----

--K4AAq/jsfVnFrnQG--
