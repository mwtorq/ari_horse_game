import SceneKit
import UIKit

/// Soft HT SoftGearPullerSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGearPullerSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETEBlooms(on: root)
        addETEStems(on: root)
        addETELeaves(on: root)
        addETEBees(on: root)
        addETEDew(on: root)
        addETEGrass(on: root)
        addETEButterfly(on: root)
        addETEStone(on: root)
        addETESoil(on: root)
        addETECloth(on: root)
        addETEBase(on: root)
        addETEShadow(on: root)
        polishSoftGearPullerSetMossCrestMaterials(on: root)
    }

    private static func addETEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGearPullerSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETEStems(on root: SCNNode) {
        if root.childNode(withName: "htETEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGearPullerSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETELeaves(on root: SCNNode) {
        if root.childNode(withName: "htETELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGearPullerSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETEBees(on root: SCNNode) {
        if root.childNode(withName: "htETEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGearPullerSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETEDew(on root: SCNNode) {
        if root.childNode(withName: "htETEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGearPullerSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETEGrass(on root: SCNNode) {
        if root.childNode(withName: "htETEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGearPullerSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGearPullerSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETEStone(on root: SCNNode) {
        if root.childNode(withName: "htETEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGearPullerSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETESoil(on root: SCNNode) {
        if root.childNode(withName: "htETESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGearPullerSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETECloth(on root: SCNNode) {
        if root.childNode(withName: "htETECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGearPullerSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETEBase(on root: SCNNode) {
        if root.childNode(withName: "htETEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGearPullerSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETEShadow(on root: SCNNode) {
        if root.childNode(withName: "htETEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGearPullerSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGearPullerSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
