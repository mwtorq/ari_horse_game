import SceneKit
import UIKit

/// Soft HT SoftSashTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITPBlooms(on: root)
        addITPStems(on: root)
        addITPLeaves(on: root)
        addITPBees(on: root)
        addITPDew(on: root)
        addITPGrass(on: root)
        addITPButterfly(on: root)
        addITPStone(on: root)
        addITPSoil(on: root)
        addITPCloth(on: root)
        addITPBase(on: root)
        addITPShadow(on: root)
        polishSoftSashTrayBarnMossCrestMaterials(on: root)
    }

    private static func addITPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITPStems(on root: SCNNode) {
        if root.childNode(withName: "htITPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITPBees(on root: SCNNode) {
        if root.childNode(withName: "htITPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITPDew(on root: SCNNode) {
        if root.childNode(withName: "htITPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITPGrass(on root: SCNNode) {
        if root.childNode(withName: "htITPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITPStone(on root: SCNNode) {
        if root.childNode(withName: "htITPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITPSoil(on root: SCNNode) {
        if root.childNode(withName: "htITPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSashTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITPCloth(on root: SCNNode) {
        if root.childNode(withName: "htITPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSashTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITPBase(on root: SCNNode) {
        if root.childNode(withName: "htITPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSashTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITPShadow(on root: SCNNode) {
        if root.childNode(withName: "htITPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSashTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
