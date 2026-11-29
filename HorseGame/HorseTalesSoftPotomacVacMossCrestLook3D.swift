import SceneKit
import UIKit

/// Soft HT SoftPotomacVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPotomacVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKRBlooms(on: root)
        addCKRStems(on: root)
        addCKRLeaves(on: root)
        addCKRBees(on: root)
        addCKRDew(on: root)
        addCKRGrass(on: root)
        addCKRButterfly(on: root)
        addCKRStone(on: root)
        addCKRSoil(on: root)
        addCKRCloth(on: root)
        addCKRBase(on: root)
        addCKRShadow(on: root)
        polishSoftPotomacVacMossCrestMaterials(on: root)
    }

    private static func addCKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPotomacVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKRStems(on root: SCNNode) {
        if root.childNode(withName: "htCKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPotomacVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPotomacVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKRBees(on root: SCNNode) {
        if root.childNode(withName: "htCKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPotomacVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKRDew(on root: SCNNode) {
        if root.childNode(withName: "htCKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPotomacVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPotomacVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPotomacVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKRStone(on root: SCNNode) {
        if root.childNode(withName: "htCKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPotomacVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotomacVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotomacVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKRBase(on root: SCNNode) {
        if root.childNode(withName: "htCKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotomacVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKRShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotomacVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPotomacVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
