import SceneKit
import UIKit

/// Soft HT SoftPEMFTBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPEMFTBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGICBlooms(on: root)
        addGICStems(on: root)
        addGICLeaves(on: root)
        addGICBees(on: root)
        addGICDew(on: root)
        addGICGrass(on: root)
        addGICButterfly(on: root)
        addGICStone(on: root)
        addGICSoil(on: root)
        addGICCloth(on: root)
        addGICBase(on: root)
        addGICShadow(on: root)
        polishSoftPEMFTBarnMossCrestMaterials(on: root)
    }

    private static func addGICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPEMFTBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGICStems(on root: SCNNode) {
        if root.childNode(withName: "htGICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPEMFTBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPEMFTBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGICBees(on root: SCNNode) {
        if root.childNode(withName: "htGICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPEMFTBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGICDew(on root: SCNNode) {
        if root.childNode(withName: "htGICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPEMFTBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGICGrass(on root: SCNNode) {
        if root.childNode(withName: "htGICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPEMFTBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPEMFTBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGICStone(on root: SCNNode) {
        if root.childNode(withName: "htGICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPEMFTBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGICSoil(on root: SCNNode) {
        if root.childNode(withName: "htGICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPEMFTBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGICCloth(on root: SCNNode) {
        if root.childNode(withName: "htGICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPEMFTBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGICBase(on root: SCNNode) {
        if root.childNode(withName: "htGICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPEMFTBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGICShadow(on root: SCNNode) {
        if root.childNode(withName: "htGICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGICShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPEMFTBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPEMFTBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
