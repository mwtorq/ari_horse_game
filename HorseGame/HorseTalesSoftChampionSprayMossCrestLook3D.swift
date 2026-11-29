import SceneKit
import UIKit

/// Soft HT SoftChampionSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBMBlooms(on: root)
        addJBMStems(on: root)
        addJBMLeaves(on: root)
        addJBMBees(on: root)
        addJBMDew(on: root)
        addJBMGrass(on: root)
        addJBMButterfly(on: root)
        addJBMStone(on: root)
        addJBMSoil(on: root)
        addJBMCloth(on: root)
        addJBMBase(on: root)
        addJBMShadow(on: root)
        polishSoftChampionSprayMossCrestMaterials(on: root)
    }

    private static func addJBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBMStems(on root: SCNNode) {
        if root.childNode(withName: "htJBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBMBees(on root: SCNNode) {
        if root.childNode(withName: "htJBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBMDew(on root: SCNNode) {
        if root.childNode(withName: "htJBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBMStone(on root: SCNNode) {
        if root.childNode(withName: "htJBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBMBase(on root: SCNNode) {
        if root.childNode(withName: "htJBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
