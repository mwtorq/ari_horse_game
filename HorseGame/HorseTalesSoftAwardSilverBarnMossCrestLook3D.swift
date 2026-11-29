import SceneKit
import UIKit

/// Soft HT SoftAwardSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZXBlooms(on: root)
        addIZXStems(on: root)
        addIZXLeaves(on: root)
        addIZXBees(on: root)
        addIZXDew(on: root)
        addIZXGrass(on: root)
        addIZXButterfly(on: root)
        addIZXStone(on: root)
        addIZXSoil(on: root)
        addIZXCloth(on: root)
        addIZXBase(on: root)
        addIZXShadow(on: root)
        polishSoftAwardSilverBarnMossCrestMaterials(on: root)
    }

    private static func addIZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZXStems(on root: SCNNode) {
        if root.childNode(withName: "htIZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZXBees(on root: SCNNode) {
        if root.childNode(withName: "htIZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZXDew(on root: SCNNode) {
        if root.childNode(withName: "htIZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZXStone(on root: SCNNode) {
        if root.childNode(withName: "htIZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZXBase(on root: SCNNode) {
        if root.childNode(withName: "htIZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
