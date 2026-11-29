import SceneKit
import UIKit

/// Soft HT SoftChapsLaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsLaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGKBlooms(on: root)
        addIGKStems(on: root)
        addIGKLeaves(on: root)
        addIGKBees(on: root)
        addIGKDew(on: root)
        addIGKGrass(on: root)
        addIGKButterfly(on: root)
        addIGKStone(on: root)
        addIGKSoil(on: root)
        addIGKCloth(on: root)
        addIGKBase(on: root)
        addIGKShadow(on: root)
        polishSoftChapsLaceBarnMossCrestMaterials(on: root)
    }

    private static func addIGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsLaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGKStems(on root: SCNNode) {
        if root.childNode(withName: "htIGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsLaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsLaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGKBees(on root: SCNNode) {
        if root.childNode(withName: "htIGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsLaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGKDew(on root: SCNNode) {
        if root.childNode(withName: "htIGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsLaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsLaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsLaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGKStone(on root: SCNNode) {
        if root.childNode(withName: "htIGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsLaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsLaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsLaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGKBase(on root: SCNNode) {
        if root.childNode(withName: "htIGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsLaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsLaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsLaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
