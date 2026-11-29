import SceneKit
import UIKit

/// Soft HT SoftGirthMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSjwBlooms(on: root)
        addSjwStems(on: root)
        addSjwLeaves(on: root)
        addSjwBees(on: root)
        addSjwDew(on: root)
        addSjwGrass(on: root)
        addSjwButterfly(on: root)
        addSjwStone(on: root)
        addSjwSoil(on: root)
        addSjwCloth(on: root)
        addSjwBase(on: root)
        addSjwShadow(on: root)
        polishSoftGirthMossCrestMaterials(on: root)
    }

    private static func addSjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSjwStems(on root: SCNNode) {
        if root.childNode(withName: "htSjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSjwBees(on root: SCNNode) {
        if root.childNode(withName: "htSjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSjwDew(on root: SCNNode) {
        if root.childNode(withName: "htSjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSjwStone(on root: SCNNode) {
        if root.childNode(withName: "htSjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSjwBase(on root: SCNNode) {
        if root.childNode(withName: "htSjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
