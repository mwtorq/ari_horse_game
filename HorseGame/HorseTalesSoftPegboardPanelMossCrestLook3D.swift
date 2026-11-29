import SceneKit
import UIKit

/// Soft HT SoftPegboardPanelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPegboardPanelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYLBlooms(on: root)
        addCYLStems(on: root)
        addCYLLeaves(on: root)
        addCYLBees(on: root)
        addCYLDew(on: root)
        addCYLGrass(on: root)
        addCYLButterfly(on: root)
        addCYLStone(on: root)
        addCYLSoil(on: root)
        addCYLCloth(on: root)
        addCYLBase(on: root)
        addCYLShadow(on: root)
        polishSoftPegboardPanelMossCrestMaterials(on: root)
    }

    private static func addCYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPegboardPanelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYLStems(on root: SCNNode) {
        if root.childNode(withName: "htCYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPegboardPanelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPegboardPanelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYLBees(on root: SCNNode) {
        if root.childNode(withName: "htCYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPegboardPanelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYLDew(on root: SCNNode) {
        if root.childNode(withName: "htCYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPegboardPanelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPegboardPanelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPegboardPanelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYLStone(on root: SCNNode) {
        if root.childNode(withName: "htCYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPegboardPanelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPegboardPanelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPegboardPanelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYLBase(on root: SCNNode) {
        if root.childNode(withName: "htCYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPegboardPanelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPegboardPanelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPegboardPanelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
