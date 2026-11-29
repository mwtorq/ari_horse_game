import SceneKit
import UIKit

/// Soft HT SoftVacuumBreakerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVacuumBreakerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNDBlooms(on: root)
        addDNDStems(on: root)
        addDNDLeaves(on: root)
        addDNDBees(on: root)
        addDNDDew(on: root)
        addDNDGrass(on: root)
        addDNDButterfly(on: root)
        addDNDStone(on: root)
        addDNDSoil(on: root)
        addDNDCloth(on: root)
        addDNDBase(on: root)
        addDNDShadow(on: root)
        polishSoftVacuumBreakerMossCrestMaterials(on: root)
    }

    private static func addDNDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVacuumBreakerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNDStems(on root: SCNNode) {
        if root.childNode(withName: "htDNDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVacuumBreakerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVacuumBreakerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNDBees(on root: SCNNode) {
        if root.childNode(withName: "htDNDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVacuumBreakerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNDDew(on root: SCNNode) {
        if root.childNode(withName: "htDNDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVacuumBreakerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVacuumBreakerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVacuumBreakerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNDStone(on root: SCNNode) {
        if root.childNode(withName: "htDNDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVacuumBreakerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVacuumBreakerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVacuumBreakerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNDBase(on root: SCNNode) {
        if root.childNode(withName: "htDNDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVacuumBreakerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVacuumBreakerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVacuumBreakerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
