import SceneKit
import UIKit

/// Soft HT SoftPeaveyHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeaveyHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKKBlooms(on: root)
        addDKKStems(on: root)
        addDKKLeaves(on: root)
        addDKKBees(on: root)
        addDKKDew(on: root)
        addDKKGrass(on: root)
        addDKKButterfly(on: root)
        addDKKStone(on: root)
        addDKKSoil(on: root)
        addDKKCloth(on: root)
        addDKKBase(on: root)
        addDKKShadow(on: root)
        polishSoftPeaveyHookMossCrestMaterials(on: root)
    }

    private static func addDKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeaveyHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKKStems(on root: SCNNode) {
        if root.childNode(withName: "htDKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeaveyHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeaveyHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKKBees(on root: SCNNode) {
        if root.childNode(withName: "htDKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeaveyHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKKDew(on root: SCNNode) {
        if root.childNode(withName: "htDKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeaveyHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeaveyHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeaveyHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKKStone(on root: SCNNode) {
        if root.childNode(withName: "htDKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeaveyHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPeaveyHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPeaveyHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKKBase(on root: SCNNode) {
        if root.childNode(withName: "htDKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPeaveyHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPeaveyHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeaveyHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
