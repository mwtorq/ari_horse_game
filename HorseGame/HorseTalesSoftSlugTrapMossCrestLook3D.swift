import SceneKit
import UIKit

/// Soft HT SoftSlugTrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlugTrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRKBlooms(on: root)
        addDRKStems(on: root)
        addDRKLeaves(on: root)
        addDRKBees(on: root)
        addDRKDew(on: root)
        addDRKGrass(on: root)
        addDRKButterfly(on: root)
        addDRKStone(on: root)
        addDRKSoil(on: root)
        addDRKCloth(on: root)
        addDRKBase(on: root)
        addDRKShadow(on: root)
        polishSoftSlugTrapMossCrestMaterials(on: root)
    }

    private static func addDRKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlugTrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRKStems(on root: SCNNode) {
        if root.childNode(withName: "htDRKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlugTrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlugTrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRKBees(on root: SCNNode) {
        if root.childNode(withName: "htDRKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlugTrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRKDew(on root: SCNNode) {
        if root.childNode(withName: "htDRKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlugTrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlugTrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlugTrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRKStone(on root: SCNNode) {
        if root.childNode(withName: "htDRKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlugTrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSlugTrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSlugTrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRKBase(on root: SCNNode) {
        if root.childNode(withName: "htDRKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSlugTrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSlugTrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlugTrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
