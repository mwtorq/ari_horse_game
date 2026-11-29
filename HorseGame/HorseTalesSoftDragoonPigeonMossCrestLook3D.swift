import SceneKit
import UIKit

/// Soft HT SoftDragoonPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDragoonPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPKBlooms(on: root)
        addBPKStems(on: root)
        addBPKLeaves(on: root)
        addBPKBees(on: root)
        addBPKDew(on: root)
        addBPKGrass(on: root)
        addBPKButterfly(on: root)
        addBPKStone(on: root)
        addBPKSoil(on: root)
        addBPKCloth(on: root)
        addBPKBase(on: root)
        addBPKShadow(on: root)
        polishSoftDragoonPigeonMossCrestMaterials(on: root)
    }

    private static func addBPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDragoonPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPKStems(on root: SCNNode) {
        if root.childNode(withName: "htBPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDragoonPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDragoonPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPKBees(on root: SCNNode) {
        if root.childNode(withName: "htBPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDragoonPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPKDew(on root: SCNNode) {
        if root.childNode(withName: "htBPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDragoonPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDragoonPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDragoonPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPKStone(on root: SCNNode) {
        if root.childNode(withName: "htBPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDragoonPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDragoonPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDragoonPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPKBase(on root: SCNNode) {
        if root.childNode(withName: "htBPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDragoonPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDragoonPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDragoonPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
