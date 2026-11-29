import SceneKit
import UIKit

/// Soft HT SoftStarterPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarterPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFDBlooms(on: root)
        addEFDStems(on: root)
        addEFDLeaves(on: root)
        addEFDBees(on: root)
        addEFDDew(on: root)
        addEFDGrass(on: root)
        addEFDButterfly(on: root)
        addEFDStone(on: root)
        addEFDSoil(on: root)
        addEFDCloth(on: root)
        addEFDBase(on: root)
        addEFDShadow(on: root)
        polishSoftStarterPunchMossCrestMaterials(on: root)
    }

    private static func addEFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarterPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFDStems(on root: SCNNode) {
        if root.childNode(withName: "htEFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarterPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarterPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFDBees(on root: SCNNode) {
        if root.childNode(withName: "htEFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarterPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFDDew(on root: SCNNode) {
        if root.childNode(withName: "htEFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarterPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarterPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarterPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFDStone(on root: SCNNode) {
        if root.childNode(withName: "htEFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarterPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarterPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarterPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFDBase(on root: SCNNode) {
        if root.childNode(withName: "htEFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarterPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarterPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarterPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
