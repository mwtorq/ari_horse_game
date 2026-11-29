import SceneKit
import UIKit

/// Soft HT clothesline expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesClotheslineExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addLine(on: root)
        addSheets(on: root)
        addPins(on: root)
        addBasket(on: root)
        addPegs(on: root)
        addTowel(on: root)
        addShirt(on: root)
        addProp(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishClotheslineExpandMaterials(on: root)
    }

    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htLinePosts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLinePosts"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let post = GeometryKit3D.clotheslineExpandPost(index: i)
            post.position = SCNVector3(p.x - 2.0 + Float(i) * 3.5, 0, p.z + 1.5)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    private static func addLine(on root: SCNNode) {
        if root.childNode(withName: "htLineWire", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLineWire"
        let p = WorldCoords3D.place(.lawn)
        let line = GeometryKit3D.clotheslineExpandLine()
        line.position = SCNVector3(p.x - 0.25, 1.6, p.z + 1.5)
        group.addChildNode(line); root.addChildNode(group)
    }

    private static func addSheets(on root: SCNNode) {
        if root.childNode(withName: "htLineSheets", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLineSheets"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.clotheslineExpandSheet(index: i)
            s.position = SCNVector3(p.x - 1.5 + Float(i) * 1.0, 1.2, p.z + 1.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPins(on root: SCNNode) {
        if root.childNode(withName: "htLinePins", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLinePins"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let pin = GeometryKit3D.clotheslineExpandPin(index: i)
            pin.position = SCNVector3(p.x - 1.6 + Float(i) * 0.5, 1.62, p.z + 1.5)
            group.addChildNode(pin)
        }
        root.addChildNode(group)
    }

    private static func addBasket(on root: SCNNode) {
        if root.childNode(withName: "htLineBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLineBasket"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.clotheslineExpandBasket()
        b.position = SCNVector3(p.x - 0.5, 0, p.z + 1.9)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addPegs(on root: SCNNode) {
        if root.childNode(withName: "htLinePegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLinePegs"
        let p = WorldCoords3D.place(.lawn)
        let pegs = GeometryKit3D.clotheslineExpandPegBag()
        pegs.position = SCNVector3(p.x + 0.2, 0.05, p.z + 1.9)
        group.addChildNode(pegs); root.addChildNode(group)
    }

    private static func addTowel(on root: SCNNode) {
        if root.childNode(withName: "htLineTowel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLineTowel"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.clotheslineExpandTowel()
        t.position = SCNVector3(p.x + 0.8, 1.25, p.z + 1.5)
        group.addChildNode(t); root.addChildNode(group)
    }

    private static func addShirt(on root: SCNNode) {
        if root.childNode(withName: "htLineShirt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLineShirt"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.clotheslineExpandShirt()
        s.position = SCNVector3(p.x - 0.2, 1.3, p.z + 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addProp(on root: SCNNode) {
        if root.childNode(withName: "htLineProp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLineProp"
        let p = WorldCoords3D.place(.lawn)
        let prop = GeometryKit3D.clotheslineExpandProp()
        prop.position = SCNVector3(p.x - 0.25, 0, p.z + 1.5)
        group.addChildNode(prop); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htLinePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLinePath"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.clotheslineExpandPath(index: i)
            s.position = SCNVector3(p.x - 1.5 + Float(i) * 0.5, 0, p.z + 2.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htLineBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLineBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.clotheslineExpandBase()
        b.position = SCNVector3(p.x - 0.25, 0, p.z + 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htLineShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLineShadow"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.clotheslineExpandShadow()
        s.position = SCNVector3(p.x - 0.25, 0.01, p.z + 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishClotheslineExpandMaterials(on root: SCNNode) {
        let prefixes = ["htLine"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
