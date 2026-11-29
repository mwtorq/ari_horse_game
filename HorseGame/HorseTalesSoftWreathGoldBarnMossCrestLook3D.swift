import SceneKit
import UIKit

/// Soft HT SoftWreathGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEUBlooms(on: root)
        addJEUStems(on: root)
        addJEULeaves(on: root)
        addJEUBees(on: root)
        addJEUDew(on: root)
        addJEUGrass(on: root)
        addJEUButterfly(on: root)
        addJEUStone(on: root)
        addJEUSoil(on: root)
        addJEUCloth(on: root)
        addJEUBase(on: root)
        addJEUShadow(on: root)
        polishSoftWreathGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEUStems(on root: SCNNode) {
        if root.childNode(withName: "htJEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEUBees(on root: SCNNode) {
        if root.childNode(withName: "htJEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEUDew(on root: SCNNode) {
        if root.childNode(withName: "htJEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEUStone(on root: SCNNode) {
        if root.childNode(withName: "htJEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEUBase(on root: SCNNode) {
        if root.childNode(withName: "htJEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
