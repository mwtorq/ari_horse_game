import SceneKit
import UIKit

/// Soft HT SoftNestFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNestFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDmjBlooms(on: root)
        addDmjStems(on: root)
        addDmjLeaves(on: root)
        addDmjBees(on: root)
        addDmjDew(on: root)
        addDmjGrass(on: root)
        addDmjButterfly(on: root)
        addDmjStone(on: root)
        addDmjSoil(on: root)
        addDmjCloth(on: root)
        addDmjBase(on: root)
        addDmjShadow(on: root)
        polishSoftNestFossilMossCrestMaterials(on: root)
    }

    private static func addDmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNestFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmjStems(on root: SCNNode) {
        if root.childNode(withName: "htDmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNestFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNestFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDmjBees(on root: SCNNode) {
        if root.childNode(withName: "htDmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNestFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmjDew(on root: SCNNode) {
        if root.childNode(withName: "htDmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNestFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htDmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNestFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNestFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmjStone(on root: SCNNode) {
        if root.childNode(withName: "htDmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNestFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htDmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNestFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htDmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNestFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmjBase(on root: SCNNode) {
        if root.childNode(withName: "htDmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNestFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htDmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNestFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNestFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
