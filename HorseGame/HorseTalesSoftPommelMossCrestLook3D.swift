import SceneKit
import UIKit

/// Soft HT SoftPommelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPommelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUjwBlooms(on: root)
        addUjwStems(on: root)
        addUjwLeaves(on: root)
        addUjwBees(on: root)
        addUjwDew(on: root)
        addUjwGrass(on: root)
        addUjwButterfly(on: root)
        addUjwStone(on: root)
        addUjwSoil(on: root)
        addUjwCloth(on: root)
        addUjwBase(on: root)
        addUjwShadow(on: root)
        polishSoftPommelMossCrestMaterials(on: root)
    }

    private static func addUjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPommelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUjwStems(on root: SCNNode) {
        if root.childNode(withName: "htUjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPommelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPommelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUjwBees(on root: SCNNode) {
        if root.childNode(withName: "htUjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPommelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUjwDew(on root: SCNNode) {
        if root.childNode(withName: "htUjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPommelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htUjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPommelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPommelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUjwStone(on root: SCNNode) {
        if root.childNode(withName: "htUjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPommelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htUjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPommelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htUjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPommelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUjwBase(on root: SCNNode) {
        if root.childNode(withName: "htUjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPommelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htUjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPommelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPommelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
