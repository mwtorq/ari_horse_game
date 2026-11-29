import SceneKit
import UIKit

/// Soft HT SoftToggleClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToggleClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUXBlooms(on: root)
        addCUXStems(on: root)
        addCUXLeaves(on: root)
        addCUXBees(on: root)
        addCUXDew(on: root)
        addCUXGrass(on: root)
        addCUXButterfly(on: root)
        addCUXStone(on: root)
        addCUXSoil(on: root)
        addCUXCloth(on: root)
        addCUXBase(on: root)
        addCUXShadow(on: root)
        polishSoftToggleClampMossCrestMaterials(on: root)
    }

    private static func addCUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softToggleClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUXStems(on root: SCNNode) {
        if root.childNode(withName: "htCUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softToggleClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softToggleClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUXBees(on root: SCNNode) {
        if root.childNode(withName: "htCUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softToggleClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUXDew(on root: SCNNode) {
        if root.childNode(withName: "htCUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softToggleClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softToggleClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softToggleClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUXStone(on root: SCNNode) {
        if root.childNode(withName: "htCUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softToggleClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToggleClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToggleClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUXBase(on root: SCNNode) {
        if root.childNode(withName: "htCUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToggleClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToggleClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToggleClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
