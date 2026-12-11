Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029947;
	b=oKqMl6BHyBO6/3jDe9AzhfDz/UuDDS7hDeMYawb27yLonFhhXGOERx+HbDjHSTLIcFVT
	 ljBkOhFL7Qv/xIX2Hv7UwGbqe1Au+5M4xEEUw3ar49asJqtRjmFNyM9cK/6KQbSvPgaHM
	 YcAYWmBkmsAbxG9morZPuAtrqo6LRYRj3clh7ZVFE9E5fgFzQdir+yZY1zkck2U5JjQX2
	 Otw7o5rcmKtmxDHD7SGeaYKZNXMWUD+VZ6DgYvWxBlhxGJZzD0g3SPb42Y27tmV4Z9KSG
	 ytNgVKi+qjvv+OjiZX6+dxSpAUxELPFnYgJhuV7XED7bsla4EHYq20GVfyiIAiXB8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029947;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=5lQw8nCevFszTNrBKmTrLrzu+CpZ4o+S80Ge5N+L3L0=;
	b=0aO85AW196OSFGr9EDNsUghXBxt8ErV0JSMQu4sfekzhJ6Fcl5QWY+0lLJpNguCp0Cct
	 tIZq3dU3VjBrEmFatjOn8GkSi7t5KQK8muTQk2JY88e/oKbk2hfRxbFWONIUnZZY7+sR2
	 gkUaqQMouWugEhgEaNfPKhXo5OGQHOeJcdxcJdoObMQx1p1yPzRxKXt/0E0CvZNkrokIE
	 DUflHey57BwpL758TcFj8yyRnCiBcKSa+OVTZT8tOqq50fuvwP8WxvYNrUuI/edjtX1UJ
	 a60/ArTpZ+zgz/6r2pxPvW/zvQXQJ6VOOR7BBkRoRON/LiPgWkdeSv1RSHFcNMm5ukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Crilh1C9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6356E606A31A;
	Fri, 11 Dec 2026 22:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Crilh1C9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F318F1F01562;
	Fri, 11 Dec 2026 22:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029947;
	bh=5lQw8nCevFszTNrBKmTrLrzu+CpZ4o+S80Ge5N+L3L0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Crilh1C9PtvFpxY0eiCixLHNX3aYb5z9+X3TWyvQ/9J8gPqNTFgVt0GbnXPGQeyEB
	 XihPGT3ZVJNiVFCXLc1aWFYKw94wyL32hs96iTyYMrnujNT9JyjcAIN2w7ziXVh+t7
	 gJ0k3aLx7vxLBQRkFKFSlktitUJNu6ceFex6OrYe9MwzRm9i8xKlkAXQxsyQAUcKLX
	 qIvpVH0BKIzx+B/ENPDgWzreolHDHLKRVaNqmX049W8kjoNS9ovhRf9BBeC5YOKYvp
	 my+80bebu8FzeW38NytVs8c2lu+yKCseooxDsnYApXo+/8dw1lbdV9SfNvQKN/XHWB
	 7SfncSpAVmCHA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id D851736B93AC; Fri, 11 Dec 2026 22:59:01 +0000 (GMT)
Date: Fri, 11 Dec 2026 22:59:01 +0000
From: Mark Brown <broonie@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>, linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
Message-ID: <650adb16-4fb7-45aa-bb10-025333d2a0ea@sirena.org.uk>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
 <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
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
	protocol="application/pgp-signature"; boundary="PZUm8b91y5rAs5u4"
Content-Disposition: inline
In-Reply-To: <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
X-Cookie: A watched clock never boils.


--PZUm8b91y5rAs5u4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 09:49:01PM +0100, Angelo Compagnucci wrote:
> Add the binding of the controller of the boot SPI flash of the
> SigmaStar SSD201 and SSD202D.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--PZUm8b91y5rAs5u4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxyANQAKCRAv73Ows9A4
iU9fAP447XdCbynwEPaqJC1YcaXjqlLqgwRwSg7Yq6aYxgBDWgEAtaEc7ZJfjg2o
6SHe/GCxgtY6NHcEgCnqRu0Sf0IlBQ8=
=2N87
-----END PGP SIGNATURE-----

--PZUm8b91y5rAs5u4--
