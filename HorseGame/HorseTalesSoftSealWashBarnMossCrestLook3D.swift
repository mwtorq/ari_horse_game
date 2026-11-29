import SceneKit
import UIKit

/// Soft HT SoftSealWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKMBlooms(on: root)
        addJKMStems(on: root)
        addJKMLeaves(on: root)
        addJKMBees(on: root)
        addJKMDew(on: root)
        addJKMGrass(on: root)
        addJKMButterfly(on: root)
        addJKMStone(on: root)
        addJKMSoil(on: root)
        addJKMCloth(on: root)
        addJKMBase(on: root)
        addJKMShadow(on: root)
        polishSoftSealWashBarnMossCrestMaterials(on: root)
    }

    private static func addJKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKMStems(on root: SCNNode) {
        if root.childNode(withName: "htJKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKMBees(on root: SCNNode) {
        if root.childNode(withName: "htJKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKMDew(on root: SCNNode) {
        if root.childNode(withName: "htJKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKMStone(on root: SCNNode) {
        if root.childNode(withName: "htJKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKMBase(on root: SCNNode) {
        if root.childNode(withName: "htJKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
