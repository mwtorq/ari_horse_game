import SceneKit
import UIKit

/// Soft HT SoftDurumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDurumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDurBlooms(on: root)
        addDurStems(on: root)
        addDurLeaves(on: root)
        addDurBees(on: root)
        addDurDew(on: root)
        addDurGrass(on: root)
        addDurButterfly(on: root)
        addDurStone(on: root)
        addDurSoil(on: root)
        addDurCloth(on: root)
        addDurBase(on: root)
        addDurShadow(on: root)
        polishSoftDurumCrestMaterials(on: root)
    }

    private static func addDurBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDurBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDurumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDurStems(on root: SCNNode) {
        if root.childNode(withName: "htDurStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDurumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDurLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDurLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDurumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDurBees(on root: SCNNode) {
        if root.childNode(withName: "htDurBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDurumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDurDew(on root: SCNNode) {
        if root.childNode(withName: "htDurDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDurumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDurGrass(on root: SCNNode) {
        if root.childNode(withName: "htDurGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDurumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDurButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDurButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDurumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDurStone(on root: SCNNode) {
        if root.childNode(withName: "htDurStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDurumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDurSoil(on root: SCNNode) {
        if root.childNode(withName: "htDurSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDurumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDurCloth(on root: SCNNode) {
        if root.childNode(withName: "htDurCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDurumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDurBase(on root: SCNNode) {
        if root.childNode(withName: "htDurBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDurumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDurShadow(on root: SCNNode) {
        if root.childNode(withName: "htDurShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDurShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDurumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDurumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
