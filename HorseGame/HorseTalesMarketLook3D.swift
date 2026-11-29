import SceneKit
import UIKit

/// Soft HT town market accents — awnings, crates, scale, hanging signs, bushels, bunting.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMarketLook3D {

    static func applyAll(on root: SCNNode) {
        addMarketAwnings(on: root)
        addProduceCrates(on: root)
        addMarketScale(on: root)
        addHangingSigns(on: root)
        addBushelBaskets(on: root)
        addBunting(on: root)
        addPriceChalkboards(on: root)
        addBarrelPlanters(on: root)
        polishMarketMaterials(on: root)
    }

    // MARK: - Awnings

    /// Soft striped market awnings at plaza edge.
    private static func addMarketAwnings(on root: SCNNode) {
        if root.childNode(withName: "htMarketAwnings", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMarketAwnings"
        let p = WorldCoords3D.place(.townPlaza)
        let colors: [UIColor] = [
            UIColor(red: 0.7, green: 0.35, blue: 0.28, alpha: 1),
            UIColor(red: 0.25, green: 0.45, blue: 0.55, alpha: 1),
            UIColor(red: 0.55, green: 0.5, blue: 0.3, alpha: 1),
        ]
        for i in 0..<3 {
            let awning = GeometryKit3D.marketAwning(color: colors[i])
            awning.position = SCNVector3(p.x - 4.0 + Float(i) * 3.5, 2.2, p.z + 4.5)
            group.addChildNode(awning)
        }
        root.addChildNode(group)
    }

    // MARK: - Produce crates

    /// Soft stacked produce crates.
    private static func addProduceCrates(on root: SCNNode) {
        if root.childNode(withName: "htProduceCrates", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htProduceCrates"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<6 {
            let crate = GeometryKit3D.fruitCrate()
            crate.position = SCNVector3(
                p.x - 3.5 + Float(i % 3) * 1.0,
                Float(i / 3) * 0.4,
                p.z + 3.5
            )
            group.addChildNode(crate)
        }
        root.addChildNode(group)
    }

    // MARK: - Scale

    /// Soft market produce scale.
    private static func addMarketScale(on root: SCNNode) {
        if root.childNode(withName: "htMarketScale", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMarketScale"
        let p = WorldCoords3D.place(.townPlaza)
        let scale = GeometryKit3D.feedScale()
        scale.position = SCNVector3(p.x + 1.5, 0.9, p.z + 3.8)
        group.addChildNode(scale)
        root.addChildNode(group)
    }

    // MARK: - Hanging signs

    /// Soft hanging shop signs.
    private static func addHangingSigns(on root: SCNNode) {
        if root.childNode(withName: "htMarketSigns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMarketSigns"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let sign = GeometryKit3D.hangingMarketSign(index: i)
            sign.position = SCNVector3(p.x - 3.5 + Float(i) * 3.5, 2.6, p.z + 4.3)
            group.addChildNode(sign)
        }
        root.addChildNode(group)
    }

    // MARK: - Bushels

    /// Soft bushel baskets of produce.
    private static func addBushelBaskets(on root: SCNNode) {
        if root.childNode(withName: "htBushels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBushels"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let basket = GeometryKit3D.harvestBasket()
            basket.position = SCNVector3(p.x + Float(i) * 1.2 - 1.5, 0, p.z + 2.8)
            group.addChildNode(basket)
        }
        root.addChildNode(group)
    }

    // MARK: - Bunting

    /// Soft festival bunting across plaza.
    private static func addBunting(on root: SCNNode) {
        if root.childNode(withName: "htMarketBunting", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMarketBunting"
        let p = WorldCoords3D.place(.townPlaza)
        let bunting = GeometryKit3D.festivalBunting()
        bunting.position = SCNVector3(p.x, 3.5, p.z + 2.0)
        group.addChildNode(bunting)
        root.addChildNode(group)
    }

    // MARK: - Price boards

    /// Soft price chalkboards at stalls.
    private static func addPriceChalkboards(on root: SCNNode) {
        if root.childNode(withName: "htPriceBoards", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPriceBoards"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let board = GeometryKit3D.rationChalkboard()
            board.position = SCNVector3(p.x - 3.5 + Float(i) * 3.5, 1.4, p.z + 4.0)
            board.scale = SCNVector3(0.55, 0.55, 0.55)
            group.addChildNode(board)
        }
        root.addChildNode(group)
    }

    // MARK: - Barrel planters

    /// Soft barrel planters at plaza corners.
    private static func addBarrelPlanters(on root: SCNNode) {
        if root.childNode(withName: "htBarrelPlanters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelPlanters"
        let p = WorldCoords3D.place(.townPlaza)
        let offsets: [(Float, Float)] = [(5.5, 5.0), (-5.5, 5.0), (5.5, -3.0), (-5.5, -3.0)]
        for (dx, dz) in offsets {
            let planter = GeometryKit3D.barrelPlanter()
            planter.position = SCNVector3(p.x + dx, 0, p.z + dz)
            group.addChildNode(planter)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft fabric awnings + dry wood crates — ranch neutrals.
    private static func polishMarketMaterials(on root: SCNNode) {
        let names = [
            "htMarketAwnings", "htProduceCrates", "htMarketScale", "htMarketSigns",
            "htBushels", "htMarketBunting", "htPriceBoards", "htBarrelPlanters",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("awning") || n.contains("bunting") || n.contains("fabric") {
                        mat.roughness.contents = NSNumber(value: 0.85)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("metal") || n.contains("scale") {
                        mat.roughness.contents = NSNumber(value: 0.5)
                        mat.metalness.contents = NSNumber(value: 0.4)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
