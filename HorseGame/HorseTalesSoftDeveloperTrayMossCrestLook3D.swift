import SceneKit
import UIKit

/// Soft HT SoftDeveloperTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeveloperTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMEBlooms(on: root)
        addCMEStems(on: root)
        addCMELeaves(on: root)
        addCMEBees(on: root)
        addCMEDew(on: root)
        addCMEGrass(on: root)
        addCMEButterfly(on: root)
        addCMEStone(on: root)
        addCMESoil(on: root)
        addCMECloth(on: root)
        addCMEBase(on: root)
        addCMEShadow(on: root)
        polishSoftDeveloperTrayMossCrestMaterials(on: root)
    }

    private static func addCMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeveloperTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMEStems(on root: SCNNode) {
        if root.childNode(withName: "htCMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeveloperTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeveloperTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMEBees(on root: SCNNode) {
        if root.childNode(withName: "htCMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeveloperTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMEDew(on root: SCNNode) {
        if root.childNode(withName: "htCMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeveloperTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeveloperTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeveloperTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMEStone(on root: SCNNode) {
        if root.childNode(withName: "htCMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeveloperTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMESoil(on root: SCNNode) {
        if root.childNode(withName: "htCMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeveloperTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMECloth(on root: SCNNode) {
        if root.childNode(withName: "htCMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeveloperTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMEBase(on root: SCNNode) {
        if root.childNode(withName: "htCMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeveloperTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeveloperTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeveloperTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
