import SceneKit
import UIKit

/// Soft HT SoftSashSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITEBlooms(on: root)
        addITEStems(on: root)
        addITELeaves(on: root)
        addITEBees(on: root)
        addITEDew(on: root)
        addITEGrass(on: root)
        addITEButterfly(on: root)
        addITEStone(on: root)
        addITESoil(on: root)
        addITECloth(on: root)
        addITEBase(on: root)
        addITEShadow(on: root)
        polishSoftSashSignBarnMossCrestMaterials(on: root)
    }

    private static func addITEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITEStems(on root: SCNNode) {
        if root.childNode(withName: "htITEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITELeaves(on root: SCNNode) {
        if root.childNode(withName: "htITELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITEBees(on root: SCNNode) {
        if root.childNode(withName: "htITEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITEDew(on root: SCNNode) {
        if root.childNode(withName: "htITEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITEGrass(on root: SCNNode) {
        if root.childNode(withName: "htITEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITEStone(on root: SCNNode) {
        if root.childNode(withName: "htITEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITESoil(on root: SCNNode) {
        if root.childNode(withName: "htITESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITECloth(on root: SCNNode) {
        if root.childNode(withName: "htITECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITEBase(on root: SCNNode) {
        if root.childNode(withName: "htITEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITEShadow(on root: SCNNode) {
        if root.childNode(withName: "htITEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
