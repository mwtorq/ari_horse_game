import SceneKit
import UIKit

/// Soft HT SoftRambutanRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRambutanRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMSBlooms(on: root)
        addAMSStems(on: root)
        addAMSLeaves(on: root)
        addAMSBees(on: root)
        addAMSDew(on: root)
        addAMSGrass(on: root)
        addAMSButterfly(on: root)
        addAMSStone(on: root)
        addAMSSoil(on: root)
        addAMSCloth(on: root)
        addAMSBase(on: root)
        addAMSShadow(on: root)
        polishSoftRambutanRowMossCrestMaterials(on: root)
    }

    private static func addAMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRambutanRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMSStems(on root: SCNNode) {
        if root.childNode(withName: "htAMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRambutanRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRambutanRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMSBees(on root: SCNNode) {
        if root.childNode(withName: "htAMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRambutanRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMSDew(on root: SCNNode) {
        if root.childNode(withName: "htAMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRambutanRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRambutanRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRambutanRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMSStone(on root: SCNNode) {
        if root.childNode(withName: "htAMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRambutanRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRambutanRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRambutanRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMSBase(on root: SCNNode) {
        if root.childNode(withName: "htAMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRambutanRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRambutanRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRambutanRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
