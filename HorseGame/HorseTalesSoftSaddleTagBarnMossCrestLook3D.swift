import SceneKit
import UIKit

/// Soft HT SoftSaddleTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPWBlooms(on: root)
        addHPWStems(on: root)
        addHPWLeaves(on: root)
        addHPWBees(on: root)
        addHPWDew(on: root)
        addHPWGrass(on: root)
        addHPWButterfly(on: root)
        addHPWStone(on: root)
        addHPWSoil(on: root)
        addHPWCloth(on: root)
        addHPWBase(on: root)
        addHPWShadow(on: root)
        polishSoftSaddleTagBarnMossCrestMaterials(on: root)
    }

    private static func addHPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPWStems(on root: SCNNode) {
        if root.childNode(withName: "htHPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPWBees(on root: SCNNode) {
        if root.childNode(withName: "htHPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPWDew(on root: SCNNode) {
        if root.childNode(withName: "htHPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPWStone(on root: SCNNode) {
        if root.childNode(withName: "htHPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPWBase(on root: SCNNode) {
        if root.childNode(withName: "htHPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
