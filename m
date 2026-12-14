Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258531;
	b=07KoxruQljnUr+FcGJUf/JNg3o27ci1KxA1QTZVQdxh9knxunH93dKdpr57IrMxifgi/
	 H04tPC0RUjvgo4L0QEILoDUZ/ZcqcCwM34qBOR6yp/tEyvPzuxEVykenRUWymFt+uzjhV
	 EzM98INxblZ0Z+2aX10UYHiCotl1a6fEVwS6vhmlR79i7GriM0FgxppZjBkaTnnPPG9Dj
	 Yev0hJfCB3FFoh0/WECLocUTN811+/q1y7rIZurmnwVSU929chJPx3zQ8weRzXXO2XbU7
	 8tlPrUX1zMXTR5sqWXK/jqi95gCGxnLSD7vapZcpMKUbFkQc5y8xhjZl0LGOhJkfN4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258531;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=bQ4uy65JQ+t2cZ18rlRVibMYKH8TMJq9f9pXZKOLjV0=;
	b=pEXhKQjWzLcH7bo9NEjDrpZQsuTDuBupm8dtZsyfVsR25ukdAnt/G7AmNUlMXacyrS9P
	 FqZ3/FN3WdS/M4GQ+a0yTZeAB7L6ChD0IrmmnDyAK+7X2JweqCopkfX4uwzHtD+YpdQN2
	 Y3166MC/bTXaG0ooWbZwteCDSaOWhinPANW1X8mfdwD14C6SYjr8XKGS07FOcTT75oGDy
	 jjNXer8yfqm7lV0vZSoHlcyUbPE+E51YpqnXR1/ueyDVNp9R0KOMXNvRteylGU3Qh+eSN
	 pPmSuOvy8PPYH1VwcUyzoo/QbfXiIYmihs93GXsy+jYSG+GdE3jst+tNThCa6AjPnFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcPxz2UQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7EE606A31D;
	Mon, 14 Dec 2026 14:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcPxz2UQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A3011F00936;
	Mon, 14 Dec 2026 14:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258531;
	bh=bQ4uy65JQ+t2cZ18rlRVibMYKH8TMJq9f9pXZKOLjV0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UcPxz2UQOamDffwV149gAH1mDUJUPbtFkwbsMmMgM3aqs6j26tnpfEi8jaXkOqay8
	 ptKBXkyqpCxi2tdmX94NXR+SojwH8Kuf3vnGTf6PF3Vg6yEb8zV1dF3wka00BQRSj0
	 SPTFCU3d7DV0JBHeftCI/wjScebMwIPobqifmmcovrV6nxqav45BRaMrOTH/Cpd3mm
	 +ifuLchLSK8XIDnu2w1sMHRD+lHEvlPX8NRnuy5pZcsQP5IOXWVYqS3lMMTXfEkSWr
	 cyrMZGDtLdRue/HJZQ4D487Vl9h/ILOKVjltJf6Ovi6aowsW5euGt95SGtiki0W07J
	 dZy2oJu+0XXIQ==
Date: Mon, 14 Dec 2026 14:28:46 +0000
From: Mark Brown <broonie@kernel.org>
To: Amelie Delaunay <amelie.delaunay@foss.st.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-spi@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [Linux-stm32] [PATCH] spi: stm32: disable the IRQ before
 releasing the DMA channels
Message-ID: <9edf4750-9178-4e66-9e7f-1b0c8f5197c8@sirena.org.uk>
References: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
 <d86fd61d-a4d3-45a9-8253-0cf7cf7991fa@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="7AMEWppPWSXIknf9"
Content-Disposition: inline
In-Reply-To: <d86fd61d-a4d3-45a9-8253-0cf7cf7991fa@foss.st.com>
X-Cookie: You buttered your bread, now lie in it.


--7AMEWppPWSXIknf9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 10:16:17AM +0100, Amelie Delaunay wrote:
> On 12/12/26 10:28, Hao Jiang wrote:
> > stm32_spi_remove() releases the DMA channels while the threaded interrupt
> > handler registered by probe is still active: devm_request_threaded_irq() is
> > only unwound by the devres release that runs after ->remove() returns. An

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--7AMEWppPWSXIknf9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf/R4ACgkQJNaLcl1U
h9C0Twf/fEEacI1fJQ1cqfY4AdNZinG1IOHqrQrGEB/+hS1lKYULBA0/S6VHVO3W
ooHZS7kBV6xYwRTeTkLs6Rj8FNX5CrVXphAff9zwN8t+TxkhcsTwErDVpoEjmsWA
0iJGYilQZdKGfP72zg2KhcoFmHnSlq3mKIZroHFbyGVDu8+h2D7S5FviA9wFZ/i9
Pjq77OrgnzE7IkgFldJqYbyTYzvKAGZ1cH8WWkA4vQSWEOM02Bs37Wh5Derk5tDf
MYMswrFNWePxpO9POXy8ciroswfC9C7fU/VhUJdfraR1ppEvGMDZONnuv/Dl1LKL
YgBsPp38EaeYRe8WBK+A8AfVWdOsWw==
=6wsI
-----END PGP SIGNATURE-----

--7AMEWppPWSXIknf9--
