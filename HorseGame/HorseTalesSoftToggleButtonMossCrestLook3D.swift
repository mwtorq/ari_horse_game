import SceneKit
import UIKit

/// Soft HT SoftToggleButtonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToggleButtonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPHBlooms(on: root)
        addCPHStems(on: root)
        addCPHLeaves(on: root)
        addCPHBees(on: root)
        addCPHDew(on: root)
        addCPHGrass(on: root)
        addCPHButterfly(on: root)
        addCPHStone(on: root)
        addCPHSoil(on: root)
        addCPHCloth(on: root)
        addCPHBase(on: root)
        addCPHShadow(on: root)
        polishSoftToggleButtonMossCrestMaterials(on: root)
    }

    private static func addCPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softToggleButtonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPHStems(on root: SCNNode) {
        if root.childNode(withName: "htCPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softToggleButtonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softToggleButtonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPHBees(on root: SCNNode) {
        if root.childNode(withName: "htCPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softToggleButtonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPHDew(on root: SCNNode) {
        if root.childNode(withName: "htCPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softToggleButtonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softToggleButtonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softToggleButtonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPHStone(on root: SCNNode) {
        if root.childNode(withName: "htCPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softToggleButtonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToggleButtonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToggleButtonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPHBase(on root: SCNNode) {
        if root.childNode(withName: "htCPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToggleButtonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToggleButtonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToggleButtonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
