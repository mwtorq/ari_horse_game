import SceneKit
import UIKit

/// Soft HT SoftNumberStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBKBlooms(on: root)
        addDBKStems(on: root)
        addDBKLeaves(on: root)
        addDBKBees(on: root)
        addDBKDew(on: root)
        addDBKGrass(on: root)
        addDBKButterfly(on: root)
        addDBKStone(on: root)
        addDBKSoil(on: root)
        addDBKCloth(on: root)
        addDBKBase(on: root)
        addDBKShadow(on: root)
        polishSoftNumberStampMossCrestMaterials(on: root)
    }

    private static func addDBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBKStems(on root: SCNNode) {
        if root.childNode(withName: "htDBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBKBees(on root: SCNNode) {
        if root.childNode(withName: "htDBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBKDew(on root: SCNNode) {
        if root.childNode(withName: "htDBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBKStone(on root: SCNNode) {
        if root.childNode(withName: "htDBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBKBase(on root: SCNNode) {
        if root.childNode(withName: "htDBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
