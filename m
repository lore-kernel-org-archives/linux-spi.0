Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997307;
	b=HBpe22sfT5qLLWqADsS9+Ru+T7Vc735lcEkeErqdyIm/hc3pjQTAyUEm23HCmoySEeVb
	 0qe8MZKdq9TOPvunoTlEtaTOHeBFCuXDwUkqGNkY4MvsUbe3a/XBpy9sAA+ywHYohGAJy
	 qzB9ZtQbutD7dy8KmDiavNuE2tQfKxEw9kFyZj8F2YhR5O+hNHAt0Pl67/GZv04hb9OBf
	 YZi6qlQJqKX8HsJD7eqp76LzCVhS80R1lQ8IL3mlIb2Qf2SSKN7afNBGPltcb7YRjBYEo
	 MA0Sl5Fd+T0C76Z4b93+4Nekee3pvhTmKuqojHLn38BbVvYuPoqbQHRUVyp78Wf3QkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UmxIX2W91dNn/nML9bJAALzCRQbMz6NooOk/qzY8LUY=;
	b=ey9XveJDG3Cuyr86APE5JKVPwexTUbnJc32FBqJx1edKg5LJZtbzVTn36RpjDfBxZu4G
	 GjA+HGhXpvVoqRXzcC4vq5K9rXyRShdAHWpPmTF8h5NKZOj/kFB6JiJuEv0fsO9Utyugr
	 AI3OfQQm5mHhEY3moZHVmmkM9FqxTGmTLr1R9YLBRRk+RdwxSBcHQCuC2xi/cv3h6D66O
	 QMRIgmlJ8wx9pBKpx7yNS5vo+7PwE4oJhXyFyQM31vhTXwyA5bVDIFZe26ubWQw5UWcFR
	 HnlOelnz3BAmfFI0+1q1c60+jgjA5lmXvMB2F0IrdB7oaHSFPnJeLdQScAMWCr+Iqtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhaSVxSQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6A646606A31A;
	Fri, 11 Dec 2026 13:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhaSVxSQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B48EC1F0092B;
	Fri, 11 Dec 2026 13:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997307;
	bh=UmxIX2W91dNn/nML9bJAALzCRQbMz6NooOk/qzY8LUY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fhaSVxSQwv7u8mc5De8Z8PcbAXHbRdOtLZmhbLBKEO1LR2Z122UXO/OUfwHAcG1Hy
	 5Pt0nmo1nV6uizKSxUM+wiyOQfmoyvb8Y9YYSkwggAoUk60M59JYj+tpKd7Mdw68jt
	 J1EfWzyFZYyP2fnCdp/Tw/GtdZisoVJVEcJJPhLSTQ/smWpEIeCTSZz6O40h3+SY4i
	 pInLqgDJxxoORi0Uzi8FqYhvTG0H7BThd91HQcQnRsN716robveB8WJX6Q67teaE/x
	 rc2oFZf/ry4sVOUYguuY4VgLcDwEWQc6/xScY1vPZ/UN7e61aLkekPH3AphHyegmUs
	 /Jw3fAdhGAytw==
Date: Fri, 11 Dec 2026 14:55:04 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca
 compatible to SA8787P
Message-ID: <tncuac4udi5hqwitwyemsxoqqvttmjtx6kymbbu37oynif4b3c@ldk727ubunzj>
References: <73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com>

On Fri, Dec 11, 2026 at 06:21:58PM +0530, Yadu M G wrote:
> Commit bd27156d0b85 ("spi: dt-bindings: Add compatible for Qualcomm Seca
> SoC") added the "qcom,secaau-geni-spi" compatible. However, the
> automotive (GearVM), firmware-managed variant uses
> "qcom,sa8787p-geni-spi" as compatible with a fallback to
> "qcom,sa8255p-geni-spi". Replace it and fold it into the enum with
> "qcom,sa8797p-geni-spi".
> 
> No devicetree or driver uses the old compatible.
> 
> Fixes: bd27156d0b85 ("spi: dt-bindings: Add compatible for Qualcomm Seca SoC")
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
