Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795902358;
	b=Fh+ygTf5pUWdEXQrRECgVEbIlGdco62EXzCSlZnuQKahrUOJ2C6L126Cw1BwOiXc2fjL
	 E5Xu4uNr9rbUBYrorjbmqsUWw3j4+r2B//BCtQ2vamQJHTbJ2ZsmU2oAcNLm8wSREg/om
	 632OI0g8hkOXuvlXKDtPpzEd/tkdp6m0bA3JvJBOieFC08+9RS3k/xUFc4R7q3Q041s3y
	 gtELPAdqZeAaS6v1eQSNH3WviemwSU21J8CjeEo98IftQjqItkroDYMtHXmNw7UUm9t3u
	 PY19jX6Anqgr4A4FfAWW7XHQi73DKxaMd+mfwHLkWTFHaWKMhr4+bq2aT/S1Vrw9Oww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795902358;
	h=Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:Date;
	bh=s1E/tZ9m8XsggnMpAXQVDqnWVT8CrNTx/3k12XsuYJM=;
	b=fH7dulYVv9sts5kUYRQSZyv5CbmaNQOp6fbG7aNqS5zmCFbMMs1QENNlNIUSN6nSm8ln
	 ASsBDfOpDbTwf8wS7ZC0kWUUh1fkYV5Yn6T9EVBvWpqOGW7AXQuOdThHPK2anPQVDat3P
	 oV1oV3/u61RINw1zHBU24SUHzACTeHqKy/Xq6ltLfohDXdmdA5HprVFRiLhzfq7YwoId5
	 pto2XChZw+nYHMJbyqahn+9f9q8jCn+0Y9vq7L5/wQcjD0faGJ9Jdi51LaIC61PMLoBx3
	 +GaupON5SIEJajvNTWS+hv2RRxAYR7N+7ociXGEn5A0OuAbb+4npcQGge9Xx2+x2x5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gVhL3/0q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E97A6606A31C;
	Sat, 28 Nov 2026 21:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVhL3/0q
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 44A391F000C1;
	Sat, 28 Nov 2026 21:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795902357;
	bh=s1E/tZ9m8XsggnMpAXQVDqnWVT8CrNTx/3k12XsuYJM=;
	h=From:To:Cc:Subject:Date;
	b=gVhL3/0qdRf6FyZRq9sRoRM61LARVwGWS3D5L0FsAM5KV2o9J8m0Zf9XIwHK1OrAe
	 cX5g1wrcW7gC6eJIvuYJblexa//wdA3+Zs3BVebuLg+3RUET9aZ3xxxzdSf/ltLGhR
	 Uaqi+PMBM0FxcjU5Urb4CkKp34wef0Cyw+GKzpbXa46KHAT2j/Q69V6+u/HJQdyAvZ
	 6QXlMbWIZDgF79kmDIEy309s6fW9NlsTU67mgO34zBU4QMbCsrXMda2C/2DyQKILAr
	 j4zR51lW2wyvhB2qLgLt93z3zgtIf8QzU0Kc/VaQTFMPqQtF++Z2P2K5sfvk5yLcPW
	 OhqQ7I1r5T36A==
Message-ID: <5fcbb185663a76e9668598adc3d5d6e7@kernel.org>
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>
Subject: [GIT PULL] SPI fixes for v7.4-rc4
Date: Sat, 28 Nov 2026 21:45:04 +0000
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-fix-v7.4-rc4

for you to fetch changes up to 5bb070e3f968b58901b5899b6a8970042ecf2882:

  spi: geni-qcom: Fix sub-byte transfer packing and length calculation (2026-11-23 19:21:12 +0000)

----------------------------------------------------------------
spi: Fix for v7.4

One Qualcomm specific driver fix that fixes issues reproduced on actual
hardware that could cause data corruption with some client drivers that
use an unusual bits per word configuration.

----------------------------------------------------------------
Somesh Dey (1):
      spi: geni-qcom: Fix sub-byte transfer packing and length calculation

 drivers/spi/spi-geni-qcom.c | 81 +++++++++++++++++++--------------------------
 1 file changed, 34 insertions(+), 47 deletions(-)
