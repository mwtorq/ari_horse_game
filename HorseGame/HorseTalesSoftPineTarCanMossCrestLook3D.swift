import SceneKit
import UIKit

/// Soft HT SoftPineTarCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineTarCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJBBlooms(on: root)
        addCJBStems(on: root)
        addCJBLeaves(on: root)
        addCJBBees(on: root)
        addCJBDew(on: root)
        addCJBGrass(on: root)
        addCJBButterfly(on: root)
        addCJBStone(on: root)
        addCJBSoil(on: root)
        addCJBCloth(on: root)
        addCJBBase(on: root)
        addCJBShadow(on: root)
        polishSoftPineTarCanMossCrestMaterials(on: root)
    }

    private static func addCJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineTarCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJBStems(on root: SCNNode) {
        if root.childNode(withName: "htCJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineTarCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineTarCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJBBees(on root: SCNNode) {
        if root.childNode(withName: "htCJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineTarCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJBDew(on root: SCNNode) {
        if root.childNode(withName: "htCJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineTarCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineTarCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineTarCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJBStone(on root: SCNNode) {
        if root.childNode(withName: "htCJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineTarCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPineTarCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPineTarCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJBBase(on root: SCNNode) {
        if root.childNode(withName: "htCJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPineTarCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPineTarCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPineTarCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
