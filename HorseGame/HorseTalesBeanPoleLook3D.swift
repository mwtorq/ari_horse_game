import SceneKit
import UIKit

/// Soft HT BeanPole accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBeanPoleLook3D {

    static func applyAll(on root: SCNNode) {
        addBeaBlooms(on: root)
        addBeaStems(on: root)
        addBeaLeaves(on: root)
        addBeaBees(on: root)
        addBeaDew(on: root)
        addBeaGrass(on: root)
        addBeaButterfly(on: root)
        addBeaStone(on: root)
        addBeaSoil(on: root)
        addBeaCloth(on: root)
        addBeaBase(on: root)
        addBeaShadow(on: root)
        polishBeanPoleMaterials(on: root)
    }

    private static func addBeaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBeaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.beanPoleBloom(index: i)
            b.position = SCNVector3(p.x + 1.4 + Float(i % 4) * 0.12, 0.4, p.z + 0.2 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeaStems(on root: SCNNode) {
        if root.childNode(withName: "htBeaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.beanPoleStem(index: i)
            s.position = SCNVector3(p.x + 1.4 + Float(i % 4) * 0.12, 0.2, p.z + 0.2 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBeaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBeaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.beanPoleLeaf(index: i)
            l.position = SCNVector3(p.x + 1.3499999999999999 + Float(i) * 0.12, 0.1, p.z + 0.15000000000000002)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBeaBees(on root: SCNNode) {
        if root.childNode(withName: "htBeaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.beanPoleBee(index: i)
            b.position = SCNVector3(p.x + 1.5 + Float(i) * 0.12, 0.55, p.z + 0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeaDew(on root: SCNNode) {
        if root.childNode(withName: "htBeaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.beanPoleDew(index: i)
            d.position = SCNVector3(p.x + 1.45 + Float(i) * 0.08, 0.38, p.z + 0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBeaGrass(on root: SCNNode) {
        if root.childNode(withName: "htBeaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.beanPoleGrass(index: i)
            g.position = SCNVector3(p.x + 1.2999999999999998 + Float(i) * 0.1, 0.1, p.z + 0.1)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBeaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBeaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.beanPoleButterfly(index: i)
            b.position = SCNVector3(p.x + 1.5499999999999998 + Float(i) * 0.2, 0.6000000000000001, p.z + 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeaStone(on root: SCNNode) {
        if root.childNode(withName: "htBeaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.beanPoleStone(index: i)
            s.position = SCNVector3(p.x + 1.25 + Float(i) * 0.18, 0.05, p.z + 0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBeaSoil(on root: SCNNode) {
        if root.childNode(withName: "htBeaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.beanPoleSoil()
        s.position = SCNVector3(p.x + 1.5499999999999998, 0.03, p.z + 0.25)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addBeaCloth(on root: SCNNode) {
        if root.childNode(withName: "htBeaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.beanPoleCloth()
        c.position = SCNVector3(p.x + 1.5499999999999998, 0.04, p.z + 0.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBeaBase(on root: SCNNode) {
        if root.childNode(withName: "htBeaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.beanPoleBase()
        b.position = SCNVector3(p.x + 1.5499999999999998, 0.01, p.z + 0.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBeaShadow(on root: SCNNode) {
        if root.childNode(withName: "htBeaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.beanPoleShadow()
        sh.position = SCNVector3(p.x + 1.5499999999999998, 0.005, p.z + 0.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBeanPoleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
