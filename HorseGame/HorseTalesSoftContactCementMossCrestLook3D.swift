import SceneKit
import UIKit

/// Soft HT SoftContactCementMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftContactCementMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFXBlooms(on: root)
        addDFXStems(on: root)
        addDFXLeaves(on: root)
        addDFXBees(on: root)
        addDFXDew(on: root)
        addDFXGrass(on: root)
        addDFXButterfly(on: root)
        addDFXStone(on: root)
        addDFXSoil(on: root)
        addDFXCloth(on: root)
        addDFXBase(on: root)
        addDFXShadow(on: root)
        polishSoftContactCementMossCrestMaterials(on: root)
    }

    private static func addDFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softContactCementMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFXStems(on root: SCNNode) {
        if root.childNode(withName: "htDFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softContactCementMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softContactCementMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFXBees(on root: SCNNode) {
        if root.childNode(withName: "htDFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softContactCementMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFXDew(on root: SCNNode) {
        if root.childNode(withName: "htDFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softContactCementMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softContactCementMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softContactCementMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFXStone(on root: SCNNode) {
        if root.childNode(withName: "htDFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softContactCementMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softContactCementMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softContactCementMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFXBase(on root: SCNNode) {
        if root.childNode(withName: "htDFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softContactCementMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softContactCementMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftContactCementMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
