Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270251;
	b=pq0ccFGFQxMiy7/MwpAXjTq5kEOl+lqw8pTLj2HqY/Pl+xQ0WZIiA5sxmbh6IN82hfVS
	 VNfAUlJauzvNK921lJi9uUfe1mrWKYJegDaL9DHvd4HhAEERk6Xe3DLrZ0v7hJDjHrElo
	 25Rqb0e98LZsZpxQuWR3/IZs8OmJVNkODkeTwuQWNZ+GHjn09ayBq0gZhF9D4zpofAx/m
	 0/AuQw/VrbOEo5OOoBGva0SbNK3Zg8jewrO8eKJbP+Bv4lUhZvCTEwjnNJmc8sNBG7xxs
	 Gnm9h7rd4czG3BcVQyiFFne2Qbk1oHY8cHEGgJ0yulIUer8TUotTsur2cyAoN9NpOUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270251;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3xNn5EOJTcpYgE32D5LarPcm9RSOydJa5eU2HpSemHM=;
	b=IC5J/SG6UdA7k9PymkXuw5YkgshSvth+ioEFECfP63YUptFEjvYgaWuTPbqkXmzP0jtZ
	 ypwZEo8WldQtLUqta2B6g1YZ3/ZvyxE+1GEIe8cbgtqPAZzsPT/RhK95XdWrP1l0aIBPe
	 1fNm8Fxy6adfKjvOwPBG5sxpdqvgaMDsjFIo7XiX9k84dIIW194INXFUTxt2pCcJkpbvx
	 Kb1o8NPb9wH4ZTJ5yxOQtcwfb8J/QMY8h41pC6r4rqztdehBfvF422PRgWjmDk/tcjeZl
	 tkqfiZjWuxZ1S+kWqG7AvXsXWtekBypoX6yDpeUy+3rIWGIr/FSplaO/Cl/CAa0esaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=burc3K9w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2588B606A31D;
	Mon, 14 Dec 2026 17:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=burc3K9w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E9E1F00936;
	Mon, 14 Dec 2026 17:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270250;
	bh=3xNn5EOJTcpYgE32D5LarPcm9RSOydJa5eU2HpSemHM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=burc3K9waBDd4lAUasJde+JO4Xf2a1t1365YHeTUTJvpRbhUM4pcgFSjO/JGVl+bY
	 NDRVqYtH2HDJsuh1OKqLCvzZuZCfmr3jzABLXnGf8BHA5D5AylPd+8iNe26bee4BeP
	 nGc0WhkkNsIXPwLWlezTb3qu97DgCLTt6SkwRZQmwut+JpT46+D4A3Hn6ikOt7zsWC
	 MZp+kg7L0ZbfdsvDS8AFuIntahDFsYnusXXCcVgYszpaUhRTDv1N/RCNF3giPxXbOR
	 1ZV8LDK+pGQRrj5c4h47DIaw1K4hS3ugdpml034mrNwQlivioyi1OTIzZoZBxRVAZK
	 UodQB5lO38UkQ==
From: Mark Brown <broonie@kernel.org>
To: linux-spi@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261214082853.2496843-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082853.2496843-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] spi: mpc52xx-psc: configure PSC before requesting the
 IRQ
Message-Id: <179726526041.34690.10147070517602062900.b4-ty@b4>
Date: Mon, 14 Dec 2026 16:21:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1126; i=broonie@kernel.org;
 h=from:subject:message-id; bh=z0LS6I6k3jndUOoJCnWNvgtr7mtzEnK6ayPW1jlZ/T8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVtF7M0mUSYNY99lQyt+qA14pmjZAv+y3OidX62ArFJ
 Gp91djSUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIksOcDIsLxO87izzDvRyYkh
 vuwncjeIPuSZcceouvv1ldSP0vIicxgZbl+c7G1puuVAyKuZuxqYk4+ov/ypeGSHZlrIjLu/5lr
 O4QIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 16:28:53 +0800, Yuanfu Xie wrote:
> spi: mpc52xx-psc: configure PSC before requesting the IRQ

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: mpc52xx-psc: configure PSC before requesting the IRQ
      https://git.kernel.org/broonie/spi/c/963e3eb6b78a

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

