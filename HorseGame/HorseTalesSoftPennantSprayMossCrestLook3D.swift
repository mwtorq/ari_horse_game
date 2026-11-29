import SceneKit
import UIKit

/// Soft HT SoftPennantSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVKBlooms(on: root)
        addIVKStems(on: root)
        addIVKLeaves(on: root)
        addIVKBees(on: root)
        addIVKDew(on: root)
        addIVKGrass(on: root)
        addIVKButterfly(on: root)
        addIVKStone(on: root)
        addIVKSoil(on: root)
        addIVKCloth(on: root)
        addIVKBase(on: root)
        addIVKShadow(on: root)
        polishSoftPennantSprayMossCrestMaterials(on: root)
    }

    private static func addIVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVKStems(on root: SCNNode) {
        if root.childNode(withName: "htIVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVKBees(on root: SCNNode) {
        if root.childNode(withName: "htIVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVKDew(on root: SCNNode) {
        if root.childNode(withName: "htIVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVKStone(on root: SCNNode) {
        if root.childNode(withName: "htIVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVKBase(on root: SCNNode) {
        if root.childNode(withName: "htIVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
