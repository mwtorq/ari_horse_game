import SceneKit
import UIKit

/// Soft HT SoftPlaqueFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYKBlooms(on: root)
        addIYKStems(on: root)
        addIYKLeaves(on: root)
        addIYKBees(on: root)
        addIYKDew(on: root)
        addIYKGrass(on: root)
        addIYKButterfly(on: root)
        addIYKStone(on: root)
        addIYKSoil(on: root)
        addIYKCloth(on: root)
        addIYKBase(on: root)
        addIYKShadow(on: root)
        polishSoftPlaqueFrameBarnMossCrestMaterials(on: root)
    }

    private static func addIYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYKStems(on root: SCNNode) {
        if root.childNode(withName: "htIYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYKBees(on root: SCNNode) {
        if root.childNode(withName: "htIYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYKDew(on root: SCNNode) {
        if root.childNode(withName: "htIYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYKStone(on root: SCNNode) {
        if root.childNode(withName: "htIYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlaqueFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlaqueFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYKBase(on root: SCNNode) {
        if root.childNode(withName: "htIYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlaqueFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlaqueFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
