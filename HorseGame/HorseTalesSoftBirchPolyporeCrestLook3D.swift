import SceneKit
import UIKit

/// Soft HT SoftBirchPolyporeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirchPolyporeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDoqBlooms(on: root)
        addDoqStems(on: root)
        addDoqLeaves(on: root)
        addDoqBees(on: root)
        addDoqDew(on: root)
        addDoqGrass(on: root)
        addDoqButterfly(on: root)
        addDoqStone(on: root)
        addDoqSoil(on: root)
        addDoqCloth(on: root)
        addDoqBase(on: root)
        addDoqShadow(on: root)
        polishSoftBirchPolyporeCrestMaterials(on: root)
    }

    private static func addDoqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDoqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirchPolyporeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoqStems(on root: SCNNode) {
        if root.childNode(withName: "htDoqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirchPolyporeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDoqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDoqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirchPolyporeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDoqBees(on root: SCNNode) {
        if root.childNode(withName: "htDoqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirchPolyporeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoqDew(on root: SCNNode) {
        if root.childNode(withName: "htDoqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirchPolyporeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDoqGrass(on root: SCNNode) {
        if root.childNode(withName: "htDoqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirchPolyporeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDoqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDoqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirchPolyporeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoqStone(on root: SCNNode) {
        if root.childNode(withName: "htDoqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirchPolyporeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDoqSoil(on root: SCNNode) {
        if root.childNode(withName: "htDoqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBirchPolyporeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoqCloth(on root: SCNNode) {
        if root.childNode(withName: "htDoqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBirchPolyporeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoqBase(on root: SCNNode) {
        if root.childNode(withName: "htDoqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBirchPolyporeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoqShadow(on root: SCNNode) {
        if root.childNode(withName: "htDoqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBirchPolyporeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirchPolyporeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
