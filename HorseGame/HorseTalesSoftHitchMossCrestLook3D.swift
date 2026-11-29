import SceneKit
import UIKit

/// Soft HT SoftHitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZjwBlooms(on: root)
        addZjwStems(on: root)
        addZjwLeaves(on: root)
        addZjwBees(on: root)
        addZjwDew(on: root)
        addZjwGrass(on: root)
        addZjwButterfly(on: root)
        addZjwStone(on: root)
        addZjwSoil(on: root)
        addZjwCloth(on: root)
        addZjwBase(on: root)
        addZjwShadow(on: root)
        polishSoftHitchMossCrestMaterials(on: root)
    }

    private static func addZjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZjwStems(on root: SCNNode) {
        if root.childNode(withName: "htZjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZjwBees(on root: SCNNode) {
        if root.childNode(withName: "htZjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZjwDew(on root: SCNNode) {
        if root.childNode(withName: "htZjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htZjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZjwStone(on root: SCNNode) {
        if root.childNode(withName: "htZjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htZjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htZjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZjwBase(on root: SCNNode) {
        if root.childNode(withName: "htZjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htZjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
