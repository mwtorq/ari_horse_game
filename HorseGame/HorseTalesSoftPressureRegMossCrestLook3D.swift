import SceneKit
import UIKit

/// Soft HT SoftPressureRegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPressureRegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNEBlooms(on: root)
        addDNEStems(on: root)
        addDNELeaves(on: root)
        addDNEBees(on: root)
        addDNEDew(on: root)
        addDNEGrass(on: root)
        addDNEButterfly(on: root)
        addDNEStone(on: root)
        addDNESoil(on: root)
        addDNECloth(on: root)
        addDNEBase(on: root)
        addDNEShadow(on: root)
        polishSoftPressureRegMossCrestMaterials(on: root)
    }

    private static func addDNEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPressureRegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNEStems(on root: SCNNode) {
        if root.childNode(withName: "htDNEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPressureRegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPressureRegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNEBees(on root: SCNNode) {
        if root.childNode(withName: "htDNEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPressureRegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNEDew(on root: SCNNode) {
        if root.childNode(withName: "htDNEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPressureRegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPressureRegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPressureRegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNEStone(on root: SCNNode) {
        if root.childNode(withName: "htDNEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPressureRegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNESoil(on root: SCNNode) {
        if root.childNode(withName: "htDNESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPressureRegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNECloth(on root: SCNNode) {
        if root.childNode(withName: "htDNECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPressureRegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNEBase(on root: SCNNode) {
        if root.childNode(withName: "htDNEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPressureRegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPressureRegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPressureRegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
