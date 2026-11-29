import SceneKit
import UIKit

/// Soft HT SoftTIGTorchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTIGTorchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIBBlooms(on: root)
        addEIBStems(on: root)
        addEIBLeaves(on: root)
        addEIBBees(on: root)
        addEIBDew(on: root)
        addEIBGrass(on: root)
        addEIBButterfly(on: root)
        addEIBStone(on: root)
        addEIBSoil(on: root)
        addEIBCloth(on: root)
        addEIBBase(on: root)
        addEIBShadow(on: root)
        polishSoftTIGTorchMossCrestMaterials(on: root)
    }

    private static func addEIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTIGTorchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIBStems(on root: SCNNode) {
        if root.childNode(withName: "htEIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTIGTorchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTIGTorchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIBBees(on root: SCNNode) {
        if root.childNode(withName: "htEIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTIGTorchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIBDew(on root: SCNNode) {
        if root.childNode(withName: "htEIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTIGTorchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTIGTorchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTIGTorchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIBStone(on root: SCNNode) {
        if root.childNode(withName: "htEIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTIGTorchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTIGTorchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTIGTorchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIBBase(on root: SCNNode) {
        if root.childNode(withName: "htEIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTIGTorchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTIGTorchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTIGTorchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
