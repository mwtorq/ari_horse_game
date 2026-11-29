import SceneKit
import UIKit

/// Soft HT SoftSealPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKWBlooms(on: root)
        addJKWStems(on: root)
        addJKWLeaves(on: root)
        addJKWBees(on: root)
        addJKWDew(on: root)
        addJKWGrass(on: root)
        addJKWButterfly(on: root)
        addJKWStone(on: root)
        addJKWSoil(on: root)
        addJKWCloth(on: root)
        addJKWBase(on: root)
        addJKWShadow(on: root)
        polishSoftSealPinBarnMossCrestMaterials(on: root)
    }

    private static func addJKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKWStems(on root: SCNNode) {
        if root.childNode(withName: "htJKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKWBees(on root: SCNNode) {
        if root.childNode(withName: "htJKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKWDew(on root: SCNNode) {
        if root.childNode(withName: "htJKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKWStone(on root: SCNNode) {
        if root.childNode(withName: "htJKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKWBase(on root: SCNNode) {
        if root.childNode(withName: "htJKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
