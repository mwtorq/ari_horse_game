import SceneKit
import UIKit

/// Soft HT firewood accents at barn — cord stacks, chopping block, maul, kindling, cover.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFirewoodLook3D {

    static func applyAll(on root: SCNNode) {
        addCordStacks(on: root)
        addChopBlock(on: root)
        addMaul(on: root)
        addKindlingCrib(on: root)
        addWoodCover(on: root)
        addAshBucket(on: root)
        addWheelCart(on: root)
        addBarkPile(on: root)
        addWedgeSet(on: root)
        addMeasureStick(on: root)
        addSawHorsePair(on: root)
        addTarpRoll(on: root)
        polishFirewoodMaterials(on: root)
    }

    private static func addCordStacks(on root: SCNNode) {
        if root.childNode(withName: "htCordStacks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCordStacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let cord = GeometryKit3D.firewoodCord(index: i)
            cord.position = SCNVector3(p.x - 4.0 + Float(i) * 1.5, 0, p.z - 8.0)
            group.addChildNode(cord)
        }
        root.addChildNode(group)
    }

    private static func addChopBlock(on root: SCNNode) {
        if root.childNode(withName: "htChopBlock", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChopBlock"
        let p = WorldCoords3D.place(.barn)
        let block = GeometryKit3D.firewoodChopBlock()
        block.position = SCNVector3(p.x - 5.5, 0, p.z - 7.0)
        group.addChildNode(block); root.addChildNode(group)
    }

    private static func addMaul(on root: SCNNode) {
        if root.childNode(withName: "htWoodMaul", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodMaul"
        let p = WorldCoords3D.place(.barn)
        let maul = GeometryKit3D.splittingMaul()
        maul.position = SCNVector3(p.x - 5.0, 0.4, p.z - 6.8)
        maul.eulerAngles.z = 0.3
        group.addChildNode(maul); root.addChildNode(group)
    }

    private static func addKindlingCrib(on root: SCNNode) {
        if root.childNode(withName: "htKindling", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKindling"
        let p = WorldCoords3D.place(.barn)
        let crib = GeometryKit3D.kindlingCrib()
        crib.position = SCNVector3(p.x - 3.0, 0, p.z - 7.2)
        group.addChildNode(crib); root.addChildNode(group)
    }

    private static func addWoodCover(on root: SCNNode) {
        if root.childNode(withName: "htWoodCover", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodCover"
        let p = WorldCoords3D.place(.barn)
        let cover = GeometryKit3D.firewoodRoofCover()
        cover.position = SCNVector3(p.x - 2.5, 1.4, p.z - 8.0)
        group.addChildNode(cover); root.addChildNode(group)
    }

    private static func addAshBucket(on root: SCNNode) {
        if root.childNode(withName: "htAshBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAshBucket"
        let p = WorldCoords3D.place(.barn)
        let bucket = GeometryKit3D.ranchBucket(color: UIColor(red: 0.35, green: 0.32, blue: 0.3, alpha: 1))
        bucket.position = SCNVector3(p.x - 5.8, 0, p.z - 7.5)
        group.addChildNode(bucket); root.addChildNode(group)
    }

    private static func addWheelCart(on root: SCNNode) {
        if root.childNode(withName: "htWoodCart", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodCart"
        let p = WorldCoords3D.place(.barn)
        let cart = GeometryKit3D.firewoodHandCart()
        cart.position = SCNVector3(p.x - 6.5, 0, p.z - 8.5)
        group.addChildNode(cart); root.addChildNode(group)
    }

    private static func addBarkPile(on root: SCNNode) {
        if root.childNode(withName: "htBarkPile", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBarkPile"
        let p = WorldCoords3D.place(.barn)
        let pile = GeometryKit3D.barkChipPile()
        pile.position = SCNVector3(p.x - 4.5, 0, p.z - 6.5)
        group.addChildNode(pile); root.addChildNode(group)
    }

    private static func addWedgeSet(on root: SCNNode) {
        if root.childNode(withName: "htWedges", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWedges"
        let p = WorldCoords3D.place(.barn)
        let wedges = GeometryKit3D.splittingWedges()
        wedges.position = SCNVector3(p.x - 5.2, 0.5, p.z - 7.0)
        group.addChildNode(wedges); root.addChildNode(group)
    }

    private static func addMeasureStick(on root: SCNNode) {
        if root.childNode(withName: "htCordStick", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCordStick"
        let p = WorldCoords3D.place(.barn)
        let stick = GeometryKit3D.cordMeasureStick()
        stick.position = SCNVector3(p.x - 3.5, 0, p.z - 6.8)
        group.addChildNode(stick); root.addChildNode(group)
    }

    private static func addSawHorsePair(on root: SCNNode) {
        if root.childNode(withName: "htWoodSawHorse", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodSawHorse"
        let p = WorldCoords3D.place(.barn)
        let horse = GeometryKit3D.toolSawHorse()
        horse.position = SCNVector3(p.x - 6.0, 0, p.z - 6.5)
        group.addChildNode(horse); root.addChildNode(group)
    }

    private static func addTarpRoll(on root: SCNNode) {
        if root.childNode(withName: "htWoodTarp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodTarp"
        let p = WorldCoords3D.place(.barn)
        let tarp = GeometryKit3D.firewoodTarpRoll()
        tarp.position = SCNVector3(p.x - 2.0, 0, p.z - 7.5)
        group.addChildNode(tarp); root.addChildNode(group)
    }

    private static func polishFirewoodMaterials(on root: SCNNode) {
        let names = [
            "htCordStacks", "htChopBlock", "htWoodMaul", "htKindling",
            "htWoodCover", "htAshBucket", "htWoodCart", "htBarkPile",
            "htWedges", "htCordStick", "htWoodSawHorse", "htWoodTarp",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("wood") || n.contains("bark") || n.contains("cord") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.85)
                        mat.metalness.contents = NSNumber(value: 0.08)
                    }
                }
            }
        }
    }
}
