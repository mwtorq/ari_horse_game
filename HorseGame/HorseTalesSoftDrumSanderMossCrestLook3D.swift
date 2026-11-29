import SceneKit
import UIKit

/// Soft HT SoftDrumSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrumSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJEBlooms(on: root)
        addDJEStems(on: root)
        addDJELeaves(on: root)
        addDJEBees(on: root)
        addDJEDew(on: root)
        addDJEGrass(on: root)
        addDJEButterfly(on: root)
        addDJEStone(on: root)
        addDJESoil(on: root)
        addDJECloth(on: root)
        addDJEBase(on: root)
        addDJEShadow(on: root)
        polishSoftDrumSanderMossCrestMaterials(on: root)
    }

    private static func addDJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrumSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJEStems(on root: SCNNode) {
        if root.childNode(withName: "htDJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrumSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrumSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJEBees(on root: SCNNode) {
        if root.childNode(withName: "htDJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrumSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJEDew(on root: SCNNode) {
        if root.childNode(withName: "htDJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrumSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrumSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrumSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJEStone(on root: SCNNode) {
        if root.childNode(withName: "htDJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrumSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJESoil(on root: SCNNode) {
        if root.childNode(withName: "htDJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrumSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJECloth(on root: SCNNode) {
        if root.childNode(withName: "htDJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrumSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJEBase(on root: SCNNode) {
        if root.childNode(withName: "htDJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrumSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrumSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrumSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
