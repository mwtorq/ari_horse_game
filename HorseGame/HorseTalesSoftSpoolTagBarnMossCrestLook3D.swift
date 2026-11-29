import SceneKit
import UIKit

/// Soft HT SoftSpoolTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBKBlooms(on: root)
        addKBKStems(on: root)
        addKBKLeaves(on: root)
        addKBKBees(on: root)
        addKBKDew(on: root)
        addKBKGrass(on: root)
        addKBKButterfly(on: root)
        addKBKStone(on: root)
        addKBKSoil(on: root)
        addKBKCloth(on: root)
        addKBKBase(on: root)
        addKBKShadow(on: root)
        polishSoftSpoolTagBarnMossCrestMaterials(on: root)
    }

    private static func addKBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBKStems(on root: SCNNode) {
        if root.childNode(withName: "htKBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBKBees(on root: SCNNode) {
        if root.childNode(withName: "htKBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBKDew(on root: SCNNode) {
        if root.childNode(withName: "htKBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBKStone(on root: SCNNode) {
        if root.childNode(withName: "htKBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBKBase(on root: SCNNode) {
        if root.childNode(withName: "htKBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
