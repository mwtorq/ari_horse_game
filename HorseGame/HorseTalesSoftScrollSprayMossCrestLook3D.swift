import SceneKit
import UIKit

/// Soft HT SoftScrollSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIWBlooms(on: root)
        addJIWStems(on: root)
        addJIWLeaves(on: root)
        addJIWBees(on: root)
        addJIWDew(on: root)
        addJIWGrass(on: root)
        addJIWButterfly(on: root)
        addJIWStone(on: root)
        addJIWSoil(on: root)
        addJIWCloth(on: root)
        addJIWBase(on: root)
        addJIWShadow(on: root)
        polishSoftScrollSprayMossCrestMaterials(on: root)
    }

    private static func addJIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIWStems(on root: SCNNode) {
        if root.childNode(withName: "htJIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIWBees(on root: SCNNode) {
        if root.childNode(withName: "htJIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIWDew(on root: SCNNode) {
        if root.childNode(withName: "htJIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIWStone(on root: SCNNode) {
        if root.childNode(withName: "htJIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIWBase(on root: SCNNode) {
        if root.childNode(withName: "htJIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
