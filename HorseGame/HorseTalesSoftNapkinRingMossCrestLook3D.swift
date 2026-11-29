import SceneKit
import UIKit

/// Soft HT SoftNapkinRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNapkinRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWbuBlooms(on: root)
        addWbuStems(on: root)
        addWbuLeaves(on: root)
        addWbuBees(on: root)
        addWbuDew(on: root)
        addWbuGrass(on: root)
        addWbuButterfly(on: root)
        addWbuStone(on: root)
        addWbuSoil(on: root)
        addWbuCloth(on: root)
        addWbuBase(on: root)
        addWbuShadow(on: root)
        polishSoftNapkinRingMossCrestMaterials(on: root)
    }

    private static func addWbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNapkinRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbuStems(on root: SCNNode) {
        if root.childNode(withName: "htWbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNapkinRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNapkinRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbuBees(on root: SCNNode) {
        if root.childNode(withName: "htWbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNapkinRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbuDew(on root: SCNNode) {
        if root.childNode(withName: "htWbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNapkinRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNapkinRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNapkinRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbuStone(on root: SCNNode) {
        if root.childNode(withName: "htWbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNapkinRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNapkinRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNapkinRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbuBase(on root: SCNNode) {
        if root.childNode(withName: "htWbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNapkinRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNapkinRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNapkinRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
