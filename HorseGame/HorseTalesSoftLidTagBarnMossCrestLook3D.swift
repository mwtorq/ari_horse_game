import SceneKit
import UIKit

/// Soft HT SoftLidTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAEBlooms(on: root)
        addKAEStems(on: root)
        addKAELeaves(on: root)
        addKAEBees(on: root)
        addKAEDew(on: root)
        addKAEGrass(on: root)
        addKAEButterfly(on: root)
        addKAEStone(on: root)
        addKAESoil(on: root)
        addKAECloth(on: root)
        addKAEBase(on: root)
        addKAEShadow(on: root)
        polishSoftLidTagBarnMossCrestMaterials(on: root)
    }

    private static func addKAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAEStems(on root: SCNNode) {
        if root.childNode(withName: "htKAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAEBees(on root: SCNNode) {
        if root.childNode(withName: "htKAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAEDew(on root: SCNNode) {
        if root.childNode(withName: "htKAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAEStone(on root: SCNNode) {
        if root.childNode(withName: "htKAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAESoil(on root: SCNNode) {
        if root.childNode(withName: "htKAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAECloth(on root: SCNNode) {
        if root.childNode(withName: "htKAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAEBase(on root: SCNNode) {
        if root.childNode(withName: "htKAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
