Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674122;
	b=asoovVcmCmn+Yh4I+la5xr62ZgcK3jUeC89AeNNg1JSKc7GiOdUsFuwRoiktSfw9F6tZ
	 KzbUxzXa4assSnDKCjyMzNN5lREUZQznbV7v3MDEzX5IaD8bXkVpJ+m2g+JkBldTe6nfT
	 MoNT48u5nWP9wfWXGMS1yp3sAIPbywY4wUaSA3ErpzR9wkIrkGcWkbpCAiy7Px/WXcHQI
	 +yXq0a51S7NBDXaiAv1zxJgvL2yB5ad4sqeEpLT+bh3aH1vm/wEQ0WRvnL5kdL3d9ZXP8
	 qmmiUor5JKweIOtdPPo1fkstH00AZZ0IkKZjm3Hp6bkV+dvehyCHzSTrQwDEQRLsmYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a3dIorm4P0T1Vkmu6R47KAw0xd0i2YdTJS5Gyqt5hDY=;
	b=SmkmDcamDax8nuXktv0IGtVaMYqtEBsMBQARZrTFxBqfgzji7iuqjXkE9HeWc6gZOO5n
	 FSvXka8D9VZj24PmnGWiiao3jZa1xYjCeoHXWTToqPYwJ2qIGZ+iDNEFyQLvp9Sns3fB5
	 v8nsIhTfDnOi9LZ0GKoLfep2tmKPsRTORaVKganrQNk9MkItLAd95Ximpm2zTDja2mIVD
	 MIXjKsNfavpbg7YfNSC5+gjuQSZ2O7mS/mRwpg5os8cKMe5nF+LswhE4gb2COBKfuYzfI
	 d/eFKy4ABSvbF5bFXRJ66w3t/a7d9/pPeZ00mD1AyLzJRdZUMn4qOQLiFNkruCKFcCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpzGBgBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0527E606A31D;
	Mon,  7 Dec 2026 20:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpzGBgBz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639D71F00936;
	Mon,  7 Dec 2026 20:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674121;
	bh=a3dIorm4P0T1Vkmu6R47KAw0xd0i2YdTJS5Gyqt5hDY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CpzGBgBzoKYA7G91EAWRiSWmhgvOKaDU6SyI56kEz5AIYOeFquaS/e2lEWiYq6EuN
	 d1/X10vTjAISsgx+XhColCFJrwvLTH2ezpqh5eY5HHCbaICb73LBas8NmBuJxTTVgD
	 FP1iPb6qmcX1W15nctdi2bdZvsxACnIYMj9HTunuxpREDFMrBX8utLisf7XzGaZ+oi
	 K1Vu10EYZXoOlsJXOJmbTh93uv3MMb5NRy+hiKn9Yz8/w0yRPdcf3fNiqLoryveGgI
	 75aXw3C5dYgn4bAG/sXh+F2AR7tBYE8/2bofEmHtXehJ9evOrDml0/nZN5CJG53wNR
	 SoZYCwK8Fep2A==
Date: Mon, 7 Dec 2026 14:08:39 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org,
	Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Mark Brown <broonie@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Leilk Liu <leilk.liu@mediatek.com>, linux-kernel@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Benson Leung <bleung@chromium.org>, chrome-platform@lists.linux.dev,
	linux-spi@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH 4/6] dt-bindings: arm: mediatek: Add Google Tarkin
Message-ID: <179667411857.2990992.13676821538178990535.robh@kernel.org>
References: <20261128141443.13065-1-sinha.aryan03@gmail.com>
 <20261128141443.13065-5-sinha.aryan03@gmail.com>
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
In-Reply-To: <20261128141443.13065-5-sinha.aryan03@gmail.com>


On Sat, 28 Nov 2026 19:44:28 +0530, Aryan Sinha wrote:
> Tarkin is a MT8189 based Chromebook from the Skywalker platform, sold by
> ASUS as the CM1405 and CM1406.
> 
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

