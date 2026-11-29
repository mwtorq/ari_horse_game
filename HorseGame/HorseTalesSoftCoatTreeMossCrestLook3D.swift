import SceneKit
import UIKit

/// Soft HT SoftCoatTreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoatTreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEADBlooms(on: root)
        addEADStems(on: root)
        addEADLeaves(on: root)
        addEADBees(on: root)
        addEADDew(on: root)
        addEADGrass(on: root)
        addEADButterfly(on: root)
        addEADStone(on: root)
        addEADSoil(on: root)
        addEADCloth(on: root)
        addEADBase(on: root)
        addEADShadow(on: root)
        polishSoftCoatTreeMossCrestMaterials(on: root)
    }

    private static func addEADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoatTreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEADStems(on root: SCNNode) {
        if root.childNode(withName: "htEADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoatTreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoatTreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEADBees(on root: SCNNode) {
        if root.childNode(withName: "htEADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoatTreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEADDew(on root: SCNNode) {
        if root.childNode(withName: "htEADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoatTreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEADGrass(on root: SCNNode) {
        if root.childNode(withName: "htEADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoatTreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoatTreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEADStone(on root: SCNNode) {
        if root.childNode(withName: "htEADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoatTreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEADSoil(on root: SCNNode) {
        if root.childNode(withName: "htEADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoatTreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEADCloth(on root: SCNNode) {
        if root.childNode(withName: "htEADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoatTreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEADBase(on root: SCNNode) {
        if root.childNode(withName: "htEADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoatTreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEADShadow(on root: SCNNode) {
        if root.childNode(withName: "htEADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEADShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoatTreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoatTreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
