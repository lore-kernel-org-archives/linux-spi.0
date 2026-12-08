Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740971;
	b=iMPDdUVFLIIFtRzs2jFxO1R03OsHrx7HDSjbQaSLN+D82HYzUedVP8MtovZ06XgJK9tD
	 CA+F+LNEfgFk8BBZoV38uxjbMIWai7HhTXAZvuxmZusf6F20Sn4jfrFKbe1HfNGtlCP+Y
	 dRYDTbQDV1O9tr14UZFxcicIK2gQyQWztaL9uTXiUnPfGIoWCm6GVUrtW7k/5BwZ1Ei2s
	 mh0nsMjmQ6BxP1zuZEIf8kwDxUtPC5ej/8FiMg6u2BuoDKF/htzwaKF8BB1nxlESZE4hu
	 zAb+DOYbPU3ueQy+Nfih+9wTsNLlZqMF7b3ldQqThFnm37ryEQywmPFVE6rzF7wS2Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ml+1EcJ6sCTBa6GoExMsEZRq8pL86lVvMLAbpcOFlRo=;
	b=3+235XANHf1gMO3B1xtfsvd80CQPzu7nPa2M+9m8OfA863VxZDrxzvYBMXYwnlgQn7p/
	 nmQ/lS7RTEg6OH0Drr2vhsoxoQbU1ntD+mkXD7rUGRxE7FW9EGFC7xSNgasw05O/o1WWv
	 D4tcHa8yIJe0dye1Dmf76JftVIiNTHnjP6MxVriqy9GziVWfVlRzE3PQXWZGryUMKDThh
	 VAz8yyz3wLS5D+umFNFjCAlJTELiRzeRMPbPVQYvxMxDZ4knAATe1jIzrAPL+pflkr1NK
	 d20f+hHz8qa8sgDwN5XdD5cBR1w0MqvFToy9dbbJI2fIz5WWBXxSCn/m2Gs7hswNEDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0hRv1+U/";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F88606A330
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 14:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F88606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hRv1+U/
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so2781537f8f.3
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 06:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740970; x=1797345770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ml+1EcJ6sCTBa6GoExMsEZRq8pL86lVvMLAbpcOFlRo=;
        b=0hRv1+U/uE6wP4WqznbthYC4W2cmJpNm2fOyTn9lOrN9KJVGDY2SAjdfUjI61TbRCo
         QiYCEZlKJ20F4MTl29pFwT07QMK2QjJjS9C5PahaF54kfXHqcVqz7PPGRQnnUeh0I04Z
         kgho5RzaQtqrC50+IMs+WF44br4uzjS+bphmjsFCcP+E/KdswLbTIU/xwf6fVQ1PAZr0
         3LiOkURQSmN2J21GOp8ixyl49g8wxk3saiNVLEkj1y6kvhVhnoa2rMzHnvD2XCV6jqoM
         +gmePAsXyrYrxL0Qe1HTBENxGgI9TN+2sH7LZRF6JV+2E4OenCpiLzgNtV3pwCaTpNx/
         Zy9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740970; x=1797345770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ml+1EcJ6sCTBa6GoExMsEZRq8pL86lVvMLAbpcOFlRo=;
        b=O2MDf8B1wENTwsBe2gQnLKTNjW/tCZ2QzmuHQN8fpacunaG+QmTBKfoHjeqIHcYjyU
         Yv5EuSQcXgiSqr1NdjmIUrAuhV4Mv2qOWDafJ7Qb0VQkHtopO3rrnJnafAVDw/AKteH9
         IGyWDlhn1/OAR50YNeIEMTXichOvETKDfvRx9QTBAgvEEzRVrE3qY7fzS5elqgj3i3B6
         /bHV79JcMnZucAnvxcatHuxqHNzWsm+cfx0uF6k6XoC/vLFIrcpTacnWgLVCjS8AH1nb
         M3k3S39AtPhYl/gEcnqNmjlrEz8/hDim+QyNt1TWx9t8zgVNbRPMf1BWI/roFDOvRYtW
         Tl0Q==
X-Forwarded-Encrypted: i=1; AL+hErE8OSpeO/FhdFai4O4D7EIMeFFd7ThuWogqpuLfCEvRNHlqbwWweB5zWrQCVPqkOdJl3JHYR6mKpcc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FacTmMLS9Ud1WwITXwdLTZE625FUQh1LZLt3V5Igl0syTlINU
	UadBO82hrAxkvsnUV50J4CIPzRbmr4259gyjjhPnxdpn+2hQma7aXdxk
X-Gm-Gg: AZFdTZcYmIVBnVp2ZGrKIqpaIiljk/PRiivt8ZfOVgY8Ap0hkpMEtLNzGVbI361nWwL
	HY2PRNMkdSbb2zBJb380vLa10OKQrXeMLOf6E+6+fz2qVu1WfKBt3SUxTAw8xaERf8wEdQCg1/X
	Jja30+PIsvU0jRGBWBfkMeGwwTJUW7DNnjp5eunI8HYNFBl4c2/Pcku6ZCdkf4Kr9zl7vG8IEGh
	r9aeF/VlaOb/UoS5fZaxsCRKHCYlYS3hpdJOhrdapxdS82mAm4CHSRu9PonXQ7Z97cVpXIrhrUm
	4ebojWHKdJYGJcLX2ueDFJ4LlL9anpJkKGMYJgqzUnvPFgez+nTUuDnoJDsJ8Lpw5mBT8Vc1Ym+
	H5OgXYDbEl4miXj0VF0G8Gg7oAYTONjgIjIa3tiVGyem93oLf7Fn0D+sz4HDOc/VtmcrS075o6z
	h3hUhJsnJMBLvNP81mNuAfgXTu8eU7IbzxERbLIJlQw/Aaxv1itKYMGC53w4IELHtlcerz0p6Ws
	jO05YnEZYBWGHxhOmlK6Tidh3eMkqbfClRgtBpjOMGmRu4Z8s4M4mGKWehD7TAhVFTiSnkJrIgn
	YXoCQSfSWVLcMYxdFmnoQ+5aQ2e9rA5TGfK0V5lLNc62Rc6R9UM=
X-Received: by 2002:a05:600c:4f81:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bc0d9d5409mr18757105e9.23.1796740969876;
        Tue, 08 Dec 2026 06:42:49 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm134635775e9.12.2026.12.08.06.42.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:42:49 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	linux-spi@vger.kernel.org
Cc: Ryan Wanner <ryan.wanner@microchip.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Radu Pirea <radu.pirea@microchip.com>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] spi: atmel: keep DMA chunks to whole 16 bit words
Date: Tue,  8 Dec 2026 15:42:44 +0100
Message-ID: <20261208144246.2309050-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208144246.2309050-1-angelo.compagnucci@gmail.com>
References: <20261208144246.2309050-1-angelo.compagnucci@gmail.com>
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

The PDC path cuts a long transfer into chunks of max_dma_len bytes, that
is SPI_MAX_DMA_XFER: 65535, an odd size. With more than 8 bits per word,
a chunk takes 65535 bytes off the remaining length, but programs the PDC
counters with 65535 / 2 = 32767 words, that is 65534 bytes. One byte is
lost at each chunk, and the next chunk starts in the middle of a word.

The SPI core also cuts the DMA scatterlists into segments of max_dma_len
bytes, so a segment can end in the middle of a word too.

The chunks were PAGE_SIZE, an even size, before SPI_MAX_DMA_XFER. Make
it 65534: it is even, and still within the limits of the PDC and of the
DMA controller.

Fixes: 7910d9af000a ("spi: atmel: Use core SPI_MASTER_MUST_[RT]X handling")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
  - No change

Changes v1 -> v2:
  - New patch: make SPI_MAX_DMA_XFER even, so that the transfers and
    DMA chunks cut at that size keep whole 16 bit words [Mark Brown]

 drivers/spi/spi-atmel.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-atmel.c b/drivers/spi/spi-atmel.c
index 8bb9c9616e326..6343686d1a5b4 100644
--- a/drivers/spi/spi-atmel.c
+++ b/drivers/spi/spi-atmel.c
@@ -291,7 +291,7 @@ struct atmel_spi_device {
 	u32			csr;
 };
 
-#define SPI_MAX_DMA_XFER	65535 /* true for both PDC and DMA */
+#define SPI_MAX_DMA_XFER	65534 /* even, within the PDC and DMA limits */
 #define INVALID_DMA_ADDRESS	0xffffffff
 
 /*
-- 
2.53.0

