module packet_parser(
    input  logic        clk,
    input  logic        rst_n,
    input  logic        rx_dv,
    input  logic [7:0]  rx_byte,
    input  logic        rx_byte_valid,

    output logic        in_frame,
    output logic [7:0]  byte_index,
    output logic [47:0] dest_mac,
    output logic [47:0] src_mac,
    output logic [15:0] ethertype,
    output logic [7:0]  ip_protocol,
    output logic [15:0] udp_dst_port,
    output logic [7:0]  payload_byte,
    output logic        payload_valid,
    output logic [4:0]  payload_index
);

logic [3:0] preamble_count;

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        preamble_count <= 4'd0;
        in_frame <= 1'b0;
        byte_index <= 8'd0;
        dest_mac <= 48'd0;
        src_mac <= 48'd0;
        ethertype <= 16'd0;
        ip_protocol <= 8'd0;
        udp_dst_port <= 16'd0;
        payload_byte <= 8'd0;
        payload_valid <= 1'b0;
        payload_index <= 5'd0;
    end else begin
        payload_valid <= 1'b0;

        if (!rx_dv) begin
            preamble_count <= 4'd0;
            in_frame <= 1'b0;
            byte_index <= 8'd0;
        end else if (rx_byte_valid) begin
            if (!in_frame) begin
                if (rx_byte == 8'h55) begin
                    if (preamble_count < 4'd7)
                        preamble_count <= preamble_count + 1'b1;
                end else if ((rx_byte == 8'hD5) && (preamble_count == 4'd7)) begin
                    in_frame <= 1'b1;
                    byte_index <= 8'd0;
                    ethertype <= 16'd0;
                    ip_protocol <= 8'd0;
                    udp_dst_port <= 16'd0;
                end else begin
                    preamble_count <= 4'd0;
                end
            end else begin
                case (byte_index)
                    0:  dest_mac[47:40] <= rx_byte;
                    1:  dest_mac[39:32] <= rx_byte;
                    2:  dest_mac[31:24] <= rx_byte;
                    3:  dest_mac[23:16] <= rx_byte;
                    4:  dest_mac[15:8]  <= rx_byte;
                    5:  dest_mac[7:0]   <= rx_byte;

                    6:  src_mac[47:40] <= rx_byte;
                    7:  src_mac[39:32] <= rx_byte;
                    8:  src_mac[31:24] <= rx_byte;
                    9:  src_mac[23:16] <= rx_byte;
                    10: src_mac[15:8]  <= rx_byte;
                    11: src_mac[7:0]   <= rx_byte;

                    12: ethertype[15:8] <= rx_byte;
                    13: ethertype[7:0]  <= rx_byte;

                    23: ip_protocol <= rx_byte;

                    36: udp_dst_port[15:8] <= rx_byte;
                    37: udp_dst_port[7:0]  <= rx_byte;
                endcase

                if ((byte_index >= 8'd42) && (byte_index <= 8'd67) &&
                    (ethertype == 16'h0800) &&
                    (ip_protocol == 8'h11) &&
                    (udp_dst_port == 16'h1389)) begin
                
                    payload_byte <= rx_byte;
                    payload_valid <= 1'b1;
                    payload_index <= byte_index - 8'd42;
                end

                byte_index <= byte_index + 1'b1;
            end
        end
    end
end

endmodule