import SceneKit
import UIKit

/// Soft HT SoftBuckleTongueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleTongueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPJBlooms(on: root)
        addKPJStems(on: root)
        addKPJLeaves(on: root)
        addKPJBees(on: root)
        addKPJDew(on: root)
        addKPJGrass(on: root)
        addKPJButterfly(on: root)
        addKPJStone(on: root)
        addKPJSoil(on: root)
        addKPJCloth(on: root)
        addKPJBase(on: root)
        addKPJShadow(on: root)
        polishSoftBuckleTongueMossCrestMaterials(on: root)
    }

    private static func addKPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleTongueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPJStems(on root: SCNNode) {
        if root.childNode(withName: "htKPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleTongueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleTongueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPJBees(on root: SCNNode) {
        if root.childNode(withName: "htKPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleTongueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPJDew(on root: SCNNode) {
        if root.childNode(withName: "htKPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleTongueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleTongueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleTongueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPJStone(on root: SCNNode) {
        if root.childNode(withName: "htKPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleTongueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleTongueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleTongueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPJBase(on root: SCNNode) {
        if root.childNode(withName: "htKPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleTongueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleTongueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleTongueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
