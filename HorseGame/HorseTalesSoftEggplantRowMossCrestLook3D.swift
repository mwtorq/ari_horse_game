import SceneKit
import UIKit

/// Soft HT SoftEggplantRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggplantRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJIBlooms(on: root)
        addAJIStems(on: root)
        addAJILeaves(on: root)
        addAJIBees(on: root)
        addAJIDew(on: root)
        addAJIGrass(on: root)
        addAJIButterfly(on: root)
        addAJIStone(on: root)
        addAJISoil(on: root)
        addAJICloth(on: root)
        addAJIBase(on: root)
        addAJIShadow(on: root)
        polishSoftEggplantRowMossCrestMaterials(on: root)
    }

    private static func addAJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggplantRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJIStems(on root: SCNNode) {
        if root.childNode(withName: "htAJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggplantRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggplantRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJIBees(on root: SCNNode) {
        if root.childNode(withName: "htAJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggplantRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJIDew(on root: SCNNode) {
        if root.childNode(withName: "htAJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggplantRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggplantRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggplantRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJIStone(on root: SCNNode) {
        if root.childNode(withName: "htAJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggplantRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJISoil(on root: SCNNode) {
        if root.childNode(withName: "htAJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggplantRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJICloth(on root: SCNNode) {
        if root.childNode(withName: "htAJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggplantRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJIBase(on root: SCNNode) {
        if root.childNode(withName: "htAJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggplantRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggplantRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggplantRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
