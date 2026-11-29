import SceneKit
import UIKit

/// Soft HT SoftGoosePenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoosePenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASBBlooms(on: root)
        addASBStems(on: root)
        addASBLeaves(on: root)
        addASBBees(on: root)
        addASBDew(on: root)
        addASBGrass(on: root)
        addASBButterfly(on: root)
        addASBStone(on: root)
        addASBSoil(on: root)
        addASBCloth(on: root)
        addASBBase(on: root)
        addASBShadow(on: root)
        polishSoftGoosePenMossCrestMaterials(on: root)
    }

    private static func addASBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoosePenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASBStems(on root: SCNNode) {
        if root.childNode(withName: "htASBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoosePenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoosePenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASBBees(on root: SCNNode) {
        if root.childNode(withName: "htASBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoosePenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASBDew(on root: SCNNode) {
        if root.childNode(withName: "htASBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoosePenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASBGrass(on root: SCNNode) {
        if root.childNode(withName: "htASBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoosePenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoosePenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASBStone(on root: SCNNode) {
        if root.childNode(withName: "htASBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoosePenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASBSoil(on root: SCNNode) {
        if root.childNode(withName: "htASBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGoosePenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASBCloth(on root: SCNNode) {
        if root.childNode(withName: "htASBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGoosePenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASBBase(on root: SCNNode) {
        if root.childNode(withName: "htASBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGoosePenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASBShadow(on root: SCNNode) {
        if root.childNode(withName: "htASBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGoosePenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoosePenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
