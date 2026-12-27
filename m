Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478316;
	b=qZEO7lroOybGQq9JWLKr+NJRnNLQR1RUICjt21MDOcMQe93PersI/nFsneo3juYWInAS
	 jOWa4MFUPbbz9WCCB53EVRugm/02BlxmkcHzVri9Zfiu3DR9vwuo/+bocT5TZLzL3sY2g
	 FiCpsYTvd+FVT6WzyQ1mHEvWaTdnN7btyQAfC78IfTOB165RTJTPeFnxFgefBzgwzlGuq
	 wQLWol/QVrPaCoGyRw2jNbQPGR4FZh0IUsSyFq8c5ZG1CRxiyuD2yNXjQVj+uzMI5H78i
	 pJrc+SghkIYRY900yvunbZ4CMf16YoVkCpWeUtPlzm5yOii8KZIDTqtsu+nLQfoTuOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478316;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=oxv+nd9dPTPWKBiOyrYCsjrem5TSY03VcJu4zpJFQZ8=;
	b=yy4USIp5c9qAFb/tn+tvk2cfC+HBHzp1SbrZY+lyVE9COEGvDrzDtNwLMQgmNrz0Kula
	 AeavV5w8xRBQqNcFaWmsvyyJXDzW8TabPcXhxpr8rFU2AKq0LSYCTerc6wZGEJ5n5EXQe
	 b8gxIBkKSsOIy93XMQU1SiG5GkSx9q9GSLaSJhm29CTvlQMI8tQLRsGCs1+jWDzGYa1Js
	 VBNCXtDWVzFcz4LcLeIQV0cs8wmnOLaH1kCOHFuFKhWjGYq2481QGxYa3WGcNBi2rxe/n
	 L2zoxwNVvnQLANRerGxMGbgAkGeC0J2b6HhhFuA/QJpjRy1YdaJSWYqrm9VLCH/+QXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQPbvwom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA0C606A684
	for <linux-spi@vger.kernel.org>; Mon, 28 Dec 2026 17:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQPbvwom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E421F000D9;
	Mon, 28 Dec 2026 17:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478316;
	bh=oxv+nd9dPTPWKBiOyrYCsjrem5TSY03VcJu4zpJFQZ8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OQPbvwomf85vxzWKins5nlAPTk2ofZ7/bnXcHv1RiH78kSynqntYVFlP2cbCHqChQ
	 hVKQRV/ZzxaYtY7aVQAIjzhF5uxiqpPZzp8VHRwjRiUOYLmelRn0LNfPqSUKHpfqA1
	 2huxLMVSDYLcs30DE8uJwFHi+UbxYPG9hK/aPRjFP6eRmbLEjuhVJIfZN5CGfaXJ2W
	 mvfgb5UOgAHLHoSPfsKD0OQrtJKX7aHl71djdcQ8J+v+GDgIIN7avQNcVjTJsZVpPO
	 ZMS6QVPSI/uZssLalkVYFDQAOKytClOu4uZ4Dt+4MVSam4H/Ipj5cfOulu9q5phPxw
	 gjzLAilugtlLQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id BE4BF432F188;
	Mon, 28 Dec 2026 17:18:33 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: linux-spi@vger.kernel.org
In-Reply-To: <20261227004954.3107355-1-sashal@kernel.org>
References: <20261227004954.3107355-1-sashal@kernel.org>
Subject: Re: [PATCH v2 0/7] spi: topcliff-pch: fix the message queue and
 error handling
Message-Id: <179840018997.962067.3568708491695933051.b4-ty@b4>
Date: Sun, 27 Dec 2026 19:36:29 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2340; i=broonie@kernel.org;
 h=from:subject:message-id; bh=dsTzK/hirxJNlTWJA1tCP/f+PM2jMAuC7sK3z5EKBqE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNZj5dJhC/fFr73Aq7rddc/6yY3zyXNbh+pX/SshvF6
 rKHfh307ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEvv1l+KdwU3ZSx9LlTP2b
 a+cqCbElGZjafog8tSPsyLFMF5n3+wsYGV6Fm/f9kVjeXC622Xbi+l3tE/a7c09sO2ycrPTudFx
 nLxcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 26 Dec 2026 19:49:46 -0500, Sasha Levin wrote:
> spi: topcliff-pch: fix the message queue and error handling
> 
> The driver mishandles its message queue and several of its errors. The
> worker can run with an empty queue and take the list head for a message,
> the flush on removal walks the queue wrongly, data->lock is held around
> completions and with interrupts enabled, and a message whose buffers or
> DMA setup fail, or that has a zero length transfer, is reported as sent,
> is never completed, or crashes the worker.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/7] spi: topcliff-pch: return from the worker when the queue is empty
      https://git.kernel.org/broonie/spi/c/598a724218ad
[2/7] spi: topcliff-pch: fix the message queue flush
      https://git.kernel.org/broonie/spi/c/9d439b0fb80d
[3/7] spi: topcliff-pch: drop data->lock around the message completion
      https://git.kernel.org/broonie/spi/c/754e1d12db60
[4/7] spi: topcliff-pch: disable interrupts while the worker holds data->lock
      https://git.kernel.org/broonie/spi/c/e7bc52e8c72d
[5/7] spi: topcliff-pch: fail the message whose buffers cannot be allocated
      https://git.kernel.org/broonie/spi/c/efa06827c093
[6/7] spi: topcliff-pch: fail the message when its DMA setup fails
      https://git.kernel.org/broonie/spi/c/5b3af087a11a
[7/7] spi: topcliff-pch: complete messages with a zero length transfer
      https://git.kernel.org/broonie/spi/c/303858e4ca31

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

