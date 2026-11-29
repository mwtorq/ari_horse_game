import SceneKit
import UIKit

/// Soft HT SoftLidGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZSBlooms(on: root)
        addJZSStems(on: root)
        addJZSLeaves(on: root)
        addJZSBees(on: root)
        addJZSDew(on: root)
        addJZSGrass(on: root)
        addJZSButterfly(on: root)
        addJZSStone(on: root)
        addJZSSoil(on: root)
        addJZSCloth(on: root)
        addJZSBase(on: root)
        addJZSShadow(on: root)
        polishSoftLidGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZSStems(on root: SCNNode) {
        if root.childNode(withName: "htJZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZSBees(on root: SCNNode) {
        if root.childNode(withName: "htJZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZSDew(on root: SCNNode) {
        if root.childNode(withName: "htJZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZSStone(on root: SCNNode) {
        if root.childNode(withName: "htJZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZSBase(on root: SCNNode) {
        if root.childNode(withName: "htJZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
