Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478317;
	b=v+Jy5mtjfvbE1qHMcfJ3PSeRKtojEKuq4Xo+qwuXPR62AKE6Qj7gfblTO6MuyDhzo68P
	 P6v/QtwF7Kr3dFm5IwqXyrGIIxd0XclGPJT0WP4GmNUnjqwkht/94jJKQDvZCBYtgVbAr
	 MSSdKNF5lt3GPapm8S3LekqY65POc7+e3eUr7JqDKcx1iBXKK2Y8BjqEsFtEsRXlnlTm8
	 2oyugy8DKucbHgxBR8JvZYDIK/ImvMTMmyyQEAX/PO+pNDkjiAWhloxOOYBGFvDV+CQW0
	 a0SwWPcNVM8CGePTEfoNfwPeoaJRwdtoRcOedXLIrcH2boujYp4Z9i/XPYnqYMppdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478317;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=8/DcDBFH4pVy2K29dDW3QbGlgxqYtG2hUeMkv3lSUGY=;
	b=nTkxyGBQbeNFJQXypQxZwLxN+DsUFIXGRdLbTBqhz51+YmRSlaWBvlDoDX9Y/ah/6T/S
	 mNvQ3Riu3gu/9FUBhrsGHMvR2rcBViynmQL0kDWt23VAFjcQ3JCZH0xDgPZGB/aG8aNIn
	 GqFy66OZlXGdJOOuimTZxaBhXbV3OXp05NbTYMx+9ZJr0ednfaqVN3wICftn3/GGOSb7R
	 qqiSoU9R5dTLvpmkzcOehFPJO1wlB91jfS2tY+ERrtlAzVNpDWw+NtRVLM2h3S6Cy/Jt4
	 X6zLWApISuJDMAj8ep+SZf+wRIU9hohk99WQI7F+cnKNo+5ffRx7PQiUZwC7/Y5/DYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mm0e9a+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DCC606A31F
	for <linux-spi@vger.kernel.org>; Mon, 28 Dec 2026 17:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mm0e9a+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101711F000D9;
	Mon, 28 Dec 2026 17:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478317;
	bh=8/DcDBFH4pVy2K29dDW3QbGlgxqYtG2hUeMkv3lSUGY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Mm0e9a+mLEcIl3BDu6A5gFi6i4qBe9arVd5vJP44zxQ4YVSZmXsn/VI8rrm5yj+nG
	 3V8Vc6HO1BZcj2XjGSOqC1f5fQdRVCIOfLJkEVb+Eu6pJYFZbWwQezAjNb5vgd/zpK
	 VI2l4WKimVyggoQ+zNAhfmwguWtM65UYuTNl5J/1wZK2Sl9OmLuMsZ4kuCAHiPFjLt
	 KVTH/8aewpnHU6xo5mHg38Y2ofaMOvRo3pHMK8oTjDqK5kcKwyWxhUgt9vorXsHago
	 ADtaC62X5WiV4RJtu2hz9haMs5ydmUbary/GhXAsgFGdlkHtBJflTc5bTA60TOUiX9
	 7zvgLqFMm6Taw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 5C660432F193;
	Mon, 28 Dec 2026 17:18:35 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Liang Yang <liang.yang@amlogic.com>, Feng Chen <feng.chen@amlogic.com>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-spi@vger.kernel.org
In-Reply-To: <20261218125040.102979-1-fourier.thomas@gmail.com>
References: <20261218125040.102979-1-fourier.thomas@gmail.com>
Subject: Re: [PATCH] spi: amlogic: spifc-a4: unmap the data buffer before
 freeing it
Message-Id: <179833402059.962067.11656203383202626547.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:13:40 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1142; i=broonie@kernel.org;
 h=from:subject:message-id; bh=08BzrUw4vtbu9x1doMCRoBhhFuFSMPPnXsXYYqpemWg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNZr5+khTw7HKffuV7SS+TPWtuZP1R/qtauC73hsfrn
 BTe27+8OkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR5nyGv3Jb112rnm17uydi
 TZBF0+E1197snD23x9/6X7IVd2Kexx1Ghklx7oxOiwqmbwu3kBTL0Q+Pqzosrlku1v32Q8a1ySd
 aOQE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 18 Dec 2026 13:50:38 +0100, Thomas Fourier wrote:
> spi: amlogic: spifc-a4: unmap the data buffer before freeing it

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: amlogic: spifc-a4: unmap the data buffer before freeing it
      https://git.kernel.org/broonie/spi/c/e3c0d3dc8b1d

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

