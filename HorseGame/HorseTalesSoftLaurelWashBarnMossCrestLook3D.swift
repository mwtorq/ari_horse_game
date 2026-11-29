import SceneKit
import UIKit

/// Soft HT SoftLaurelWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEIBlooms(on: root)
        addJEIStems(on: root)
        addJEILeaves(on: root)
        addJEIBees(on: root)
        addJEIDew(on: root)
        addJEIGrass(on: root)
        addJEIButterfly(on: root)
        addJEIStone(on: root)
        addJEISoil(on: root)
        addJEICloth(on: root)
        addJEIBase(on: root)
        addJEIShadow(on: root)
        polishSoftLaurelWashBarnMossCrestMaterials(on: root)
    }

    private static func addJEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEIStems(on root: SCNNode) {
        if root.childNode(withName: "htJEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEIBees(on root: SCNNode) {
        if root.childNode(withName: "htJEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEIDew(on root: SCNNode) {
        if root.childNode(withName: "htJEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEIStone(on root: SCNNode) {
        if root.childNode(withName: "htJEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEISoil(on root: SCNNode) {
        if root.childNode(withName: "htJEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEICloth(on root: SCNNode) {
        if root.childNode(withName: "htJEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEIBase(on root: SCNNode) {
        if root.childNode(withName: "htJEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
