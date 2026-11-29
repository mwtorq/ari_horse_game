import SceneKit
import UIKit

/// Soft HT SoftHordeumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHordeumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHrdBlooms(on: root)
        addHrdStems(on: root)
        addHrdLeaves(on: root)
        addHrdBees(on: root)
        addHrdDew(on: root)
        addHrdGrass(on: root)
        addHrdButterfly(on: root)
        addHrdStone(on: root)
        addHrdSoil(on: root)
        addHrdCloth(on: root)
        addHrdBase(on: root)
        addHrdShadow(on: root)
        polishSoftHordeumCrestMaterials(on: root)
    }

    private static func addHrdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHrdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHordeumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrdStems(on root: SCNNode) {
        if root.childNode(withName: "htHrdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHordeumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHrdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHordeumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHrdBees(on root: SCNNode) {
        if root.childNode(withName: "htHrdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHordeumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrdDew(on root: SCNNode) {
        if root.childNode(withName: "htHrdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHordeumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHrdGrass(on root: SCNNode) {
        if root.childNode(withName: "htHrdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHordeumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHrdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHrdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHordeumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrdStone(on root: SCNNode) {
        if root.childNode(withName: "htHrdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHordeumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrdSoil(on root: SCNNode) {
        if root.childNode(withName: "htHrdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHordeumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrdCloth(on root: SCNNode) {
        if root.childNode(withName: "htHrdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHordeumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrdBase(on root: SCNNode) {
        if root.childNode(withName: "htHrdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHordeumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrdShadow(on root: SCNNode) {
        if root.childNode(withName: "htHrdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrdShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHordeumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHordeumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
