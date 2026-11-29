import SceneKit
import UIKit

/// Soft HT SoftCoreSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXXBlooms(on: root)
        addJXXStems(on: root)
        addJXXLeaves(on: root)
        addJXXBees(on: root)
        addJXXDew(on: root)
        addJXXGrass(on: root)
        addJXXButterfly(on: root)
        addJXXStone(on: root)
        addJXXSoil(on: root)
        addJXXCloth(on: root)
        addJXXBase(on: root)
        addJXXShadow(on: root)
        polishSoftCoreSignBarnMossCrestMaterials(on: root)
    }

    private static func addJXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXXStems(on root: SCNNode) {
        if root.childNode(withName: "htJXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXXBees(on root: SCNNode) {
        if root.childNode(withName: "htJXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXXDew(on root: SCNNode) {
        if root.childNode(withName: "htJXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXXStone(on root: SCNNode) {
        if root.childNode(withName: "htJXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoreSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoreSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXXBase(on root: SCNNode) {
        if root.childNode(withName: "htJXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoreSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoreSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
