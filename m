Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017802;
	b=4CHQUB/NMVBZ8Vax3+BFREhTMtKhYL+dGRz5CiscGqQ1Bbft4b8hnbgGoKWROj0wCpNV
	 FMec8sPtrlJFGvymJG5F1vZXbc4AxfNYZhM9LkIimD0DYhA1VQKMhysOc78byhldXdfj7
	 FQs6g9x4ygEvgMSXNqpUur86iH1vZgWLnOO2qh9NGjaHKgX1WxSZTIqM5/7+IPsUoZiN1
	 e7tRvC3yNfG45RkyOwsB6xy6Wd+pgmCVKbcATmqd+DgN4/GP6CU9/d9YtStCaRHwVg7ef
	 GaFBj9xEkUUjf/qcpUYhmG6ZXcP+JJN3iz5XlFodrux0k78p0E2dLSFuA52rj/ORNBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8/WBeqX0avR8X9kMZRUaCRw5JtfFz3+4QpBuTsfxBUE=;
	b=LxAROVacpw5l/T9vK5PvQEiD65DyMTkV0GAYR1aTB9/d31PphqVYhJpl5q/zUtnAy0vp
	 fs/pTo6rnUo25m6DY494fP6I54MScZ+YPUVOn99MG9Fr36Dla02j9Xb1pUwopHsM3wN/5
	 aw7eQNRR6KdNRfeQ+fV1ej3yuw/AGCX6pOJRFB1OyXvx+LKJOTAmNdYIXtTYY3vGoeHjn
	 zpsYFsCqoczdRjDS3Leq0L1uiyIdAPLYkbzxHG7U/xWn6antGmkkwC5YMOzhjDzjPQADz
	 9i76RBNUt+Ttf50fZCy395HcxCjGIQq6fS1Srn3VDUUbpQ6MX3JRbfXj1mzuytL8mIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLOlwQeK;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F50606A32F
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 05:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLOlwQeK
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde827b7b95so3395019a12.0
        for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 21:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017801; x=1796622601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8/WBeqX0avR8X9kMZRUaCRw5JtfFz3+4QpBuTsfxBUE=;
        b=nLOlwQeKajsqGYr756Ljo4aEjDB/4iOMSSAtMLqPO4alF9woMOPCuznB9J8tvdVU7O
         rLocub4Jpqmt0rBiuK8EQu8wtUiVO7WglNRZ7y2lOC0+IMRS5zCbbw9m9QM4kv8ZYt1X
         Yj0mv8wq1YD0SKJ6/F14me+0ZOoWA772e/RmJtFWabdx03U/xpiHZX1j77C2AnC4tR6T
         eJ/ZM+PooejmWhNgo+Vs9k664+9EKGxA3qllK+M3j8vlFlTr0FPnOQwUUWeqJk7QW1cY
         Eqpe3VA/yRc+CwB4wTjEAnZ5Oxg4LEvw78+nXjdUAw/fmGxrw1Ueno/MUvOKPQWe561K
         BS1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017801; x=1796622601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8/WBeqX0avR8X9kMZRUaCRw5JtfFz3+4QpBuTsfxBUE=;
        b=OXo5t/N2AA4wr8FFQnw30XBgJNMJ3yNLvDbTrrFq8MlcUOKl8w3Bbd4PjjMX0QbB5q
         UaPqCBY+oFjT5oLGAeMaxXgMkI1b940VW2Fc9z/tJAnc8aLM1EXYbamAYoYs1M4wgrIP
         Y5uX9teDuKcp3jTvUbxnQmNPv3ThPZZJuBTTOa/gRD7kWFlqj1r60wzhkj2ljEmW0QCY
         2XZlU/aex/66B4D74IElxG7fnBpcGOyk+AsDkKENICvEK9sZuh0SdYjr1J3poLlCjSRf
         aisqd25s6f1jJA4jZYDH48AUzzX3MRulDx6xE0O85IC60ols7BAj5SvsqdAYecSZSCSD
         aVLQ==
X-Gm-Message-State: APuU4Z9DHTKvq6YKRdGSxgPLVnCAPuTTT6xleSfFZWTT9D2WKSa8YNS7
	AdweL0zDWqomOiPUDpLbPe01hMDoWONYgNM95QAuROxvBIg12HnqLAAj
X-Gm-Gg: AZFdTZdJ5yH7CESrVMVM5wrB/2rLaPkAi3I9X8CmeatVtZ+Xj0/y+Emj2I6weljdKKN
	7YSMspHMTKqmJimpUa0ouohelMAvH3WxllFgh3ck4tFeep/jEEefw03pVlisbMhoXyB50qxtiBZ
	G+cxZceZweDoXmONeWkkIZTK6hQCVCqg/MnUDE/B+NzIYRi5w5JFg4GEAMJAucX31oLKk20roTZ
	Az2l3bPstgm+8qtXQ93WLoZveJkTlVk38LF0sZXssDcy1hzwmusvbu/7HGGlU865jUnK4JzFRP9
	De38iONe9xvyhI2bEh8csaALzeL/kHajYnhSNIERc7ctheAQf9cpR7jSyqqrd7LIF4GLN55cw+B
	vJT75Q+dnjsivA8Qj3WGVO/gTO0LuoVrlhK30qs0NJ3cQauF/Nga9W2ObNETuBKtMdi11tVIUJx
	t/RPqECMeqH3MqtflCiaFS+q5JZyL/RkjaI4TgSSeMPIK1GjbIQI6EscNu6N6Sl8GlsTTZdUgP5
	G56l7WkHtbp2NBxJxxHMRLyiHKsnmAvflDSBqHS4YRDmy6ngZ+932QH1PEuiiwTrVQ64ekBRvNf
	mQwwK77jTl74vwdScg1XzTdrYnLNYcS5KEg9+RXBnmZTqcg5Lg==
X-Received: by 2002:a17:90b:4ac5:b0:3ab:c80:936f with SMTP id 98e67ed59e1d1-3b41c8e16e3mr26868521a91.16.1796017801357;
        Sun, 29 Nov 2026 21:50:01 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm7185261a91.14.2026.11.29.21.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:50:01 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 61CB24168D41;
	Mon, 30 Nov 2026 13:49:58 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH 2/2] spi: spidev_test: Add an option to request DTR transfers
Date: Mon, 30 Nov 2026 13:49:31 +0800
Message-Id: <20261130054931.2441438-3-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130054931.2441438-1-chengminglin@mxic.com.tw>
References: <20261130054931.2441438-1-chengminglin@mxic.com.tw>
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

Add a -x/--dtr option setting SPI_IOC_XFER_DTR on every transfer of the
message, so that Double Transfer Rate transfers can be exercised with
spidev_test. Like the bus width options, it applies to all the
transfers. Report it along with the other device settings.

Controllers without DTR support reject such transfers, in which case
spidev_test reports that the message could not be sent.

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 tools/spi/spidev_test.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/tools/spi/spidev_test.c b/tools/spi/spidev_test.c
index 5bd3159f6..dd429a94c 100644
--- a/tools/spi/spidev_test.c
+++ b/tools/spi/spidev_test.c
@@ -41,6 +41,7 @@ static char *output_file;
 static uint32_t speed = 500000;
 static uint16_t delay;
 static uint16_t word_delay;
+static int dtr;
 static int verbose;
 static int transfer_size = -1;
 static int transfers = 1;
@@ -169,6 +170,7 @@ static void transfer(int fd, uint8_t const * const tx, uint8_t const * const rx,
 			.word_delay_usecs = word_delay,
 			.speed_hz = speed,
 			.bits_per_word = bits,
+			.flags = dtr ? SPI_IOC_XFER_DTR : 0,
 		};
 
 		if (tx_buf)
@@ -244,7 +246,7 @@ static void transfer(int fd, uint8_t const * const tx, uint8_t const * const rx,
 
 static void print_usage(const char *prog)
 {
-	printf("Usage: %s [-2348CDFHILMNOPRSTZbcdiloprstvwz]\n", prog);
+	printf("Usage: %s [-2348CDFHILMNOPRSTZbcdiloprstvwxz]\n", prog);
 	puts("general device settings:\n"
 		 "  -D --device         device to use (default /dev/spidev1.1)\n"
 		 "  -s --speed          max speed (Hz)\n"
@@ -262,6 +264,7 @@ static void print_usage(const char *prog)
 		 "  -2 --dual           dual transfer\n"
 		 "  -4 --quad           quad transfer\n"
 		 "  -8 --octal          octal transfer\n"
+		 "  -x --dtr            double transfer rate\n"
 		 "  -3 --3wire          SI/SO signals shared\n"
 		 "  -Z --3wire-hiz      high impedance turnaround\n"
 		 "data:\n"
@@ -318,12 +321,13 @@ static void parse_opts(int argc, char *argv[])
 			{ "mosi-idle-low", 0, 0, 'M' },
 			{ "predictable",   1, 0, 'P' },
 			{ "transfers",     1, 0, 'T' },
+			{ "dtr",           0, 0, 'x' },
 			{ "verbose",       0, 0, 'v' },
 			{ NULL, 0, 0, 0 },
 		};
 		int c;
 
-		c = getopt_long(argc, argv, "D:s:d:w:b:i:o:lctrHOLC3ZFMNR248p:P:T:vS:zI:",
+		c = getopt_long(argc, argv, "D:s:d:w:b:i:o:lctrHOLC3ZFMNR248p:P:T:vS:zI:x",
 				lopts, NULL);
 
 		if (c == -1)
@@ -429,6 +433,9 @@ static void parse_opts(int argc, char *argv[])
 		case 'I':
 			iterations = atoi(optarg);
 			break;
+		case 'x':
+			dtr = 1;
+			break;
 		default:
 			print_usage(argv[0]);
 		}
@@ -648,6 +655,8 @@ int main(int argc, char *argv[])
 	printf("spi mode: 0x%x\n", mode);
 	printf("bits per word: %u\n", bits);
 	printf("max speed: %u Hz (%u kHz)\n", speed, speed/1000);
+	if (dtr)
+		printf("dtr: on\n");
 
 	if (input_tx)
 		transfer_escaped_string(fd, input_tx);
-- 
2.25.1

