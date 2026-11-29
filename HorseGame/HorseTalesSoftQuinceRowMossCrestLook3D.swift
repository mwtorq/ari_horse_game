import SceneKit
import UIKit

/// Soft HT SoftQuinceRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuinceRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKDBlooms(on: root)
        addAKDStems(on: root)
        addAKDLeaves(on: root)
        addAKDBees(on: root)
        addAKDDew(on: root)
        addAKDGrass(on: root)
        addAKDButterfly(on: root)
        addAKDStone(on: root)
        addAKDSoil(on: root)
        addAKDCloth(on: root)
        addAKDBase(on: root)
        addAKDShadow(on: root)
        polishSoftQuinceRowMossCrestMaterials(on: root)
    }

    private static func addAKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuinceRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKDStems(on root: SCNNode) {
        if root.childNode(withName: "htAKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuinceRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuinceRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKDBees(on root: SCNNode) {
        if root.childNode(withName: "htAKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuinceRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKDDew(on root: SCNNode) {
        if root.childNode(withName: "htAKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuinceRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuinceRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuinceRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKDStone(on root: SCNNode) {
        if root.childNode(withName: "htAKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuinceRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuinceRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuinceRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKDBase(on root: SCNNode) {
        if root.childNode(withName: "htAKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuinceRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuinceRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuinceRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
