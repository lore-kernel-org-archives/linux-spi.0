Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290982;
	b=oA2A38G/IAbde1nd9aWUXiA9sgn1ZSVbpRkuzqXePjU+GCSCO067KWHBM9N4cBm44Tlh
	 aWNm5HnE0i04aiNbdVM9TCGoH9id5fWW8A9ttS2G2r7lB1wZr3pcpU6+ld+IYEHjJxqGO
	 KmdP2fxosBYefBsdCcSQhHadpgRfE5k1eagouEw8qxw7PwPa3n7nz3zN8ppPcfDvgl4bn
	 YGVchOzWMnV6l3tN6c34KiXn6YDlPU+Z0qy2OcYDGBIzXKpgiXTg06UyMRFj5zFta5r2d
	 MAoek0OB/zXDLO9SzquFb7wCNzyeO0+CaiG6XnHt09ig26OmWn2N7sOx+rWMgduIDKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290982;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=zPf0D6fLYrcduI8ZPqB7bc4N7qqsTXvP6Zp61U0juZo=;
	b=S2EAzwOwoidZo7DPpEmm6LnPm8MJv0eT4BsO+WHCL9FOsUEvf+Ol0OnqO5ODW7fxNxr4
	 0aSS8S3TFfxFc7UcyXI7n3IQjheTc2a+t/BAUOIbc3a0SZ16NXk+TbKkZFmLe87XJIE7V
	 HOl4Vts5XrKDgw9GJBnSt/aG8ZzLAvSOWP8hv1q6fugytIRrQKQZQuHPlWT8zfFii/QYK
	 NR2Kg6G0vF4k5BPDOeRmSyBavjpTWs+On54fVmfEqn7aqdmODK98h9IzsdCichNxdAN05
	 Sfzpf74hvioriJydMAmbS3eEC2O/dwL+/6M8JGCoNUf9+KzkpNRColnJiV2bHFqDh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXD73qLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94771606A333;
	Thu,  3 Dec 2026 09:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXD73qLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE381F000C1;
	Thu,  3 Dec 2026 09:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290982;
	bh=zPf0D6fLYrcduI8ZPqB7bc4N7qqsTXvP6Zp61U0juZo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cXD73qLxJsmOTo8svmbRSlxzL4ntTriA1QEVe+UCXcl/Lif4d8T9pltXB9luK3C27
	 5iasfwstppn5c9Dp8+flICOSWFMRDITMBisdzKjIk5eswg+u/vXNlxyuIMaBXuMhrm
	 1Oz0XEA6qfbkizKikzb/XWz95rY2UARIciQ/eZLXg4/P+TkcabWkQ/HX3gIGgPaDeA
	 NNREgr/0/YX4tslnVrT+3GrH7ZyCkgc4M47wTu1/bdaNOAx0jWnavXAnBxZtGsKptI
	 8PNweP43Bi+uVnWaXbVvMq+GiUuASqmEMcCgz/F8h9qBS99RTgW+Y7i7nv1qnzuPBQ
	 xIZDwdfJ4W0Gg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id DA30035717CB;
	Thu, 03 Dec 2026 09:42:59 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: sbinding@opensource.cirrus.com, hansg@kernel.org, 
 Ma Ke <make_ruc2021@163.com>
Cc: linux-spi@vger.kernel.org, akpm@linux-foundation.org, 
 stable@vger.kernel.org
In-Reply-To: <20261202083152.1807102-1-make_ruc2021@163.com>
References: <20261202083152.1807102-1-make_ruc2021@163.com>
Subject: Re: [RESEND PATCH] spi: Fix controller reference leak in
 acpi_spi_device_alloc()
Message-Id: <179623196217.888730.5563559077792235625.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:19:22 +0000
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
 h=from:subject:message-id; bh=/F6LTpeIhcoC4hWUAawxutV+avCOJTMNOd9EkOy8BWs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFLRcXriq5q/j10IF9EguaenXWf/gn94JJ9R7vtcRzX
 Lb5vyc+6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEdvIxMjxb8OP405+90pF9
 x56abY42vLXekr27w+fJ56ULpt9enfSfkeG1j7SZYE/1y/KGvg2bJ5yT2c8R83x+lrh8dcnCA5n
 7HLkB
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 16:31:52 +0800, Ma Ke wrote:
> spi: Fix controller reference leak in acpi_spi_device_alloc()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: Fix controller reference leak in acpi_spi_device_alloc()
      https://git.kernel.org/broonie/spi/c/eed44f1444bc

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

