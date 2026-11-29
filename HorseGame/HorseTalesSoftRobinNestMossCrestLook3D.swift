import SceneKit
import UIKit

/// Soft HT SoftRobinNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRobinNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQtaBlooms(on: root)
        addQtaStems(on: root)
        addQtaLeaves(on: root)
        addQtaBees(on: root)
        addQtaDew(on: root)
        addQtaGrass(on: root)
        addQtaButterfly(on: root)
        addQtaStone(on: root)
        addQtaSoil(on: root)
        addQtaCloth(on: root)
        addQtaBase(on: root)
        addQtaShadow(on: root)
        polishSoftRobinNestMossCrestMaterials(on: root)
    }

    private static func addQtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRobinNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtaStems(on root: SCNNode) {
        if root.childNode(withName: "htQtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRobinNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRobinNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQtaBees(on root: SCNNode) {
        if root.childNode(withName: "htQtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRobinNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtaDew(on root: SCNNode) {
        if root.childNode(withName: "htQtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRobinNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htQtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRobinNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRobinNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtaStone(on root: SCNNode) {
        if root.childNode(withName: "htQtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRobinNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htQtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRobinNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htQtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRobinNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtaBase(on root: SCNNode) {
        if root.childNode(withName: "htQtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRobinNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htQtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRobinNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRobinNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
