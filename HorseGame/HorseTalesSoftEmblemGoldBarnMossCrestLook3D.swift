import SceneKit
import UIKit

/// Soft HT SoftEmblemGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTOBlooms(on: root)
        addJTOStems(on: root)
        addJTOLeaves(on: root)
        addJTOBees(on: root)
        addJTODew(on: root)
        addJTOGrass(on: root)
        addJTOButterfly(on: root)
        addJTOStone(on: root)
        addJTOSoil(on: root)
        addJTOCloth(on: root)
        addJTOBase(on: root)
        addJTOShadow(on: root)
        polishSoftEmblemGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJTOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTOStems(on root: SCNNode) {
        if root.childNode(withName: "htJTOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTOBees(on root: SCNNode) {
        if root.childNode(withName: "htJTOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTODew(on root: SCNNode) {
        if root.childNode(withName: "htJTODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTOStone(on root: SCNNode) {
        if root.childNode(withName: "htJTOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTOBase(on root: SCNNode) {
        if root.childNode(withName: "htJTOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
