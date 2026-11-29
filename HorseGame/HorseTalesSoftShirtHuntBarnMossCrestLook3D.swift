import SceneKit
import UIKit

/// Soft HT SoftShirtHuntBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtHuntBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJXBlooms(on: root)
        addIJXStems(on: root)
        addIJXLeaves(on: root)
        addIJXBees(on: root)
        addIJXDew(on: root)
        addIJXGrass(on: root)
        addIJXButterfly(on: root)
        addIJXStone(on: root)
        addIJXSoil(on: root)
        addIJXCloth(on: root)
        addIJXBase(on: root)
        addIJXShadow(on: root)
        polishSoftShirtHuntBarnMossCrestMaterials(on: root)
    }

    private static func addIJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtHuntBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJXStems(on root: SCNNode) {
        if root.childNode(withName: "htIJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtHuntBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtHuntBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJXBees(on root: SCNNode) {
        if root.childNode(withName: "htIJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtHuntBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJXDew(on root: SCNNode) {
        if root.childNode(withName: "htIJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtHuntBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtHuntBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtHuntBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJXStone(on root: SCNNode) {
        if root.childNode(withName: "htIJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtHuntBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtHuntBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtHuntBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJXBase(on root: SCNNode) {
        if root.childNode(withName: "htIJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtHuntBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtHuntBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtHuntBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
