Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730457;
	b=abU1ck7SzVuIWhSp/GNMmcFQLug4jdwViRxS1yk69OWdSP2zycaNMBN+nP8bc7wkNB4h
	 DsMWZcr3Ia0o6PS6BCRRkN+/PWHJRIHdJ8rVFcwZ+6mY5OeTyZLMKxskArLihC7iWJlBJ
	 vsg/SFDDlR6AAx8IaZimaBunt9zN6VmIU4R+BqC3hmo1wGVFQysvrAO4jW4iKi1YwDZSP
	 zYGBxnXZF8U1sJRQTBN1saJVul0vq8D2HeeSX3TuqRtUycIhWeXradgehD63eiF2fQEQH
	 bwcYVFhZlkMN4e1+AfQJD3gpjnHvsEzFuFwMI3i0ZJC3xkJWyADXbyTpcKd2MiSWH+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730457;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=MyginUeEpmaCOcfMXh7ItqyUk4zrCd5tLH4QFQqojM4=;
	b=zqEP5aLFc8544pUcuUAbGtO9IXuvWi5kqN3zf6XYcd9WVRywFN/Ea7vZOWZkoJagFb/x
	 R0SmFDKxaq5VfOkuswyT5mbeSFaMuUFeFMkcccW3TyJdayiCa6WjTIKlnVkJ/TdCNEoq4
	 thQ8K9ntT4vtQ9v0vfDIN9ynztY12zEotO7FNAFfev/XNXZYpX04X2bu2GJJDrPF/Wc2K
	 I4qGBx5iy4f2FvKxYQYTrGhybAcGgvgdwPfYCoskBzmG5b9hBnEDbcdxXDULRZ8Karv8c
	 PPGnl/JdPLSN8y6mo7c7yVnPAvdaaFkBtkwCZC4qvYSLusZJyoyflWifoGhGhq2hGsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEgHcVDR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83357606A32F;
	Tue,  8 Dec 2026 11:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEgHcVDR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F4D1F0092B;
	Tue,  8 Dec 2026 11:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730457;
	bh=MyginUeEpmaCOcfMXh7ItqyUk4zrCd5tLH4QFQqojM4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NEgHcVDRR98bSKHhhwp/mCzGIGXmt9BfCqCWuWsYIUS8kEd6HaQeAt5I1ZA7YvUgU
	 83tmFqrPj2WUz7GSXcBMjDwBP/INexzS+pg8bwCQ5ScrL0tplPSua6ozfQHapFmE4+
	 pzd1yQwb/WS6UXF9rGEBqkBAEIPe+zTOM/ZJstL9hbYLZYC0bC1CnRpCnPonskEnSQ
	 k8Lym5Wd7ZDnPjYNK448akB1ArJa8Z0sUjIALmkzsrrmTzRtRAyBLOdEmTcZ7Dja3w
	 N8TWorUg6MCO4Q8tR9hK3LO4Sw3yhcSS30Gz4gwSi5tyCi+fpvj/tAnUujr3HkcJ7O
	 Qpb2MYu/7H6+Q==
Date: Tue, 8 Dec 2026 11:47:32 +0000
From: Mark Brown <broonie@kernel.org>
To: longzhao@ambarella.com
Cc: linux-spi@vger.kernel.org, Serge Semin <fancer.lancer@gmail.com>,
	Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/2] spi: dw: add Ambarella CV75 quirks
Message-ID: <d9183b9b-21eb-49f4-9d7a-326638a7193f@sirena.org.uk>
References: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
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
	protocol="application/pgp-signature"; boundary="pW9mKLCqMsRyQOoG"
Content-Disposition: inline
In-Reply-To: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
X-Cookie: Vax Vobiscum


--pW9mKLCqMsRyQOoG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 05:18:24PM +0800, Long Zhao via B4 Relay wrote:
> The Ambarella CV75 SPI controller is Ambarella IP, not a Synopsys
> DesignWare licensed block. At the register level it is close enough
> to DW APB SSI that a full custom SPI driver is unnecessary: reuse
> spi-dw with small platform quirks.

This doesn't apply against current code, please check and resend.

--pW9mKLCqMsRyQOoG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsX7lMACgkQJNaLcl1U
h9BwFAf6AgrU5+UvrXNWD6BpKEmZZFNfxkgGZtCow0jdJaxs/w575nE1MCuBMvtQ
RW353mn+2n2Ca8IprBVnrL9yiyYUdI38pD0byHTCer2+Yf0ev1G1XW0V4n+tBip5
VNgjobKIY4pYPuueE/fMhT+49tBjF62I5j5mfuwY1orYxHNO5i9jjWz7hIFfig5I
CgbWPw4DfsG3SdsAjN/VGPoI+NVJ5Yv1qXsRmmjcfYngMP8SJbNt05oA29Ejm3cO
vgJJ2YgF67lJe30P5SrWeJrVap8WSvgjl5r3vCFeMdSY0bWqR2766XXfnrPSm6MD
i9/2G8v85ljz33HsYEkli+I5kKFwDA==
=Xmd7
-----END PGP SIGNATURE-----

--pW9mKLCqMsRyQOoG--
