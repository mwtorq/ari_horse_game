import SceneKit
import UIKit

/// Soft HT SoftRodBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIKBlooms(on: root)
        addKIKStems(on: root)
        addKIKLeaves(on: root)
        addKIKBees(on: root)
        addKIKDew(on: root)
        addKIKGrass(on: root)
        addKIKButterfly(on: root)
        addKIKStone(on: root)
        addKIKSoil(on: root)
        addKIKCloth(on: root)
        addKIKBase(on: root)
        addKIKShadow(on: root)
        polishSoftRodBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIKStems(on root: SCNNode) {
        if root.childNode(withName: "htKIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIKBees(on root: SCNNode) {
        if root.childNode(withName: "htKIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIKDew(on root: SCNNode) {
        if root.childNode(withName: "htKIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIKStone(on root: SCNNode) {
        if root.childNode(withName: "htKIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRodBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRodBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIKBase(on root: SCNNode) {
        if root.childNode(withName: "htKIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRodBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRodBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
