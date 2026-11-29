import SceneKit
import UIKit

/// Soft HT SoftBannerBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITSBlooms(on: root)
        addITSStems(on: root)
        addITSLeaves(on: root)
        addITSBees(on: root)
        addITSDew(on: root)
        addITSGrass(on: root)
        addITSButterfly(on: root)
        addITSStone(on: root)
        addITSSoil(on: root)
        addITSCloth(on: root)
        addITSBase(on: root)
        addITSShadow(on: root)
        polishSoftBannerBlueBarnMossCrestMaterials(on: root)
    }

    private static func addITSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITSStems(on root: SCNNode) {
        if root.childNode(withName: "htITSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITSBees(on root: SCNNode) {
        if root.childNode(withName: "htITSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITSDew(on root: SCNNode) {
        if root.childNode(withName: "htITSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITSGrass(on root: SCNNode) {
        if root.childNode(withName: "htITSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITSStone(on root: SCNNode) {
        if root.childNode(withName: "htITSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITSSoil(on root: SCNNode) {
        if root.childNode(withName: "htITSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITSCloth(on root: SCNNode) {
        if root.childNode(withName: "htITSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITSBase(on root: SCNNode) {
        if root.childNode(withName: "htITSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITSShadow(on root: SCNNode) {
        if root.childNode(withName: "htITSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
