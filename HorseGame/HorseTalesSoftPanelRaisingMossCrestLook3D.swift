import SceneKit
import UIKit

/// Soft HT SoftPanelRaisingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPanelRaisingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEXBlooms(on: root)
        addDEXStems(on: root)
        addDEXLeaves(on: root)
        addDEXBees(on: root)
        addDEXDew(on: root)
        addDEXGrass(on: root)
        addDEXButterfly(on: root)
        addDEXStone(on: root)
        addDEXSoil(on: root)
        addDEXCloth(on: root)
        addDEXBase(on: root)
        addDEXShadow(on: root)
        polishSoftPanelRaisingMossCrestMaterials(on: root)
    }

    private static func addDEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPanelRaisingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEXStems(on root: SCNNode) {
        if root.childNode(withName: "htDEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPanelRaisingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPanelRaisingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEXBees(on root: SCNNode) {
        if root.childNode(withName: "htDEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPanelRaisingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEXDew(on root: SCNNode) {
        if root.childNode(withName: "htDEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPanelRaisingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPanelRaisingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPanelRaisingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEXStone(on root: SCNNode) {
        if root.childNode(withName: "htDEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPanelRaisingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPanelRaisingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPanelRaisingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEXBase(on root: SCNNode) {
        if root.childNode(withName: "htDEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPanelRaisingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPanelRaisingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPanelRaisingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
