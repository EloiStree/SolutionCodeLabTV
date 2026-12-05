pub struct Level0000;

impl Level0000 {
	pub fn run() {
		println!("Hello, level 0000 !");

		let ipv4 = "192.168.187.66";
		let port = 2501;
		let socket_addr = format!("{}:{}", ipv4, port);
		let socket_addr_parsed: std::net::SocketAddr = match socket_addr.parse() {
			Ok(address) => address,
			Err(error) => {
				eprintln!("Failed to parse socket address '{}': {}", socket_addr, error);
				return;
			}
		};

		let message_as_utf8 = b"Hello, world!";
		println!("Socket address: {}", socket_addr_parsed);
		println!("Message as UTF-8 bytes: {:?}", message_as_utf8);

		let udp_socket = match std::net::UdpSocket::bind("0.0.0.0:0") {
			Ok(socket) => socket,
			Err(error) => {
				eprintln!("Failed to bind UDP socket: {}", error);
				return;
			}
		};

		match udp_socket.send_to(message_as_utf8, socket_addr_parsed) {
			Ok(_) => println!("Message sent to {}", socket_addr_parsed),
			Err(error) => eprintln!("Failed to send message to {}: {}", socket_addr_parsed, error),
		}
	}
}

