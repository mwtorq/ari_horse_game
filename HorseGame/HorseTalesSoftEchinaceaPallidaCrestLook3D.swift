import SceneKit
import UIKit

/// Soft HT SoftEchinaceaPallidaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchinaceaPallidaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEpaBlooms(on: root)
        addEpaStems(on: root)
        addEpaLeaves(on: root)
        addEpaBees(on: root)
        addEpaDew(on: root)
        addEpaGrass(on: root)
        addEpaButterfly(on: root)
        addEpaStone(on: root)
        addEpaSoil(on: root)
        addEpaCloth(on: root)
        addEpaBase(on: root)
        addEpaShadow(on: root)
        polishSoftEchinaceaPallidaCrestMaterials(on: root)
    }

    private static func addEpaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEpaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchinaceaPallidaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEpaStems(on root: SCNNode) {
        if root.childNode(withName: "htEpaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchinaceaPallidaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEpaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEpaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchinaceaPallidaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEpaBees(on root: SCNNode) {
        if root.childNode(withName: "htEpaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchinaceaPallidaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEpaDew(on root: SCNNode) {
        if root.childNode(withName: "htEpaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchinaceaPallidaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEpaGrass(on root: SCNNode) {
        if root.childNode(withName: "htEpaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchinaceaPallidaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEpaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEpaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchinaceaPallidaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEpaStone(on root: SCNNode) {
        if root.childNode(withName: "htEpaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchinaceaPallidaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEpaSoil(on root: SCNNode) {
        if root.childNode(withName: "htEpaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEchinaceaPallidaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEpaCloth(on root: SCNNode) {
        if root.childNode(withName: "htEpaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEchinaceaPallidaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEpaBase(on root: SCNNode) {
        if root.childNode(withName: "htEpaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEchinaceaPallidaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEpaShadow(on root: SCNNode) {
        if root.childNode(withName: "htEpaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEpaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEchinaceaPallidaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchinaceaPallidaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
