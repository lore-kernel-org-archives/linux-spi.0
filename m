Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439913;
	b=NAWDyTK1x13BaeSRxuuYb3RiB8yR+V44y+UwwyZvYrF5hSZaBYKsfiUIWyTYngdAixFE
	 0w0f8Gw970xTxGhDhw620C5XBCJ7uXph21ROCXUkDksDDRYVAv3oX7rjMQ8F4CsVSjSyz
	 d0+/MrRcwq7r2SswdSSoK2/H3jsDU3EHxrVAOD+Jk7nXoXK0+JCYPPSYK2WbhLNfQP6Cj
	 +yRlLafCxLh1jHUcfb5b+UQG+ErUWI1T2u7rXKWl5Szl3AJxlueXEAWUj/0kLHYND85mW
	 jYGkEPzS6gTS0sXxROWjIaqfGTDlSvNTXaTAE1vAXdEAA98rvCSvgSa7fddgJUALWcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=kUWlLJZdGctGJgr4cMLmQOvGKVYOKZW5/Z2TzqZzLoI=;
	b=A1kIS7uVumivdhCzTRP/TuFh3cWjocI7anybQ1GXym8XOz14oaTdq0xgfHDoSX3jR2o7
	 e699PFhFSj+rrotBFUCoESBzvndTq8LeAQz2PpL6PByuVEMrkoTZdnpcFjq5s45K6Rjmw
	 nDneZng1wgc9Kr/HlxgfuN4VPc3uUezSuuJm24PBPwLSW3sYFSlVt1WX3xALBOt1qWcfX
	 nNIj+jwDLAbAxVAqAEKrn5D7mPh/E0kGs3Uw8FYW80fkmWvIXCNzSz4SifVJUe/dmXZa2
	 9OBHo/JmjG+pbrmSFitUid1EotGi0YsR6O+NhyEhPEDZESD3lXmMHYw3n/hOSQ++ODQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLoXTBvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A819606A32E;
	Wed, 16 Dec 2026 16:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLoXTBvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859781F00936;
	Wed, 16 Dec 2026 16:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439912;
	bh=kUWlLJZdGctGJgr4cMLmQOvGKVYOKZW5/Z2TzqZzLoI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VLoXTBvCR5jZZBuOYStU8joew2wmciZhGYl+58QNGsTvSU87BM5GCNm8Ln6J7+9ul
	 dfHPP51iHpis5QuMD+QolCT96UUnpiPXlMireSqkH9JUUuV6JmUTWRLPtX2GrV/fa/
	 P38Sw200X7makxZR0dzcGSeI8Q3nZwzqSOek5TzQ+LWVFV9cSXOg1VxKel+43sRxXV
	 X0XS3jPg+EmKKsMVJ4Bq655m6fqULGexUEYulsjFvRaJFJyjmgntnyBVvcTlK3IO1S
	 iGUCoRxr7N/YSqZJEhN1N6ghb9+tpSJJHQps8dACvP/rOzQImnfoEdc0iKGLI7P/wZ
	 ejp9bORy/b/2w==
Date: Wed, 16 Dec 2026 16:51:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-spi@vger.kernel.org" <linux-spi@vger.kernel.org>,
	Tommaso Merciai <tomm.merciai@gmail.com>
Subject: Re: [PATCH] spi: rzv2h-rspi: Add support for analog and digital delay
Message-ID: <1bd05750-d3ea-42be-9842-062f2fff6a2c@sirena.org.uk>
References: <20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-v1-1-e8e374234214@bp.renesas.com>
 <TYYPR01MB660357E4702D7390255D6AD6865E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="+3Dqze5QweLlqhNG"
Content-Disposition: inline
In-Reply-To: <TYYPR01MB660357E4702D7390255D6AD6865E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
X-Cookie: Auction:


--+3Dqze5QweLlqhNG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 04:48:16PM +0000, Biju Das wrote:
> Hi Tommasso,
>=20
> Thanks for the patch
>=20
> > -----Original Message-----
> > From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> > Sent: 16 December 2026 16:36

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--+3Dqze5QweLlqhNG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiwaQACgkQJNaLcl1U
h9BDPAf/ejs6L9dG9SgBehB2fA4E0fYwgWJVI94BDjZFtQ0eaJnGQV5VTl8K3wMU
0zMZZNGYM4PZC8J5fxrIC8Mk/Ep3eJ7Cf1FeCTBNlAv0zyB0I20h55Sig3bhwBz+
+r9dm7L0L3d7VP6N82pifS4xXCRj9FjIqdkEwLiJFwY9ZXaX1RF3kQVyGMTH91CB
MBZgUmfZL5rQR51+IfuaNfLk22LLQgqDYDcxdOhCUvbqBNOLlFFdl/431pfACvGT
k2XJPFUlg1qMcC1vHmehqR6pyVwGrTosVQx8AndCpWo0rHFvnV29lGlg8WuXGkNj
Yjoc0Gs2V7ReCWcM5QQi1EafqCj2iQ==
=5vs4
-----END PGP SIGNATURE-----

--+3Dqze5QweLlqhNG--
