import SceneKit
import UIKit

/// Soft HT SoftCoolShadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolShadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUasBlooms(on: root)
        addUasStems(on: root)
        addUasLeaves(on: root)
        addUasBees(on: root)
        addUasDew(on: root)
        addUasGrass(on: root)
        addUasButterfly(on: root)
        addUasStone(on: root)
        addUasSoil(on: root)
        addUasCloth(on: root)
        addUasBase(on: root)
        addUasShadow(on: root)
        polishSoftCoolShadeMossCrestMaterials(on: root)
    }

    private static func addUasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolShadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUasStems(on root: SCNNode) {
        if root.childNode(withName: "htUasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolShadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolShadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUasBees(on root: SCNNode) {
        if root.childNode(withName: "htUasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolShadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUasDew(on root: SCNNode) {
        if root.childNode(withName: "htUasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolShadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUasGrass(on root: SCNNode) {
        if root.childNode(withName: "htUasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolShadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolShadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUasStone(on root: SCNNode) {
        if root.childNode(withName: "htUasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolShadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUasSoil(on root: SCNNode) {
        if root.childNode(withName: "htUasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoolShadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUasCloth(on root: SCNNode) {
        if root.childNode(withName: "htUasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoolShadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUasBase(on root: SCNNode) {
        if root.childNode(withName: "htUasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoolShadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUasShadow(on root: SCNNode) {
        if root.childNode(withName: "htUasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUasShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoolShadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolShadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
