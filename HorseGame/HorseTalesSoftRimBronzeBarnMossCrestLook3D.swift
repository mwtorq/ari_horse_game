import SceneKit
import UIKit

/// Soft HT SoftRimBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHEBlooms(on: root)
        addKHEStems(on: root)
        addKHELeaves(on: root)
        addKHEBees(on: root)
        addKHEDew(on: root)
        addKHEGrass(on: root)
        addKHEButterfly(on: root)
        addKHEStone(on: root)
        addKHESoil(on: root)
        addKHECloth(on: root)
        addKHEBase(on: root)
        addKHEShadow(on: root)
        polishSoftRimBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHEStems(on root: SCNNode) {
        if root.childNode(withName: "htKHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHEBees(on root: SCNNode) {
        if root.childNode(withName: "htKHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHEDew(on root: SCNNode) {
        if root.childNode(withName: "htKHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHEStone(on root: SCNNode) {
        if root.childNode(withName: "htKHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHESoil(on root: SCNNode) {
        if root.childNode(withName: "htKHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHECloth(on root: SCNNode) {
        if root.childNode(withName: "htKHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHEBase(on root: SCNNode) {
        if root.childNode(withName: "htKHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
