import SceneKit
import UIKit

/// Soft HT SoftGirthNeopreneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthNeopreneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVEBlooms(on: root)
        addHVEStems(on: root)
        addHVELeaves(on: root)
        addHVEBees(on: root)
        addHVEDew(on: root)
        addHVEGrass(on: root)
        addHVEButterfly(on: root)
        addHVEStone(on: root)
        addHVESoil(on: root)
        addHVECloth(on: root)
        addHVEBase(on: root)
        addHVEShadow(on: root)
        polishSoftGirthNeopreneMossCrestMaterials(on: root)
    }

    private static func addHVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthNeopreneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVEStems(on root: SCNNode) {
        if root.childNode(withName: "htHVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthNeopreneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthNeopreneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVEBees(on root: SCNNode) {
        if root.childNode(withName: "htHVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthNeopreneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVEDew(on root: SCNNode) {
        if root.childNode(withName: "htHVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthNeopreneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthNeopreneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthNeopreneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVEStone(on root: SCNNode) {
        if root.childNode(withName: "htHVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthNeopreneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVESoil(on root: SCNNode) {
        if root.childNode(withName: "htHVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthNeopreneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVECloth(on root: SCNNode) {
        if root.childNode(withName: "htHVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthNeopreneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVEBase(on root: SCNNode) {
        if root.childNode(withName: "htHVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthNeopreneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthNeopreneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthNeopreneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
