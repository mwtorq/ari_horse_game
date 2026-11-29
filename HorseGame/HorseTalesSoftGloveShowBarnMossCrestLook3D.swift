import SceneKit
import UIKit

/// Soft HT SoftGloveShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDSBlooms(on: root)
        addIDSStems(on: root)
        addIDSLeaves(on: root)
        addIDSBees(on: root)
        addIDSDew(on: root)
        addIDSGrass(on: root)
        addIDSButterfly(on: root)
        addIDSStone(on: root)
        addIDSSoil(on: root)
        addIDSCloth(on: root)
        addIDSBase(on: root)
        addIDSShadow(on: root)
        polishSoftGloveShowBarnMossCrestMaterials(on: root)
    }

    private static func addIDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDSStems(on root: SCNNode) {
        if root.childNode(withName: "htIDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDSBees(on root: SCNNode) {
        if root.childNode(withName: "htIDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDSDew(on root: SCNNode) {
        if root.childNode(withName: "htIDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDSStone(on root: SCNNode) {
        if root.childNode(withName: "htIDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDSBase(on root: SCNNode) {
        if root.childNode(withName: "htIDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
