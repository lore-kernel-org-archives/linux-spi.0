Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124216;
	b=wHOPoL5mw5ADhSDuyhF2b+pDQT9HGhX1Z7cZqJ5j89Bzat0zVZxtB8i65q7LhxmSP3XS
	 OtoygkBC/RyS+rzpsXME6pispK1Hjhj91+yUDdgOHsS4RQ4DdqnxDaPKXWcXOWfCVnClN
	 jPHdyktNG+ABYpx8wuYLdF4xczNHk326tzZ12A+RNcucldR5ZK3U8I8oP6SfX4TTikx25
	 OBoreVH1ewN8xpqf2hLQcFsFIBCn3GdoUAz+kteXUuNg8xE8+PVtakkBSnaubcxAFouKL
	 1ezCqmffYb7v790I6Dx3c69q+/M3wXn+b22NuEWXIwEQyHBaonx0LI493bcUL0BLDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124216;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mKUuQJhkT+oq2z7rDevgyefeCnwapy7POqHBQTjzsIQ=;
	b=ebLw/gtIevUrD+jRs59bA85xeHTLW7KBXrfhGYT+7eb8as8Yop+19Lv5z97nJNS67b1F
	 lxpoxingfygCxAAALcvNnGxDUEjF/z7cdq1A5VaXEdqj5ohqSeFoON+8aNjFoiMsshDKO
	 n1Clg5F2oDa63gkVPZDFSqipdx8IuXLzSmCfNi2Bco5RbOE3L7xGuePMrMy+2FCJMqlQq
	 x3gCLrDEHavPTNwriMp//JCXirT2RSmft2mrrliJphoKEWA4GtKyzo9mvNOqzG2Hhebxq
	 zTn9LYv/hjsZZW/MxiI/DMo3Ha1f7Vibqu9WrjbJJcymoQcuVBUrHqFYNg7C3cR9MYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYCTs0bj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD75606A31A;
	Tue,  1 Dec 2026 11:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYCTs0bj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95301F000C1;
	Tue,  1 Dec 2026 11:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124215;
	bh=mKUuQJhkT+oq2z7rDevgyefeCnwapy7POqHBQTjzsIQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oYCTs0bjksYqP7WgHoq3Z3SMc5BahJNbKZDDFpnl9fX0HAQu6/McZhxsP2yJzgrF6
	 D0Ouo/FKgxCifUN03Lj0apfQaOjsbAcB262dnSsyHQaKyPug3EnS4wgez7ygkz/Fe9
	 WL4H5mrgyGiYlhJVOTqfDYHXmY9yVdLu4xQczOVwfrWsMk3FEEZeMW48xxHeJ0Grqp
	 whpqtX3IfwM29UwLvufJRg/tEPhQ02O33lXFGVAyz06fTOx1Icjr/URkj35g8azjYy
	 bRmQ0DNm8zx1WbMz/krZJYc/cJ9eh3Zo04rbdGvtt51G+rYo3CG8Pmw5C5TM4b6uGN
	 SI1iQ9GbJnV9A==
From: Mark Brown <broonie@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Bharat Bhushan <bbhushan2@marvell.com>, 
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
 Tanmay Jagdale <tanmay@marvell.com>, Jisheng Zhang <jszhang@kernel.org>, 
 George Cherian <gcherian@marvell.com>, 
 Witold Sadowski <wsadowski@marvell.com>
In-Reply-To: <20261127160759.249979-1-paul.cercueil@bootlin.com>
References: <20261127160759.249979-1-paul.cercueil@bootlin.com>
Subject: Re: [PATCH v6 0/1] spi: cadence-xspi: Fixes and ACPI changes
Message-Id: <179606196563.253439.10941266412300193592.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:06:05 +0000
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1218; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7nRo0/lrLiGnVq/Jsgdvg+Rx36DvU4T4uZeM+GULjJA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51pkc5lrxp/O8n+nfxgmTmnrL3Qzi7n76Ol36Vu2EO
 1Z7pD6md5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAi+1gZGab+duSZf3r3MhGd
 oxwKwS39GvrL/VeE7XHb0r/ozoqFsyYx/E8rMlHavOG86fvZpsqbtmR+TnaXCNd3+deSoMzguJt
 LiQ8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 17:07:58 +0100, Paul Cercueil wrote:
> spi: cadence-xspi: Fixes and ACPI changes
> 
> Hi Mark,
> 
> This v6 fixes the remaining patch of my "Fixes and ACPI changes"
> patchset [1].
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: cadence-xspi: Rework resource discovery
      https://git.kernel.org/broonie/spi/c/d8b28518ad28

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

