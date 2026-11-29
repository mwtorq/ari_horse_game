import SceneKit
import UIKit

/// Soft HT SoftNumberCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINDBlooms(on: root)
        addINDStems(on: root)
        addINDLeaves(on: root)
        addINDBees(on: root)
        addINDDew(on: root)
        addINDGrass(on: root)
        addINDButterfly(on: root)
        addINDStone(on: root)
        addINDSoil(on: root)
        addINDCloth(on: root)
        addINDBase(on: root)
        addINDShadow(on: root)
        polishSoftNumberCaseBarnMossCrestMaterials(on: root)
    }

    private static func addINDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINDStems(on root: SCNNode) {
        if root.childNode(withName: "htINDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINDBees(on root: SCNNode) {
        if root.childNode(withName: "htINDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINDDew(on root: SCNNode) {
        if root.childNode(withName: "htINDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINDGrass(on root: SCNNode) {
        if root.childNode(withName: "htINDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINDStone(on root: SCNNode) {
        if root.childNode(withName: "htINDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINDSoil(on root: SCNNode) {
        if root.childNode(withName: "htINDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINDCloth(on root: SCNNode) {
        if root.childNode(withName: "htINDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINDBase(on root: SCNNode) {
        if root.childNode(withName: "htINDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINDShadow(on root: SCNNode) {
        if root.childNode(withName: "htINDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
