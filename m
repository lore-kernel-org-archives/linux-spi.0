Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516484;
	b=pMsjmCmhCZopm8Ax3qgF4ulb2mwpyblZxA0vS5HDQPmf6EJSLH9MR35TG404ZIHQsmj1
	 x27RwjMwTMEiTN+nKhir9aN3WWyLCPFUIPp+RFG0EyCUrhW+2+VlSvaZcY8v7E1e/y3j/
	 mltzrM6XpNmJWzrIrDyr/5vp3o5VwvdyztpG0ujijO0iX7+zEhILlhPUcsvIup7e1KZVv
	 4io+vZZNytgFBezwuvuRguCOvHyN7XNyedeTyx4N4R3QJITlpcqWG7JQIOwniFoDFzzwe
	 8M5wol00uqC3v9T2XdUxNOjOh3/eU7dX2eSW6oLkVSZXjuOLhCMn1O0UgyqWUWcPDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516484;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nmFoKrC+HjkLqk6R2qM+DRMLY6owsRs105qLxEO7CMU=;
	b=1imddvU4upKHuAHAo9kbMD43AzkVLWn246gqLafkRqMj1H8QhRkC+nPH6C/qIhVO0Pvu
	 YdmH99cHdtekol1T16ke1Lx4Fkj9L1ljPq8x0Q6VL+bEOx4L+ukymTvLl6hAWod1Ex4Nn
	 t/Xo1effnzHJ2DI2rRN/N0mbhsjtTRS1/I1IixGlcr469y32n1AlQYQ3zuZxU8+imJLVJ
	 QQPlv9lcczFYDPbU3YKIdIf7cvq5bDRTxkU7WWncv0rDTJ+l7GlzqxzNtOJJXmDBEOkbi
	 GL0GNd3nhEL6AdB2VFOtDtWAOOC4TCWlvyzJLhxDHONden2nZRbW7kDvC2GmKl0E5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVLsD8AE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF45606A31D
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 14:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVLsD8AE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E76F1F00936;
	Thu, 17 Dec 2026 14:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516483;
	bh=nmFoKrC+HjkLqk6R2qM+DRMLY6owsRs105qLxEO7CMU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CVLsD8AEbFzFogHM6oc8MyYs58RhmIWKCioJBn2lZQawOPTq/bOdW1sGsPPjWTP1A
	 5lesmjmy2bmIuiXulxL+Bf/VZb0AJINPzU0KF+ATsOAxvcY3lkjM+xEngtm0kdr0VE
	 ufxSLMiP4NFFMEdta6q67waKS6TFdGCVr6wpAcLuLSmx9kGKhlUf1g0oBPAuuFoNKX
	 zRIPl56MAZvrAwFY8dA+Ho3FUN3l9GOWIRTOM3Bno3RzbFAi0rNJELWZoWxcu9el/t
	 cjau08lrFjKigsDxMFAiunfVT1N4gUfI3SUrqVOK1gQUSTUoAqK2Y2QwtNFU69Xf3L
	 DiqwJfpU/azVg==
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Lukas Wunner <lukas@wunner.de>, linux-spi@vger.kernel.org
In-Reply-To: <20261216155357.896713-1-sashal@kernel.org>
References: <20261216155357.896713-1-sashal@kernel.org>
Subject: Re: [PATCH] spi: Do not take board_lock under add_lock in
 spi_unregister_controller()
Message-Id: <179751257520.172115.2482714765402814268.b4-ty@b4>
Date: Thu, 17 Dec 2026 13:02:55 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1159; i=broonie@kernel.org;
 h=from:subject:message-id; bh=O2q8n1ENlWyOFFMpVYC5Kx0ORE6HgckuoS/WoFWwB1I=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV3xz8czhexSZUWnKXx5E2lXr+yu/5Rjs13seX/2jNS
 Pou/zuno5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABNp2sXIcN3p6atZkpG8oruP
 1f+4F3Dr6tXXk3orVhget0oVuHPt0BFGhoYWhRVrLzBFn8vxX3OOpbuW21jEpytn0ol6reWq++6
 WcgMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 16 Dec 2026 10:53:57 -0500, Sasha Levin wrote:
> spi: Do not take board_lock under add_lock in spi_unregister_controller()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: Do not take board_lock under add_lock in spi_unregister_controller()
      https://git.kernel.org/broonie/spi/c/42f59c838009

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

