import SceneKit
import UIKit

/// Soft HT SoftTorchCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTorchCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJZBlooms(on: root)
        addEJZStems(on: root)
        addEJZLeaves(on: root)
        addEJZBees(on: root)
        addEJZDew(on: root)
        addEJZGrass(on: root)
        addEJZButterfly(on: root)
        addEJZStone(on: root)
        addEJZSoil(on: root)
        addEJZCloth(on: root)
        addEJZBase(on: root)
        addEJZShadow(on: root)
        polishSoftTorchCoverMossCrestMaterials(on: root)
    }

    private static func addEJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTorchCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJZStems(on root: SCNNode) {
        if root.childNode(withName: "htEJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTorchCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTorchCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJZBees(on root: SCNNode) {
        if root.childNode(withName: "htEJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTorchCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJZDew(on root: SCNNode) {
        if root.childNode(withName: "htEJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTorchCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTorchCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTorchCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJZStone(on root: SCNNode) {
        if root.childNode(withName: "htEJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTorchCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTorchCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTorchCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJZBase(on root: SCNNode) {
        if root.childNode(withName: "htEJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTorchCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTorchCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTorchCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
