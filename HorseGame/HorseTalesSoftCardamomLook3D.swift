import SceneKit
import UIKit

/// Soft HT SoftCardamom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardamomLook3D {

    static func applyAll(on root: SCNNode) {
        addCdmBlooms(on: root)
        addCdmStems(on: root)
        addCdmLeaves(on: root)
        addCdmBees(on: root)
        addCdmDew(on: root)
        addCdmGrass(on: root)
        addCdmButterfly(on: root)
        addCdmStone(on: root)
        addCdmSoil(on: root)
        addCdmCloth(on: root)
        addCdmBase(on: root)
        addCdmShadow(on: root)
        polishSoftCardamomMaterials(on: root)
    }

    private static func addCdmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCdmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardamomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdmStems(on root: SCNNode) {
        if root.childNode(withName: "htCdmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardamomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCdmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardamomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCdmBees(on root: SCNNode) {
        if root.childNode(withName: "htCdmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardamomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdmDew(on root: SCNNode) {
        if root.childNode(withName: "htCdmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardamomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCdmGrass(on root: SCNNode) {
        if root.childNode(withName: "htCdmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardamomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCdmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCdmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardamomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdmStone(on root: SCNNode) {
        if root.childNode(withName: "htCdmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardamomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdmSoil(on root: SCNNode) {
        if root.childNode(withName: "htCdmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardamomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdmCloth(on root: SCNNode) {
        if root.childNode(withName: "htCdmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardamomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdmBase(on root: SCNNode) {
        if root.childNode(withName: "htCdmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardamomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdmShadow(on root: SCNNode) {
        if root.childNode(withName: "htCdmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardamomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardamomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
