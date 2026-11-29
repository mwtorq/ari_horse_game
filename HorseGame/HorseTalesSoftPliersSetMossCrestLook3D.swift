import SceneKit
import UIKit

/// Soft HT SoftPliersSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPliersSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWMBlooms(on: root)
        addCWMStems(on: root)
        addCWMLeaves(on: root)
        addCWMBees(on: root)
        addCWMDew(on: root)
        addCWMGrass(on: root)
        addCWMButterfly(on: root)
        addCWMStone(on: root)
        addCWMSoil(on: root)
        addCWMCloth(on: root)
        addCWMBase(on: root)
        addCWMShadow(on: root)
        polishSoftPliersSetMossCrestMaterials(on: root)
    }

    private static func addCWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPliersSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWMStems(on root: SCNNode) {
        if root.childNode(withName: "htCWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPliersSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPliersSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWMBees(on root: SCNNode) {
        if root.childNode(withName: "htCWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPliersSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWMDew(on root: SCNNode) {
        if root.childNode(withName: "htCWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPliersSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPliersSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPliersSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWMStone(on root: SCNNode) {
        if root.childNode(withName: "htCWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPliersSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPliersSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPliersSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWMBase(on root: SCNNode) {
        if root.childNode(withName: "htCWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPliersSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPliersSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPliersSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
