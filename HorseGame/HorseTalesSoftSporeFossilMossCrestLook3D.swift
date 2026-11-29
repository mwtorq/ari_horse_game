import SceneKit
import UIKit

/// Soft HT SoftSporeFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSporeFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHmjBlooms(on: root)
        addHmjStems(on: root)
        addHmjLeaves(on: root)
        addHmjBees(on: root)
        addHmjDew(on: root)
        addHmjGrass(on: root)
        addHmjButterfly(on: root)
        addHmjStone(on: root)
        addHmjSoil(on: root)
        addHmjCloth(on: root)
        addHmjBase(on: root)
        addHmjShadow(on: root)
        polishSoftSporeFossilMossCrestMaterials(on: root)
    }

    private static func addHmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSporeFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmjStems(on root: SCNNode) {
        if root.childNode(withName: "htHmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSporeFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSporeFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmjBees(on root: SCNNode) {
        if root.childNode(withName: "htHmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSporeFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmjDew(on root: SCNNode) {
        if root.childNode(withName: "htHmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSporeFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSporeFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSporeFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmjStone(on root: SCNNode) {
        if root.childNode(withName: "htHmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSporeFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSporeFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSporeFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmjBase(on root: SCNNode) {
        if root.childNode(withName: "htHmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSporeFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSporeFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSporeFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
