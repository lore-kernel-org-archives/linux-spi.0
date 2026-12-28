Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485299;
	b=rj4w3BbFOy+/ucucxQDc1jvfE9/tLi8BvqyrN9dLCuU+JWKuwx2SgArJnlrmtfShFAGz
	 UAuKelctUserQwCq/tVfg1V1RegVEEgXlCYpvKphKrzr85xHxJuB/dOMG1T3LYQz9futU
	 i6j4wNkB+c7owASaHxuSgKi0cVMThqMSEhi5w+diJ9fBQFbCiKpHJDXz3au9U2bsAHudt
	 NSdY/NBzGpCuqNzF0W757hNNtJDKlDv2W9wU6NkczSkHzxngTdYlI2toyjdfCSuYwP/tr
	 QsLn6EpvniD+ZC3hUKCrs8pPMPrR5YiPTwgdRkN1CL8GZGOr96WAkanBu3fFbDVS8pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485299;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=6Y6LLiwwWbnY3UMDmBcyrgXCg2sz1UKjW4bVUJZgoU4=;
	b=Lh6dNaZn0i09r+dwZM3kyDDlvo2oyr05CRj4p4G62lk4WYQF2N6mJWc+I1TtEK7e1Krg
	 +7nvmktfux7ZCMSrwu9njY6F1FwAlYJnBCggQqI+1wr9Ol85YY4Ad15F4y1/rm8FOX0Zy
	 pzhkdrXjNXyFSbupqeqgCInX8X8AXsmVjSRONpI5f3Zsp2iy3Gjl5fWeHqFzUpk32gP2y
	 CSIq7DUDekI7DXVJ5nguK+ZRJ92N4duXjps+2oIwjQU4cjJZ9G5suqrJdbNpJKUcVTRYo
	 0+kSLMNm+7DJcwuZhjUHVAQyfC5UX+6bM3yKBLsTxcHMNrfeves2eHygsw+eIInynYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH+BZt8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8726606A31F
	for <linux-spi@vger.kernel.org>; Mon, 28 Dec 2026 19:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH+BZt8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55DCD1F000D9;
	Mon, 28 Dec 2026 19:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485298;
	bh=6Y6LLiwwWbnY3UMDmBcyrgXCg2sz1UKjW4bVUJZgoU4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oH+BZt8OI3IkY0aYyLB7IrRqtPzVaLWHOTjRbTNm70b9BM4vNNralx/UguSUZRSe/
	 tnk6TdlLYkWNRbZLbpR9FdQL8ynG86oqzOOmOOAx/mIkV/XZA1fq+93rZqqPbwGq2I
	 R7BPOll4XlYjqzGVnXllETJdN8AuwZt9p4N+HwcHqjVo2gttgbHCP3Hr57PBYixxq4
	 WBPTgGYfdMRwMNf+3zGHL+DI2V3ngPgM++80Pj1Nj6TZT5M4ZKiJVu8JInooBePcCC
	 zvviPwAZleQQEF2aX4pyGU3Hx8jYLRR/NbUsSeU74sZJOEsReUbPl7IlLopdB+/zQb
	 KcCGKtvBXMcAw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 23D7B43489A1;
	Mon, 28 Dec 2026 19:14:56 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: lorenzo@kernel.org, ray.liu@airoha.com, 
 Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: mikhail.kshevet@gmail.com, linux-arm-kernel@lists.infradead.org, 
 linux-spi@vger.kernel.org
In-Reply-To: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
References: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
Subject: Re: [PATCH] spi: airoha-snfi: strip plane select bit from dirmap
 offs
Message-Id: <179846985957.962067.11549321617174779664.b4-ty@b4>
Date: Mon, 28 Dec 2026 14:57:39 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1129; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2AE4CRkhkJ6H6Qi3AelEw8wREu90Egt0PJg5Y97qh84=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGsytTDIAv6o0VZDXfzyBdGMHUk2rm6wu56Lb1BzaGpOROm1/
 oh1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmsytTAACgkQL+9zsLPQOIlR3AEApu81
 JLNjkYMMvs0UyFIG1LCFrJvpwq8lHBC9oG3onXcA/1IWBLjNgxtWjgmF1DYYcOnrfty4VHgKk4O
 mq1CJx3wI
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:57:43 +0530, Vikrant Yadav wrote:
> spi: airoha-snfi: strip plane select bit from dirmap offs

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: airoha-snfi: strip plane select bit from dirmap offs
      https://git.kernel.org/broonie/spi/c/c4eb0da931ce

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

