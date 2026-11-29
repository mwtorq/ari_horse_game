import SceneKit
import UIKit

/// Soft HT SoftBreechesBlackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesBlackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIPBlooms(on: root)
        addIIPStems(on: root)
        addIIPLeaves(on: root)
        addIIPBees(on: root)
        addIIPDew(on: root)
        addIIPGrass(on: root)
        addIIPButterfly(on: root)
        addIIPStone(on: root)
        addIIPSoil(on: root)
        addIIPCloth(on: root)
        addIIPBase(on: root)
        addIIPShadow(on: root)
        polishSoftBreechesBlackBarnMossCrestMaterials(on: root)
    }

    private static func addIIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesBlackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIPStems(on root: SCNNode) {
        if root.childNode(withName: "htIIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesBlackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesBlackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIPBees(on root: SCNNode) {
        if root.childNode(withName: "htIIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesBlackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIPDew(on root: SCNNode) {
        if root.childNode(withName: "htIIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesBlackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesBlackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesBlackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIPStone(on root: SCNNode) {
        if root.childNode(withName: "htIIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesBlackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesBlackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesBlackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIPBase(on root: SCNNode) {
        if root.childNode(withName: "htIIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesBlackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesBlackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesBlackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
