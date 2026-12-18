Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619667;
	b=oKkwrbY8ONAdRt/MPhMH2+oT7OhrRvb9HaoDmOn2obEFkCkFIqsPmJDRgzHo52lGGjah
	 IciXUe26sTvHISqr860oJz1aEMd7CUJwp2lqh9dDTEKbBNlytLBb11+Dak7mfbjTHPPlK
	 CrdakezQBZXlzr/9GV3PKeNm5S5KOKFL5OtWpw06jRW5ZyMbabZ6VDkcx7UT/+bJM0N0c
	 8R/cyrB7Uz512gkNkrP6FqHWqNeiS5AkN63qeTNwRNRK074h+n4HJZDHU9Sl89KN1kSzD
	 6w/tPpBoRXyUQqh3O+sPPXJmL4dANEOW/3pxDDBUFwEn5qXiG8FBuDnBiPq4ev6i6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619667;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A8ZMqB+knDj/1fDA+d4fQHfsqRfbSOUNMUIuA6xa9vw=;
	b=1CDvXzl4aN02Y+fCIsLu4DfLabPmAuX6xpnSZhlWgi90k30mHWeWlMSYe5YzGnnM2OpP
	 MttiuqrkV7HpCwhczqgHGz+ZCDkn4Z/SxbotPtWF1VcowjDDcko/FW603tYiORyEJYTTU
	 Tocfw/vE05xe2vFkzrYPFvo7M3K8l5E2vJGR2aiV6FK8SKzIBK4XvopmQGTiOcdnUZqbZ
	 k5vAeqKOn2rmitUjhOupKmkSSfuxKHZ6jsXwZ6x0dgmPjRKg2AvtoVyr8fl45W7OKGp/a
	 VbFaHmYNh3MaQaXkN7zHvHVH75L7R4wjXaJEUTcuG/GhUpT1j3NSACJcrk9crknRFlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J83wWmSV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29FE606A32E;
	Fri, 18 Dec 2026 18:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J83wWmSV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3203C1F000D9;
	Fri, 18 Dec 2026 18:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619667;
	bh=A8ZMqB+knDj/1fDA+d4fQHfsqRfbSOUNMUIuA6xa9vw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J83wWmSVmCFbPq3xSu5+XmcfcCKRn+YDfuIq8lRx7Xe6b4jimz4lY1iCwLknRIm4s
	 jq9zePJXfTIW9XfgT5Y7CLn7Zsc6XEmCKI4AgVYLVMTazNGavS1zjopFoQ/TCj8zq/
	 NEtreRkC+keRCNxEw3KzMXAHakNieSlGIHhMg86w9vm2PCjje63YnlsQWPjIug340Y
	 sixVPnDQ4TACOwwlo+FMBuSRa9+CvrRjl4nUcssN20MBspPN0ljRphdLEyJe0MdvXB
	 qPxEJflQQ0mRl7vxfLInwrLUhxFW7TAvIJLa7FpNRAUUxfTy+D50BD03nwaiDBZF1z
	 SZcqSxyJI0XIg==
Date: Fri, 18 Dec 2026 18:47:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
	Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com
Subject: Re: [PATCH v4 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI
 v2.02a controller
Message-ID: <20261218-depletion-washday-5a692746ed16@spud>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-2-prakriti@synopsys.com>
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
	protocol="application/pgp-signature"; boundary="nfcaD+L4W70NILkN"
Content-Disposition: inline
In-Reply-To: <20261218071053.127477-2-prakriti@synopsys.com>

--nfcaD+L4W70NILkN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:40:43PM +0530, Prakriti Sharma wrote:
> From: Siddhant Kumar <sidkumar@synopsys.com>
>=20
> Add the Device Tree binding for the Synopsys DesignWare SSI Gen2
> (DWC_ssi v2.02a) SPI controller.
>=20
> The schema covers the MMIO register region, an optional second region
> for memory-mapped flash access, interrupt topology, clocks, chip selects,
> and DMA hooks.
>=20
> Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
> Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>

Signoffs here are inverted, Siddhant should be first as the attributed
author.

Otherwise,
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

Thanks,
Conor.

--nfcaD+L4W70NILkN
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV/zwAKCRB4tDGHoIJi
0i9CAQDbTHeCmXuXzqyWXWtVjcazR3zYLRcdE2+bme3fK+Rg1AD9EdrW4pE/hei8
GbBzgeNIf/4K/aFBZY4Py9gNy1DmagA=
=fndm
-----END PGP SIGNATURE-----

--nfcaD+L4W70NILkN--
