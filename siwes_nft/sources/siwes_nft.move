/*
/// Module: siwes_nft
module siwes_nft::siwes_nft;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

module siwes_nft::siwes_nft;

use std::string;
use sui::display;
use sui::object::{UID, new};
use sui::package::Publisher;
use sui::transfer;
use sui::tx_context::{Self, TxContext};

/// NFT struct that defines our Badge
public struct Badge has key, store {
    id: UID,
    name: string::String,
    description: string::String,
    image_url: string::String,
}

/// Mint NFT to the person who calls the function
public entry fun mint_badge(name: vector<u8>, description: vector<u8>, ctx: &mut TxContext) {
    let sender = tx_context::sender(ctx);

    let nft = Badge {
        id: new(ctx),
        name: string::utf8(name),
        description: string::utf8(description),
        image_url: string::utf8(b"https://i.ibb.co/Mkrdy7cF/yourimage.png"), // The single, hardcoded image
    };

    transfer::transfer(nft, sender);
}

/// One-time function to create the Display object for wallet rendering
public entry fun create_display(publisher: &Publisher, ctx: &mut TxContext) {
    let mut disp = display::new<Badge>(publisher, ctx);

    display::add(&mut disp, string::utf8(b"name"), string::utf8(b"{name}"));
    display::add(&mut disp, string::utf8(b"description"), string::utf8(b"{description}"));
    display::add(&mut disp, string::utf8(b"image_url"), string::utf8(b"{image_url}"));

    display::update_version(&mut disp);
    transfer::public_share_object(disp);
}
