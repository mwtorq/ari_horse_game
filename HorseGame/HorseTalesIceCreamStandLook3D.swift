import SceneKit
import UIKit

/// Soft HT ice-cream stand accents at Mary’s — cart, scoops, jars, awning, stools, chalk board.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIceCreamStandLook3D {

    static func applyAll(on root: SCNNode) {
        addCreamCart(on: root)
        addScoopSet(on: root)
        addSyrupJars(on: root)
        addAwning(on: root)
        addStools(on: root)
        addChalkBoard(on: root)
        addConeHolder(on: root)
        addIceChest(on: root)
        addNapkinCaddy(on: root)
        addSprinkleTins(on: root)
        addWhipCan(on: root)
        addMenuCard(on: root)
        polishIceCreamMaterials(on: root)
    }

    private static func addCreamCart(on root: SCNNode) {
        if root.childNode(withName: "htCreamCart", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreamCart"
        let p = WorldCoords3D.place(.maryTreats)
        let cart = GeometryKit3D.iceCreamCart()
        cart.position = SCNVector3(p.x + 3.5, 0, p.z - 2.5)
        group.addChildNode(cart); root.addChildNode(group)
    }

    private static func addScoopSet(on root: SCNNode) {
        if root.childNode(withName: "htScoopSet", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScoopSet"
        let p = WorldCoords3D.place(.maryTreats)
        let scoops = GeometryKit3D.iceCreamScoops()
        scoops.position = SCNVector3(p.x + 3.5, 1.1, p.z - 2.2)
        group.addChildNode(scoops); root.addChildNode(group)
    }

    private static func addSyrupJars(on root: SCNNode) {
        if root.childNode(withName: "htSyrupJars", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyrupJars"
        let p = WorldCoords3D.place(.maryTreats)
        let jars = GeometryKit3D.syrupJarRow()
        jars.position = SCNVector3(p.x + 4.2, 1.05, p.z - 2.5)
        group.addChildNode(jars); root.addChildNode(group)
    }

    private static func addAwning(on root: SCNNode) {
        if root.childNode(withName: "htCreamAwning", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreamAwning"
        let p = WorldCoords3D.place(.maryTreats)
        let awning = GeometryKit3D.creamStandAwning()
        awning.position = SCNVector3(p.x + 3.5, 2.0, p.z - 2.5)
        group.addChildNode(awning); root.addChildNode(group)
    }

    private static func addStools(on root: SCNNode) {
        if root.childNode(withName: "htCreamStools", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreamStools"
        let p = WorldCoords3D.place(.maryTreats)
        for i in 0..<3 {
            let stool = GeometryKit3D.creamStool(index: i)
            stool.position = SCNVector3(p.x + 2.5 + Float(i) * 0.55, 0, p.z - 1.5)
            group.addChildNode(stool)
        }
        root.addChildNode(group)
    }

    private static func addChalkBoard(on root: SCNNode) {
        if root.childNode(withName: "htCreamChalk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCreamChalk"
        let p = WorldCoords3D.place(.maryTreats)
        let board = GeometryKit3D.creamChalkBoard()
        board.position = SCNVector3(p.x + 4.8, 1.3, p.z - 2.8)
        group.addChildNode(board); root.addChildNode(group)
    }

    private static func addConeHolder(on root: SCNNode) {
        if root.childNode(withName: "htConeHolder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htConeHolder"
        let p = WorldCoords3D.place(.maryTreats)
        let holder = GeometryKit3D.waffleConeHolder()
        holder.position = SCNVector3(p.x + 3.0, 1.05, p.z - 2.6)
        group.addChildNode(holder); root.addChildNode(group)
    }

    private static func addIceChest(on root: SCNNode) {
        if root.childNode(withName: "htIceChest", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIceChest"
        let p = WorldCoords3D.place(.maryTreats)
        let chest = GeometryKit3D.creamIceChest()
        chest.position = SCNVector3(p.x + 2.5, 0, p.z - 3.0)
        group.addChildNode(chest); root.addChildNode(group)
    }

    private static func addNapkinCaddy(on root: SCNNode) {
        if root.childNode(withName: "htNapkinCaddy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNapkinCaddy"
        let p = WorldCoords3D.place(.maryTreats)
        let caddy = GeometryKit3D.napkinCaddy()
        caddy.position = SCNVector3(p.x + 4.0, 1.05, p.z - 2.1)
        group.addChildNode(caddy); root.addChildNode(group)
    }

    private static func addSprinkleTins(on root: SCNNode) {
        if root.childNode(withName: "htSprinkleTins", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSprinkleTins"
        let p = WorldCoords3D.place(.maryTreats)
        for i in 0..<4 {
            let tin = GeometryKit3D.sprinkleTin(index: i)
            tin.position = SCNVector3(p.x + 3.2 + Float(i) * 0.22, 1.05, p.z - 2.8)
            group.addChildNode(tin)
        }
        root.addChildNode(group)
    }

    private static func addWhipCan(on root: SCNNode) {
        if root.childNode(withName: "htWhipCan", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhipCan"
        let p = WorldCoords3D.place(.maryTreats)
        let can = GeometryKit3D.whipCreamCan()
        can.position = SCNVector3(p.x + 4.5, 1.05, p.z - 2.2)
        group.addChildNode(can); root.addChildNode(group)
    }

    private static func addMenuCard(on root: SCNNode) {
        if root.childNode(withName: "htMenuCard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMenuCard"
        let p = WorldCoords3D.place(.maryTreats)
        let card = GeometryKit3D.creamMenuCard()
        card.position = SCNVector3(p.x + 3.8, 1.15, p.z - 1.9)
        group.addChildNode(card); root.addChildNode(group)
    }

    private static func polishIceCreamMaterials(on root: SCNNode) {
        let names = [
            "htCreamCart", "htScoopSet", "htSyrupJars", "htCreamAwning",
            "htCreamStools", "htCreamChalk", "htConeHolder", "htIceChest",
            "htNapkinCaddy", "htSprinkleTins", "htWhipCan", "htMenuCard",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.75)
                    mat.metalness.contents = NSNumber(value: 0.05)
                }
            }
        }
    }
}
