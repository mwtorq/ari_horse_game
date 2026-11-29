import SceneKit
import UIKit

/// Soft HT SoftAwardFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAXBlooms(on: root)
        addJAXStems(on: root)
        addJAXLeaves(on: root)
        addJAXBees(on: root)
        addJAXDew(on: root)
        addJAXGrass(on: root)
        addJAXButterfly(on: root)
        addJAXStone(on: root)
        addJAXSoil(on: root)
        addJAXCloth(on: root)
        addJAXBase(on: root)
        addJAXShadow(on: root)
        polishSoftAwardFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAXStems(on root: SCNNode) {
        if root.childNode(withName: "htJAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAXBees(on root: SCNNode) {
        if root.childNode(withName: "htJAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAXDew(on root: SCNNode) {
        if root.childNode(withName: "htJAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAXStone(on root: SCNNode) {
        if root.childNode(withName: "htJAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAXBase(on root: SCNNode) {
        if root.childNode(withName: "htJAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
