import SceneKit
import UIKit

/// Soft HT SoftFlax accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlaxLook3D {

    static func applyAll(on root: SCNNode) {
        addSfxBlooms(on: root)
        addSfxStems(on: root)
        addSfxLeaves(on: root)
        addSfxBees(on: root)
        addSfxDew(on: root)
        addSfxGrass(on: root)
        addSfxButterfly(on: root)
        addSfxStone(on: root)
        addSfxSoil(on: root)
        addSfxCloth(on: root)
        addSfxBase(on: root)
        addSfxShadow(on: root)
        polishSoftFlaxMaterials(on: root)
    }

    private static func addSfxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlaxBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfxStems(on root: SCNNode) {
        if root.childNode(withName: "htSfxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlaxStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlaxLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfxBees(on root: SCNNode) {
        if root.childNode(withName: "htSfxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlaxBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfxDew(on root: SCNNode) {
        if root.childNode(withName: "htSfxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlaxDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlaxGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlaxButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfxStone(on root: SCNNode) {
        if root.childNode(withName: "htSfxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlaxStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlaxSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlaxCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfxBase(on root: SCNNode) {
        if root.childNode(withName: "htSfxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlaxBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlaxShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlaxMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
