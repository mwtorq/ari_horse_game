import SceneKit
import UIKit

/// Soft HT SoftSashSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISXBlooms(on: root)
        addISXStems(on: root)
        addISXLeaves(on: root)
        addISXBees(on: root)
        addISXDew(on: root)
        addISXGrass(on: root)
        addISXButterfly(on: root)
        addISXStone(on: root)
        addISXSoil(on: root)
        addISXCloth(on: root)
        addISXBase(on: root)
        addISXShadow(on: root)
        polishSoftSashSprayMossCrestMaterials(on: root)
    }

    private static func addISXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISXStems(on root: SCNNode) {
        if root.childNode(withName: "htISXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISXBees(on root: SCNNode) {
        if root.childNode(withName: "htISXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISXDew(on root: SCNNode) {
        if root.childNode(withName: "htISXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISXGrass(on root: SCNNode) {
        if root.childNode(withName: "htISXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISXStone(on root: SCNNode) {
        if root.childNode(withName: "htISXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISXSoil(on root: SCNNode) {
        if root.childNode(withName: "htISXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISXCloth(on root: SCNNode) {
        if root.childNode(withName: "htISXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISXBase(on root: SCNNode) {
        if root.childNode(withName: "htISXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISXShadow(on root: SCNNode) {
        if root.childNode(withName: "htISXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
