import SceneKit
import UIKit

/// Soft HT SoftRodTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIUBlooms(on: root)
        addKIUStems(on: root)
        addKIULeaves(on: root)
        addKIUBees(on: root)
        addKIUDew(on: root)
        addKIUGrass(on: root)
        addKIUButterfly(on: root)
        addKIUStone(on: root)
        addKIUSoil(on: root)
        addKIUCloth(on: root)
        addKIUBase(on: root)
        addKIUShadow(on: root)
        polishSoftRodTagBarnMossCrestMaterials(on: root)
    }

    private static func addKIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIUStems(on root: SCNNode) {
        if root.childNode(withName: "htKIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIUBees(on root: SCNNode) {
        if root.childNode(withName: "htKIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIUDew(on root: SCNNode) {
        if root.childNode(withName: "htKIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIUStone(on root: SCNNode) {
        if root.childNode(withName: "htKIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRodTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRodTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIUBase(on root: SCNNode) {
        if root.childNode(withName: "htKIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRodTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRodTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
