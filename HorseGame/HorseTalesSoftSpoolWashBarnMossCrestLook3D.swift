import SceneKit
import UIKit

/// Soft HT SoftSpoolWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBSBlooms(on: root)
        addKBSStems(on: root)
        addKBSLeaves(on: root)
        addKBSBees(on: root)
        addKBSDew(on: root)
        addKBSGrass(on: root)
        addKBSButterfly(on: root)
        addKBSStone(on: root)
        addKBSSoil(on: root)
        addKBSCloth(on: root)
        addKBSBase(on: root)
        addKBSShadow(on: root)
        polishSoftSpoolWashBarnMossCrestMaterials(on: root)
    }

    private static func addKBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBSStems(on root: SCNNode) {
        if root.childNode(withName: "htKBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBSBees(on root: SCNNode) {
        if root.childNode(withName: "htKBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBSDew(on root: SCNNode) {
        if root.childNode(withName: "htKBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBSStone(on root: SCNNode) {
        if root.childNode(withName: "htKBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBSBase(on root: SCNNode) {
        if root.childNode(withName: "htKBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
