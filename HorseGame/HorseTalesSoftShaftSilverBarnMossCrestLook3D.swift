import SceneKit
import UIKit

/// Soft HT SoftShaftSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFXBlooms(on: root)
        addKFXStems(on: root)
        addKFXLeaves(on: root)
        addKFXBees(on: root)
        addKFXDew(on: root)
        addKFXGrass(on: root)
        addKFXButterfly(on: root)
        addKFXStone(on: root)
        addKFXSoil(on: root)
        addKFXCloth(on: root)
        addKFXBase(on: root)
        addKFXShadow(on: root)
        polishSoftShaftSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFXStems(on root: SCNNode) {
        if root.childNode(withName: "htKFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFXBees(on root: SCNNode) {
        if root.childNode(withName: "htKFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFXDew(on root: SCNNode) {
        if root.childNode(withName: "htKFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFXStone(on root: SCNNode) {
        if root.childNode(withName: "htKFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFXBase(on root: SCNNode) {
        if root.childNode(withName: "htKFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
