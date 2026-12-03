Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325843;
	b=raAB7YKt5yZjLBby34VfqOCEeaG7jPvT/9avXDGymomBRmzej0vmAy6jihkWgXcylLBo
	 tiH8I0rnzh3QhRy+aNuyEs4ydKfMXLuObmGVjyd9I6/364sMJnHgfuGDs/ILLrL5PQ3GJ
	 D6XCAQTUH6Qguj24nbpZ2oWXS+F3wQD+nZ4zemtnJAt6Yg+9IhYU0U1GCxY+RVtMtrPZk
	 XYuAT4olBED7TfPCoZEsQUqk6JNmEAv79d3pZxHLvJjr9f8YUfJnf0nASDkfmIFwLHhdx
	 TphtT58eG6VCYbkm/4oBpGhW77bSzQgq932ALPB26CAHP1BhKFDRblNRw27bzXAfAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325843;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vQ7WX+guH03QCbrWAlUItTktwpAiMIV8hyHhA10ucb8=;
	b=iQQ6vPIh5MrB2r6DkKZkSaQA76i1hUxnSp71YWQ92/kzGAGwqQMIQIl/ARKWZincmdad
	 ZoQXKihSVtUYK6EAP793Ap7Op6dZ4bFLsJRUuh8b/48H43QZzWbiXpmXyGh9Nh3pOaoEC
	 CdEWNG1TazQhNUGmnb6PZ/KMdH+KTk4Dxzk8WAek/FoxT00npsaN+knBaaybV7OpVe+AE
	 DhLJ9o3zW+Ol1bd2wpbyBIQGuh57WC0X4hh8pU2LDgDpRr8DoB6LFLsPXPyWP2ixzF4ls
	 PzNJdIz8EGmtPQxx52RivzZS/pDUd7ddG7n794KBUaFGJx4DOSEm9WakJFnFv5SFI5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTwGhvos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7C7606A686;
	Thu,  3 Dec 2026 19:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTwGhvos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBBD1F000CE;
	Thu,  3 Dec 2026 19:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325843;
	bh=vQ7WX+guH03QCbrWAlUItTktwpAiMIV8hyHhA10ucb8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JTwGhvosmGwC0UpbvArFL7ZVyxpBK3AW78UZuEEYmxy0Bgkf4/EDcocbAu9cqeyTn
	 5RzQwn4C1Is+r9bEQOjocjJMyzMSn0G81D/he0Xg9UjCD/UNY4DI+FBhE+9FC6V+Sd
	 20DWVU8yrByrJwHHoTVCfJGgPpj/UL5CqwQWPQdyF23eLfIHj0mnzGUSVUXyOWrgSW
	 BXGuXfodChYpw5b42XBcb7LRqFgcOm9nmzDCTTqQPQ1IR2T4I+ZPFh2PjW8GbuEeik
	 fmYkXZPYF4lTPjZNoI7SILFVVDO0mRnx1iowVnC3I6HqrBlE9z+FLsj5KJGcTR/p8d
	 TZklH4IzSV/5Q==
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Praveen Talari <praveen.talari@oss.qualcomm.com>, 
 Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <358f1284a656582ef0ea0e2b7bc07224372f9fdf.1795517702.git.yadu.mg@oss.qualcomm.com>
References: <358f1284a656582ef0ea0e2b7bc07224372f9fdf.1795517702.git.yadu.mg@oss.qualcomm.com>
Subject: Re: [PATCH] dt-bindings: spi: Add compatible for Qualcomm Seca SoC
Message-Id: <179631744953.72655.17017551916965567923.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:04:09 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ZTi98jJrfRHCtR5NrGXKcn5801bPjQJJxTQouh6mPNw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFD54vvRWaInI76N32sq2ffy514zv8wfDDlDgHvgf1V
 65NyDn6pKOUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQATyeBm+B/82XfdAR+NTkmt
 xQ1n637Xe4jssrpvt+4A47FNDw9PrvrK8Fe8dYFgbXOm3TP1i4IOIkeOCvqLiipmCXMnp2lYFxS
 t5AIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 24 Nov 2026 16:25:03 +0530, Yadu M G wrote:
> dt-bindings: spi: Add compatible for Qualcomm Seca SoC

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] dt-bindings: spi: Add compatible for Qualcomm Seca SoC
      https://git.kernel.org/broonie/spi/c/bd27156d0b85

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

