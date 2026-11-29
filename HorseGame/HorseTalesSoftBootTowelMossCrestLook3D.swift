import SceneKit
import UIKit

/// Soft HT SoftBootTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFKBlooms(on: root)
        addIFKStems(on: root)
        addIFKLeaves(on: root)
        addIFKBees(on: root)
        addIFKDew(on: root)
        addIFKGrass(on: root)
        addIFKButterfly(on: root)
        addIFKStone(on: root)
        addIFKSoil(on: root)
        addIFKCloth(on: root)
        addIFKBase(on: root)
        addIFKShadow(on: root)
        polishSoftBootTowelMossCrestMaterials(on: root)
    }

    private static func addIFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFKStems(on root: SCNNode) {
        if root.childNode(withName: "htIFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFKBees(on root: SCNNode) {
        if root.childNode(withName: "htIFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFKDew(on root: SCNNode) {
        if root.childNode(withName: "htIFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFKStone(on root: SCNNode) {
        if root.childNode(withName: "htIFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFKBase(on root: SCNNode) {
        if root.childNode(withName: "htIFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
