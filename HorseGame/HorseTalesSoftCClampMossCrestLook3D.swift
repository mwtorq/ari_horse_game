import SceneKit
import UIKit

/// Soft HT SoftCClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUKBlooms(on: root)
        addCUKStems(on: root)
        addCUKLeaves(on: root)
        addCUKBees(on: root)
        addCUKDew(on: root)
        addCUKGrass(on: root)
        addCUKButterfly(on: root)
        addCUKStone(on: root)
        addCUKSoil(on: root)
        addCUKCloth(on: root)
        addCUKBase(on: root)
        addCUKShadow(on: root)
        polishSoftCClampMossCrestMaterials(on: root)
    }

    private static func addCUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUKStems(on root: SCNNode) {
        if root.childNode(withName: "htCUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUKBees(on root: SCNNode) {
        if root.childNode(withName: "htCUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUKDew(on root: SCNNode) {
        if root.childNode(withName: "htCUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUKStone(on root: SCNNode) {
        if root.childNode(withName: "htCUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUKBase(on root: SCNNode) {
        if root.childNode(withName: "htCUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
