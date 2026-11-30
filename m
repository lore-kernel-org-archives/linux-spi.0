Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128035;
	b=V9v5MiHnjCxieXULqjSjnhSegP0IKzpOFPZjwRIcvqQoxuWAh+U7mQZMrrSsYzQbBOq1
	 uzCA0Y86kR3MXwu4Hp9ARaTS4xm2ymFjYi8gB6BJSHTeNtTRYcfc4FRd1fOrCzCGeFt7X
	 Xq5Azdpec8O8bOaoIinqEKTfg4ic9uiXnmj8LJ82Hdh3uJ4V0VcMpZoxF1MfjMTcQG7dL
	 X1KyARyvdWv59shmx9v9gxXsXh47c7xddDDrvU8XOVRPYP0QFxOXV/rR1jpVxrj06b+om
	 3myvaKmn6bAImxSDJ4m7qgk3WpsnGGIW2VI/AVhdt24jFqtmdN7YP54n1CNszzongsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128035;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XvefY8oEuug6iVpxy1zRQJA+yJvotyLpsmcattKCpKo=;
	b=TRFC5qJNmiTDyd6ghhEd/PWcPxmZ5kCHeRipoRtX8mbxTWfgjFuuC96OdZLqzbKe/zMV
	 0wS5+tYp5OfIGQWuhsISh5l7mjkvwettDpQyyN4Gkef4u7ahJe9pXDFE/dqgtdieDJReV
	 h/N1vP3zE2gxpCBepdNbtp1s4VjmkRAi/hfy35RasPp6Hi9/BKOPOWwpKspe8XkUXWdKq
	 eXFM9v19K+FgUHee/rlp+81TscDGEDj9CXsAcrFba0dxsV4v8c7u8l1HZkY2jJgthanby
	 CeGq6PQQpXkqoGMBXysDlg+jwK76hLLHZP59H/+2houEnDiJETtehS1EZd2vqrWY/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7Ph0dEP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA26606A32E;
	Tue,  1 Dec 2026 12:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7Ph0dEP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196AB1F00897;
	Tue,  1 Dec 2026 12:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128034;
	bh=XvefY8oEuug6iVpxy1zRQJA+yJvotyLpsmcattKCpKo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=i7Ph0dEP/AvDZL6NykcdFAp9plxV5V7iOsFEWig59/uemGGMGmtenK7CQhC9JMnMF
	 rWJDKr5Z+WS9rYiBUnh8iZ20k5UZiXClrfUUD6JNR7S+txj0+NUguC6U7YLBvz2g9V
	 v7nN79ZJfJ2OC0PJOpCZN+nU9VRCX0ACQM9V+9mkgvPHmCjN0JYA9jXrIEXj69jFdA
	 6pKoCP0/V8kSIlPThnD+Uqej7iZBWx8JYCb9U3soJg1AMRuHp0dagAqVoydUaixm4h
	 d3EFDbGkOzCMBFZqZoLEgGLbj22uSXKeSeGFZklR8bgg1q2VG/NRZIynSy4AbrIKwG
	 SA1ae4OCLew4w==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: chris.packham@alliedtelesis.co.nz, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130132531.83759-1-hppiscas@163.com>
References: <20261130132531.83759-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: realtek-snand: select the MMIO regmap backend
Message-Id: <179606409214.253439.6469066162028973998.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:41:32 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114; i=broonie@kernel.org;
 h=from:subject:message-id; bh=OFaB+ghIu8iELmGWiDxHXAy6hhgMPCZM+WedUQTp4uw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59irM3u24cDKHxebqfyV8AcveOydNK0ysqXBVF/usK
 K1x6LFiRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbyZxPD/3jJbfslflm8CTFf
 LfHv9/ZN9l+72LrvLvDPZBf8rsk29Rojw+FVIqmsF6+08LT+3rZoNZeq7MRfXx74fXULcfGa02z
 MxgcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:25:31 +0800, Pengpeng Hou wrote:
> spi: realtek-snand: select the MMIO regmap backend

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: realtek-snand: select the MMIO regmap backend
      https://git.kernel.org/broonie/spi/c/7421e67a5c66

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

