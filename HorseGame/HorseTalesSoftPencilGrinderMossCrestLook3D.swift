import SceneKit
import UIKit

/// Soft HT SoftPencilGrinderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPencilGrinderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKXBlooms(on: root)
        addEKXStems(on: root)
        addEKXLeaves(on: root)
        addEKXBees(on: root)
        addEKXDew(on: root)
        addEKXGrass(on: root)
        addEKXButterfly(on: root)
        addEKXStone(on: root)
        addEKXSoil(on: root)
        addEKXCloth(on: root)
        addEKXBase(on: root)
        addEKXShadow(on: root)
        polishSoftPencilGrinderMossCrestMaterials(on: root)
    }

    private static func addEKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPencilGrinderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKXStems(on root: SCNNode) {
        if root.childNode(withName: "htEKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPencilGrinderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPencilGrinderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKXBees(on root: SCNNode) {
        if root.childNode(withName: "htEKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPencilGrinderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKXDew(on root: SCNNode) {
        if root.childNode(withName: "htEKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPencilGrinderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPencilGrinderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPencilGrinderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKXStone(on root: SCNNode) {
        if root.childNode(withName: "htEKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPencilGrinderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPencilGrinderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPencilGrinderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKXBase(on root: SCNNode) {
        if root.childNode(withName: "htEKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPencilGrinderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPencilGrinderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPencilGrinderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
