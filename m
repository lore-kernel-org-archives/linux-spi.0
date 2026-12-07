Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674461;
	b=2uw9KSRfyIEvhqJK+bn2XBOBhla8szEPt7lqLbnVZVAJNGM6zF2A7THnEGPgUhpYfzAt
	 tIpMJbwi20+UuHphbmmP6vGw65k9NifGIkLOo86kfah373FECzcABLmOW1cMmxgPktutW
	 0w92HLWpN7xRV3WlZ9u9ozsH4XeTjKSL3yqVM3S508Cy8GTQxGMgqPJsnEvCLu5+QnfVj
	 bg81AMnMhjy2UpM+LdhLm2YqAAGM90CSUgMcFfdxpVOGr3UuFzf7uBhDOL79LxNksJIvu
	 /vtg1zjMQLfg/Ohq2FAm217Ghars73Vvh/DxazjhaT4y4AuN6mSl4Y4Bl0QgC2lhZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674461;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6MEPCwICDh47b8BKIgp+8T84xWXC6AAGCrMS2liT244=;
	b=j9qGIeFVz0GtGNwlHohGWzUHKGt00fJ/sa7i7irSrUpjM6yiwTY2cmYgR/DZujwOKJFM
	 oPCOziv3Sf/JeU1rErxuP5eURbWlil4AZ8eEd3vKvT7Wrhj4cxlLgyP8+bJzbA0Vt32WU
	 2XwBONcokjflJstJbrH07CquXtzaPqXRx/n2cSDxgkKAjgB30mGky0sq45pW2dA5CjcOD
	 0LD5AhOGSvdxClGahwfhs4bQg9/AlTipWlkKOjvFVZi49W8cYhn2o+s3umaJyoHxAV9Hx
	 pZnn8hdpNv6RrSm3tpo5VL8qOWaHPfXRRuPi60BCh2/4b4FyU3xPvH8P9Mk52J6iFIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mv+z6mef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E2D606A31C;
	Mon,  7 Dec 2026 20:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mv+z6mef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14D131F00A04;
	Mon,  7 Dec 2026 20:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674461;
	bh=6MEPCwICDh47b8BKIgp+8T84xWXC6AAGCrMS2liT244=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mv+z6mefCp+Iv2VqDrFtWsFm3LAW0V7y50pxgvbw9BGWgzzUx5voRHUGRmkO96qVT
	 GIu/AOOFb5iOLuFeUZ/uKXji0FUQhR00Srkg2xs6qmPfFpv89YZo9TAsE8ccyYrg+n
	 zEirtSyKPmViJzjFvlvNQtGz3jAsm0VQRO0QSZGqpiUcJX/rBU4xtEHTqSu/do97LZ
	 b8pQ7joTrSSid8wNrnn2zmDeFe3CH5E4cCTaGswMXpYmjwxKcvGbL+a7k1LSCjU7kv
	 nszEtUt3CjmHI/f9rEFiV7TVtIp8zS82LKI7SGjEfeTDnOLb2EmLyKI/qyEkogDOoD
	 kri4NKP9EuUXQ==
Date: Mon, 7 Dec 2026 20:14:17 +0000
From: Conor Dooley <conor@kernel.org>
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Binbin Zhou <zhoubb.aaron@gmail.com>,
	Huacai Chen <chenhuacai@loongson.cn>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yinbo Zhu <zhuyinbo@loongson.cn>, Mark Brown <broonie@kernel.org>,
	Huacai Chen <chenhuacai@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev,
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
	Bingxiong Li <libingxiong@loongson.cn>
Subject: Re: [PATCH v3 1/5] spi: dt-bindings: loongson,ls2k-spi: Document
 loongson,ls2k0300-spi compatible
Message-ID: <20261207-lurch-wanting-e40b18234d67@spud>
References: <cover.1796607746.git.zhoubinbin@loongson.cn>
 <3e2a42f5b6c10dc9c7baa2e4742e323e3eae60e1.1796607746.git.zhoubinbin@loongson.cn>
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
	protocol="application/pgp-signature"; boundary="wNBYXqq4Hzcrlm10"
Content-Disposition: inline
In-Reply-To: <3e2a42f5b6c10dc9c7baa2e4742e323e3eae60e1.1796607746.git.zhoubinbin@loongson.cn>

--wNBYXqq4Hzcrlm10
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--wNBYXqq4Hzcrlm10
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcTmAAKCRB4tDGHoIJi
0mb0AQDt+L1LmVjlseMKQAApoyB5Iy8HXowM7jJ/VSF8qaen7gEAwe6D2p9GfRMx
NXeCC64yND5epA3x6bLPoBau6i6PiQE=
=Bq6m
-----END PGP SIGNATURE-----

--wNBYXqq4Hzcrlm10--
