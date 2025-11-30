#[allow(unused_use)]
module nft::NFT {

    use std::string::{Self, String};
    use sui::package::{Self, Publisher};
    use sui::display;

    public struct NFT has drop{}

    public struct Nft has key, store{
        id: UID,
        name: String,
        description: String,
        image_url: String,
    } 

    fun init(otw: NFT, ctx: &mut TxContext) {
        
        let publisher = package::claim(otw, ctx);
        transfer::public_transfer(publisher, tx_context::sender(ctx));

    }
    
    #[allow(lint(public_entry))]
    public entry fun mint(
        name: vector<u8>,
        description: vector<u8>, 
        image_url: vector<u8>,
        ctx: &mut TxContext 
    ){
        let simple_nft = Nft {
            id: object::new(ctx),
            name: string::utf8(name),
            description: string::utf8(description),
            image_url: string::utf8(image_url),
        };
        transfer::public_transfer(simple_nft, tx_context::sender(ctx));
    }

    #[allow(lint(public_entry))]
    public entry fun create_display(
        _publisher: &Publisher,
        ctx: &mut TxContext
    ) {
        let mut display = display::new_with_fields<Nft>(
            _publisher,
            vector[
                string::utf8(b"name"),
                   string::utf8(b"description"),
                   string::utf8(b"image_url"),
            ],
            vector[
                string::utf8(b"{name}"),
                string::utf8(b"{description}"),
                   string::utf8(b"{image_url}"),
            ],
            ctx
        );

        display::update_version(&mut display);

        transfer::public_transfer(display, tx_context::sender(ctx));
    }

}