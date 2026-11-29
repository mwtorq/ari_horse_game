import SceneKit
import UIKit

/// Soft HT SoftSiliconeGreaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSiliconeGreaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSXBlooms(on: root)
        addCSXStems(on: root)
        addCSXLeaves(on: root)
        addCSXBees(on: root)
        addCSXDew(on: root)
        addCSXGrass(on: root)
        addCSXButterfly(on: root)
        addCSXStone(on: root)
        addCSXSoil(on: root)
        addCSXCloth(on: root)
        addCSXBase(on: root)
        addCSXShadow(on: root)
        polishSoftSiliconeGreaseMossCrestMaterials(on: root)
    }

    private static func addCSXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSiliconeGreaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSXStems(on root: SCNNode) {
        if root.childNode(withName: "htCSXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSiliconeGreaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSiliconeGreaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSXBees(on root: SCNNode) {
        if root.childNode(withName: "htCSXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSiliconeGreaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSXDew(on root: SCNNode) {
        if root.childNode(withName: "htCSXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSiliconeGreaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSiliconeGreaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSiliconeGreaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSXStone(on root: SCNNode) {
        if root.childNode(withName: "htCSXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSiliconeGreaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSiliconeGreaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSiliconeGreaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSXBase(on root: SCNNode) {
        if root.childNode(withName: "htCSXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSiliconeGreaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSiliconeGreaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSiliconeGreaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
