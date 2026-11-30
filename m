Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046177;
	b=M6bSkgKojB6tmh8LDXe5DPrUqZni172gBGMg8fV2IHvxHbm6GXL0A/+6xp0F1htS2/iK
	 ODGR08e9AU79lLRd2NIUhrVO+DH8DuX+Ab6UI/q16KGRjJz7XyI66X5wHtiop5BDqnQLT
	 h7xsay1nDi+5EVACmJV3GJ9c0CBaxp96Z1ycJZ6iIBfXBxVBvm+dRVIMFbwKLfHLoiP6S
	 hzmFXX5iVU1nfFXChq/N01/8LwuHJypq9aUiAtNZsUIR8XSs+dDg79Ka3/d4Ky1jWWCtQ
	 TYzIzDVyukE9Em9FjszeiYxKx5LamWgBkPlotEKiQS0NaSNLy8AfJ/+ZwhWct4XgpUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046177;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=oSv2OsAluasNcZ66ZHnH0ymBKf5OojtwLsN9x2hqbPM=;
	b=UF50+JQ23QE2oygwwiIYS/2C43vf9k4OFb4M4Ma0wrssateTXlNcg9wETXAA4XNmlYbC
	 RbJ55eosmoScgxAGSIHng5dc4eLJEGWLm5xiY+n8fWWtVQzV7QvAGqpXtntcLF6UVPNyw
	 jXVG2c1+ur891jKxOuYnu0OwJQ5FXNgWnhF4tGIY8FAa2wQX1Onv8+d1pjCYtX6LoiyA7
	 XftdEnobYORpK9OplZbqxymnyL7pTnZxVkxlD5902WRRBVnIM3s6b6/1CMarGlLI0pTdz
	 O2YEoMuvaGeAeAPQEqHzm402LyNIBtokd5g/4TcKHhhtdbyFWZm8O/fcsI8bCA5LvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMumBFz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6A9606A32F;
	Mon, 30 Nov 2026 13:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMumBFz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22FDE1F0089C;
	Mon, 30 Nov 2026 13:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046176;
	bh=oSv2OsAluasNcZ66ZHnH0ymBKf5OojtwLsN9x2hqbPM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BMumBFz9ruiv10GzjIW4eFJV61hUVnuE/toMhR7MvsS4moV2c0/V9V1nSqxazWE6v
	 COzAaJnqx3QsDe+N21NRZtoewv3NQba1PGH30SvnRyr8r6EMnUEh52Iym56ykGyVWS
	 9NoRONdNmpunomG77daWBKttboNZJ0JzD1QBom/MLhwVCsmSc21bCvSKMvglOS6q7i
	 zJKHF795DUJ1zSnPZLjAEg/9QKrbr5KS1CKLfMcRJ+luvk8bPHH2JrK8fpvdk2akM4
	 iWTusCtGxI/ubAEXOwgE7Pqm2lXowlLukmgQkmiFESYrNPCh6RTzmyNx6fTqsnxidJ
	 uRf2i2Nte1cPw==
Date: Mon, 30 Nov 2026 13:42:53 +0000
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: dw-mmio: handle clock enable failures during resume
Message-ID: <414d78a1-d55e-436a-b717-b4ae12ab424d@sirena.org.uk>
References: <tencent_0DA73C40B35F904A82FAD3A21DC836DD4407@qq.com>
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
	protocol="application/pgp-signature"; boundary="he+9QO8hSMGzXDem"
Content-Disposition: inline
In-Reply-To: <tencent_0DA73C40B35F904A82FAD3A21DC836DD4407@qq.com>
X-Cookie: One planet is all you get.


--he+9QO8hSMGzXDem
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Nov 29, 2026 at 04:25:56PM +0400, Jiawen Liu wrote:
> dw_spi_mmio_resume() ignores failures from re-enabling the controller and
> register-interface clocks after system suspend. It can then deassert reset
> and access controller registers without the required clocks, and report a
> successful resume even though the hardware is unusable.

This doesn't apply against current code, please check and resend.

--he+9QO8hSMGzXDem
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNfVwACgkQJNaLcl1U
h9B9ygf+Kw1feXXUOhD8oXs12/7k/i2MNdIABRgFmFcKM1cGn920vxuHgT4goFKa
0yJeNUuO3IPwAO0bovZM7rfrFREbDMB4HwPKFUvmN48/q/lnzFCdp0QsF1TGEnle
rZs8XSLJVO3uF6bNcPp7gsXkWoPFnq3mT8VFLHGHdbojZQhUvL+bKfNv9QGY6x9K
b/P9QzmQkoY1hhvHWo55/Cp1RKxGJC44aFBlUWi/kJFCZZJynuIhpyI1OxdDCBBg
65McrTEpPntNcXk2kJL6LOFKCXtgoNMONPZDg7uypn7fEuCoXePqPwPDwvFiWSLh
VCwbFlLq+8zeeHhzfULfgCLdXULyFQ==
=EQk5
-----END PGP SIGNATURE-----

--he+9QO8hSMGzXDem--
