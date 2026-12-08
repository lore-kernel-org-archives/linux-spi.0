Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757672;
	b=qNIiEm9uOoev79+qqNeUMDM1CaPLc5XuMPg6P87Ect/AtWNIy55hqBhkhg4/PbWKVgQF
	 o6jf0wGE1C8IsJAV4KBKZifcAdBqUKYmoSsPsrZUDwoTo6k2w5qIli1ZFasHh6e6M2e75
	 IxOwNz5O+1u15hT2u1PhRL0XSY+yVKeEIzqoIG1pWuK3MUOkn9+Fj1LqM4ddCiSBPs1cB
	 5LIjfjn8y8/Id0fwcS3LkMVcA6Qz3IQ92kqMtLqPmf9+3UKEnTARxEg04WLOFji78NVrN
	 +MI/5w+tmGicLdpPF1lzczN8H2jEVVzIaCQpqnesePQPd35QORQpR5JeRU9ogGvfRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757672;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O4iBK+qxj3T0R+DgN9dXzk/vHlPQWL2t86HlvFbWYgY=;
	b=pIA+yT4g2zAGZfk9HcGLzBkzv7qryeEHKmNLVWlWHgegSdT8UvEVRDMo5AambzH75ie3
	 Z43Wafo5hEBcxzzk6NDyd8ixfP0yuiJszvIi0u8k6lIjVirVSMhiSj5sowC/KB340x7Ur
	 dNXBY5Yw6ayLH5jVMLvqQZGh3xDgDKl1fI8ECzhBwyzj8A4JQEy5K3NOfUl9I2QcrQsIW
	 d4GKCJB15LA+ovb0ZdeafPU8+zJ+slMFqHhLNcKZbgIAjxyWmwPRtqPiVnoFx4JFPcnCt
	 NQfGQXFMqk1kmsjgw2Q74graWg65GTWbjs7xR7n2lhkyOXc4V8uu8928jLHPBCQPTpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwDCfRSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB56D606A32D;
	Tue,  8 Dec 2026 19:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwDCfRSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4001F0092B;
	Tue,  8 Dec 2026 19:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757672;
	bh=O4iBK+qxj3T0R+DgN9dXzk/vHlPQWL2t86HlvFbWYgY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iwDCfRSLGPvKiUQlPGVeLVurB6GXORYzrUG011MlnT7I1xm1Dvk/KPcCmtlPNc3oC
	 d0DayvJ1B1RrKSV6yyv7UCA3xyvGBpqz/1U29EhkvsDFwvtwYkUoIr8bO1dsT6jEB5
	 C17qPTPXBeLX1EVxSFN9v+iuESlh+Zd+TRwaM6jq2lnCpq1xIzIuG9+f1Vlq6VrsSk
	 E110mfdOy7hoGethLxvYAcy5XyaTpl/TI5AH/1HUsEzLw2n+XW/y+QlaOyAuSWMKlZ
	 hFOjFWZIoDnhE4MEirc5D/AsnesippjbAVOKBP1PPSeIu3B/Sn2RIum+XSvhhnrJ9B
	 1mDSlGtrPRJYg==
Date: Tue, 8 Dec 2026 19:21:08 +0000
From: Conor Dooley <conor@kernel.org>
To: longzhao@ambarella.com
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org,
	Serge Semin <fancer.lancer@gmail.com>, Long Zhao <zl020895@163.com>,
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: spi: add ambarella,cv75-spi
Message-ID: <20261208-grime-corner-8abf6741d931@spud>
References: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
 <20261208-cv75-spi-v1-1-f445f8090c65@ambarella.com>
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
	protocol="application/pgp-signature"; boundary="n2UofTIt1cjxZTD1"
Content-Disposition: inline
In-Reply-To: <20261208-cv75-spi-v1-1-f445f8090c65@ambarella.com>

--n2UofTIt1cjxZTD1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--n2UofTIt1cjxZTD1
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhYpAAKCRB4tDGHoIJi
0hJLAP9BaY+Z3E73A5Q8vFApzEc71B/gozrrM8e3opL9TImdiAEA+tHmiW6fyyp8
B+r43bCwWfG9QWHHjZpqc/GYWkNjoQs=
=mOfz
-----END PGP SIGNATURE-----

--n2UofTIt1cjxZTD1--
