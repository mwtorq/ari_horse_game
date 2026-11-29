import SceneKit
import UIKit

/// Soft HT SoftShearPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShearPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQKBlooms(on: root)
        addCQKStems(on: root)
        addCQKLeaves(on: root)
        addCQKBees(on: root)
        addCQKDew(on: root)
        addCQKGrass(on: root)
        addCQKButterfly(on: root)
        addCQKStone(on: root)
        addCQKSoil(on: root)
        addCQKCloth(on: root)
        addCQKBase(on: root)
        addCQKShadow(on: root)
        polishSoftShearPinMossCrestMaterials(on: root)
    }

    private static func addCQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShearPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQKStems(on root: SCNNode) {
        if root.childNode(withName: "htCQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShearPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShearPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQKBees(on root: SCNNode) {
        if root.childNode(withName: "htCQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShearPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQKDew(on root: SCNNode) {
        if root.childNode(withName: "htCQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShearPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShearPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShearPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQKStone(on root: SCNNode) {
        if root.childNode(withName: "htCQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShearPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShearPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShearPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQKBase(on root: SCNNode) {
        if root.childNode(withName: "htCQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShearPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShearPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShearPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
