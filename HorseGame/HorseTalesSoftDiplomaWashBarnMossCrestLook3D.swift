import SceneKit
import UIKit

/// Soft HT SoftDiplomaWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOEBlooms(on: root)
        addJOEStems(on: root)
        addJOELeaves(on: root)
        addJOEBees(on: root)
        addJOEDew(on: root)
        addJOEGrass(on: root)
        addJOEButterfly(on: root)
        addJOEStone(on: root)
        addJOESoil(on: root)
        addJOECloth(on: root)
        addJOEBase(on: root)
        addJOEShadow(on: root)
        polishSoftDiplomaWashBarnMossCrestMaterials(on: root)
    }

    private static func addJOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOEStems(on root: SCNNode) {
        if root.childNode(withName: "htJOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOEBees(on root: SCNNode) {
        if root.childNode(withName: "htJOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOEDew(on root: SCNNode) {
        if root.childNode(withName: "htJOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOEStone(on root: SCNNode) {
        if root.childNode(withName: "htJOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOESoil(on root: SCNNode) {
        if root.childNode(withName: "htJOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOECloth(on root: SCNNode) {
        if root.childNode(withName: "htJOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOEBase(on root: SCNNode) {
        if root.childNode(withName: "htJOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
