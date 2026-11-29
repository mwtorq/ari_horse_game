import SceneKit
import UIKit

/// Soft HT SoftFanJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFanJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNWBlooms(on: root)
        addFNWStems(on: root)
        addFNWLeaves(on: root)
        addFNWBees(on: root)
        addFNWDew(on: root)
        addFNWGrass(on: root)
        addFNWButterfly(on: root)
        addFNWStone(on: root)
        addFNWSoil(on: root)
        addFNWCloth(on: root)
        addFNWBase(on: root)
        addFNWShadow(on: root)
        polishSoftFanJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFNWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFanJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNWStems(on root: SCNNode) {
        if root.childNode(withName: "htFNWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFanJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFanJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNWBees(on root: SCNNode) {
        if root.childNode(withName: "htFNWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFanJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNWDew(on root: SCNNode) {
        if root.childNode(withName: "htFNWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFanJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFanJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFanJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNWStone(on root: SCNNode) {
        if root.childNode(withName: "htFNWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFanJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNWBase(on root: SCNNode) {
        if root.childNode(withName: "htFNWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFanJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
