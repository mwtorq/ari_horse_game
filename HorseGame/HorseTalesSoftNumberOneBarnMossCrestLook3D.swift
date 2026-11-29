import SceneKit
import UIKit

/// Soft HT SoftNumberOneBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberOneBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINEBlooms(on: root)
        addINEStems(on: root)
        addINELeaves(on: root)
        addINEBees(on: root)
        addINEDew(on: root)
        addINEGrass(on: root)
        addINEButterfly(on: root)
        addINEStone(on: root)
        addINESoil(on: root)
        addINECloth(on: root)
        addINEBase(on: root)
        addINEShadow(on: root)
        polishSoftNumberOneBarnMossCrestMaterials(on: root)
    }

    private static func addINEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberOneBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINEStems(on root: SCNNode) {
        if root.childNode(withName: "htINEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberOneBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINELeaves(on root: SCNNode) {
        if root.childNode(withName: "htINELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberOneBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINEBees(on root: SCNNode) {
        if root.childNode(withName: "htINEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberOneBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINEDew(on root: SCNNode) {
        if root.childNode(withName: "htINEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberOneBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINEGrass(on root: SCNNode) {
        if root.childNode(withName: "htINEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberOneBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberOneBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINEStone(on root: SCNNode) {
        if root.childNode(withName: "htINEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberOneBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINESoil(on root: SCNNode) {
        if root.childNode(withName: "htINESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberOneBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINECloth(on root: SCNNode) {
        if root.childNode(withName: "htINECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberOneBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINEBase(on root: SCNNode) {
        if root.childNode(withName: "htINEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberOneBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINEShadow(on root: SCNNode) {
        if root.childNode(withName: "htINEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberOneBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberOneBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
