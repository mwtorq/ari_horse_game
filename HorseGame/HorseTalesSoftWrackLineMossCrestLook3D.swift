import SceneKit
import UIKit

/// Soft HT SoftWrackLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWrackLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRleBlooms(on: root)
        addRleStems(on: root)
        addRleLeaves(on: root)
        addRleBees(on: root)
        addRleDew(on: root)
        addRleGrass(on: root)
        addRleButterfly(on: root)
        addRleStone(on: root)
        addRleSoil(on: root)
        addRleCloth(on: root)
        addRleBase(on: root)
        addRleShadow(on: root)
        polishSoftWrackLineMossCrestMaterials(on: root)
    }

    private static func addRleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWrackLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRleStems(on root: SCNNode) {
        if root.childNode(withName: "htRleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWrackLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWrackLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRleBees(on root: SCNNode) {
        if root.childNode(withName: "htRleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWrackLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRleDew(on root: SCNNode) {
        if root.childNode(withName: "htRleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWrackLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRleGrass(on root: SCNNode) {
        if root.childNode(withName: "htRleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWrackLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWrackLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRleStone(on root: SCNNode) {
        if root.childNode(withName: "htRleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWrackLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRleSoil(on root: SCNNode) {
        if root.childNode(withName: "htRleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWrackLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRleCloth(on root: SCNNode) {
        if root.childNode(withName: "htRleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWrackLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRleBase(on root: SCNNode) {
        if root.childNode(withName: "htRleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWrackLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRleShadow(on root: SCNNode) {
        if root.childNode(withName: "htRleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRleShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWrackLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWrackLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
