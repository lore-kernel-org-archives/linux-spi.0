Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332601;
	b=GNaInVBmFUUCvWxOKfpXtdV0noCaDgGjxd/elM/U3kzt1cTwaCKS2GwuQjVwBGSF8eYF
	 WE0BpjiRmN4oJTGfPYT98Y6sZOLDc5CbCZp/YHfesO4DJkLRKVkYX+KVxReUf8ntrZGII
	 JsUl/o/eAQgjqqvPL8oNIPbDCxxbaZJnUuo1is6tVE0EcnC1zymLKipy2ia9o9OmHSanQ
	 oFafsbip6tAelCioCplZI9cs1jzvlw6/wz8RPjb+xpytzhsvloFjpU/BHQOK8j//Nyt/z
	 XmoWDt8TuN8M1CqWOViN2fmZGItY/O3zPu+73yVSjjLO/EGpEFmZYuon1JdlvRBscTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O8IhkWPWRyB32f8DpQySO2nAV1rIwSaoS0ItQBu1cl0=;
	b=RiIlSxs93ug+r97i5KCQ2XHZTF0GxIjfoUCgIg052uPDtY6DdsAox0W93f51nyRO0/It
	 PKLtFaRpJLVou5HUZm7OHziK6ioeWmVBtrHzWl1egxwqPz1FAXzp8lwPKKHEXVHYCXJEY
	 j9vhMio5Ozn7oh/xA2Q7VRleZqq36fhNkZmoCk1qYWWnNGv033Q8zOTGgtdULQR1duLjZ
	 pHyV/lLMHsDVMWwQQe/XH4RWsI50Le4TqLL0L0BIrvS/zDin/o2mFiHvZSkxo2D+CPPmv
	 MeSmyQfq9/w45QvtIwK/MIyFB8IYGcJdBM5OXmbbyKCEBzVjxCCSpWlwZBgi0uhxDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jt7DYP8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A654606A31A
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jt7DYP8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89401F000D9;
	Sun, 27 Dec 2026 00:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332601;
	bh=O8IhkWPWRyB32f8DpQySO2nAV1rIwSaoS0ItQBu1cl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jt7DYP8mRLV99EXKElrjw1ShrncIBA4AFS0CiB/1L5fry+MEN9b1eM5/jVLXb2Cyb
	 PI6OlhDFQLldK2GBjehgy1BCwc5Ms/gYayFsi/OfVntnYXrJfoFx16ISBKixA40Nma
	 UHhLyfKz5ONSNw5eM84v00BOWmBULPFJHkGYT3aDpikKryoXAokxFAqJssF/hJvMfW
	 j91sVXD3EDaReT2/zaDICCFVDatWiLSAqoSYczqEex4NAcTBx+nIptLqr2aXfRAtHl
	 IQxBKfNE9Dn3KSqfWKA7UBSc6o8gVQ4mmvlROUKDgZXVEPMBdCkjCqDAwE1pC2UKH1
	 uC+jAaXqRzQKA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: Re: [PATCH 1/3] spi: topcliff-pch: fix the message queue flush
Date: Sat, 26 Dec 2026 19:49:59 -0500
Message-ID: <20261227004959.3107391-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179812699944.962067.13938676046565860541.b4-review@b4>
References: <20261216155359.897024-1-sashal@kernel.org> <179812699944.962067.13938676046565860541.b4-review@b4>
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

> This
> needs a check for the list being empty adding to the worker or
> something.

> The failed allocation was for the current message which is already
> dequeued and in flight, I think we need to propagate the error to the
> caller here.  This was already buggy.

Agreed on both. The worker can find the queue empty even without a failed
allocation, so v2 checks for that first. A failed allocation now ends the
message it was for and leaves the waiting ones alone. The DMA setup had the
same hole and is fixed too. v2 is in a new thread.

-- 
Thanks,
Sasha
