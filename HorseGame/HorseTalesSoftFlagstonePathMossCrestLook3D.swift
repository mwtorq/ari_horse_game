import SceneKit
import UIKit

/// Soft HT SoftFlagstonePathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagstonePathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQDBlooms(on: root)
        addAQDStems(on: root)
        addAQDLeaves(on: root)
        addAQDBees(on: root)
        addAQDDew(on: root)
        addAQDGrass(on: root)
        addAQDButterfly(on: root)
        addAQDStone(on: root)
        addAQDSoil(on: root)
        addAQDCloth(on: root)
        addAQDBase(on: root)
        addAQDShadow(on: root)
        polishSoftFlagstonePathMossCrestMaterials(on: root)
    }

    private static func addAQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagstonePathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQDStems(on root: SCNNode) {
        if root.childNode(withName: "htAQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagstonePathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagstonePathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQDBees(on root: SCNNode) {
        if root.childNode(withName: "htAQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagstonePathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQDDew(on root: SCNNode) {
        if root.childNode(withName: "htAQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagstonePathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagstonePathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagstonePathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQDStone(on root: SCNNode) {
        if root.childNode(withName: "htAQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagstonePathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagstonePathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagstonePathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQDBase(on root: SCNNode) {
        if root.childNode(withName: "htAQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagstonePathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagstonePathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagstonePathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
