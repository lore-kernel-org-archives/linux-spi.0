Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973164;
	b=ayqZF0QnsYzqSXxnGyPLaVqdi9cGhhIeUVKpVUwOhOyWQWa6ZNbrTg/woffrAISaoRr/
	 opzv0wu/PGJMmSpMZvMxoUi4c91aTfarcCxRRwv1yAHs+iZIVm6fBw4Lu9AktQWSgvBb2
	 TuDfj87ouvO5IrdJTZJlnss+bsRWLvQxOrK6D2bNP+PgEo12WP1pmU5E2Pg3nDFbZhHK8
	 G5cuPvWcCC6zzI9UdCWQ4endqyYJJFB1Zc+aP+FgpCIOyAcArhwsoryBvTHuxCjACxfvP
	 qlkz4i0bASTKMgqQooYdrW+e844pCAwQi626jqoTmfS5P++x27vn3wdHNzA5fKQJjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973164;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=1y7YItbBNM+nzqYZgNpi4AzvNTjFg/X5gbcqajEY3ao=;
	b=jxVIKsX0wPYHTInKXybyYMVHNgcIxq01QNIw7ez50W+vyd5jxaMcukYd6GucubBcO8xK
	 ft05sD3MVv7zF/DK5JnCh8ObKVFdnnqyR4YkDaXT0R5nF7Ooj9vqHLH1nUqtVWQnJijp0
	 3dvwUxov1jN7f6X29K1e8H5At1R6ffZQSCUa3HF18+lRuP2ZDmPaH+vutbWrIo5n2xTL8
	 3vo2Xwt8Cyo4GSos/PdhZ+BXCwwlF8YJBn0uuBuL1FwttCs3mgKQLSCjf/6ZvBz6LPAxR
	 3FCKkJTFvSosaJKSWkxwjC5DW2YJ6s/qEBJGizpNpHsUj0ESGl+B6liUYcqGf1wwWIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oljdcfyc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC84606A31A
	for <linux-spi@vger.kernel.org>; Tue, 22 Dec 2026 20:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oljdcfyc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 790F51F000D9;
	Tue, 22 Dec 2026 20:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973164;
	bh=1y7YItbBNM+nzqYZgNpi4AzvNTjFg/X5gbcqajEY3ao=;
	h=Subject:From:Date:To;
	b=OljdcfycDOv7H4m+wpfywlD1HAOOSvk4fF0WWGwnifD4/3HIEEMSPS7rxB1jN8YDZ
	 ITGT93sXTr+5zq+LCVx6HtQ7dUDJlE1bVIP5o306I54cNeL4Shw3CgKcxIkZRjc3Ox
	 ncjoAwS0loIGzNXcoyvrruFFX/cVmSRNsnSPAjsZ8JWGIDfFV06JygiOexnLuJ8/y6
	 AeM+Z2yxa960AAQk31KQwCD6tOI2i+pG/aKLzYIbfLVwdjokHGIbantOPdLMa02fsE
	 amNoMYQEzpgxglrNnZVupXUH47Z3Mtv+B81VxftWItHueFoti0PB5WDZCMO/hzltPx
	 0QzAf2W8hGsuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB6E3808236;
	Tue, 22 Dec 2026 20:59:24 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Patchwork housekeeping for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179797316325.1258911.16824128600244687773.git-patchwork-housekeeping@kernel.org>
Date: Tue, 22 Dec 2026 20:59:23 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v12] spi: cadence-quadspi: add PHY tuning support (2026-12-22T20:31:07)
  Superseding: [v11] spi: cadence-quadspi: add PHY tuning support (2026-11-05T10:58:17):
    [v11,01/19] spi: dt-bindings: add spi-max-post-config-frequency-hz property
    [v11,02/19] spi: dt-bindings: add spi-phy-pattern-partition property
    [v11,03/19] spi: parse spi-max-post-config-frequency-hz into post_config_max_speed_hz
    [v11,04/19] spi: spi-mem: teach spi_mem_adjust_op_freq() about post-config ops
    [v11,05/19] spi: spi-mem: add execute_tuning callback and spi_mem_execute_tuning()
    [v11,06/19] spi: cadence-quadspi: move cqspi_readdata_capture earlier
    [v11,07/19] spi: cadence-quadspi: add DQS support to read data capture
    [v11,08/19] spi: cadence-quadspi: add PHY tuning support
    [v11,09/19] spi: cadence-quadspi: skip DDR PHY tuning for 2-byte-address ops (i2383)
    [v11,10/19] spi: cadence-quadspi: refactor direct read path for PHY support
    [v11,11/19] spi: cadence-quadspi: enable PHY for direct reads
    [v11,12/19] spi: cadence-quadspi: enable PHY for indirect writes
    [v11,13/19] spi: cadence-quadspi: reprogram CS timing on every chip-select switch
    [v11,14/19] spi: cadence-quadspi: reprogram PHY DLL on runtime resume
    [v11,15/19] mtd: spinand: extract variant ranking logic into spinand_op_find_best_variant()
    [v11,16/19] mtd: spinand: negotiate optimal controller operating point before dirmap creation
    [v11,17/19] mtd: spi-nor: extract read op template construction into helper
    [v11,18/19] mtd: spi-nor: run controller optimization before dirmap creation
    [v11,19/19] mtd: spi-nor: reset max_read_op frequency for security register reads

Checked 279 series in 5.77 seconds.
This project currently has 17493 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

