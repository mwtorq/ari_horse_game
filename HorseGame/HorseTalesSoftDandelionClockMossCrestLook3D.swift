import SceneKit
import UIKit

/// Soft HT SoftDandelionClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDandelionClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWckBlooms(on: root)
        addWckStems(on: root)
        addWckLeaves(on: root)
        addWckBees(on: root)
        addWckDew(on: root)
        addWckGrass(on: root)
        addWckButterfly(on: root)
        addWckStone(on: root)
        addWckSoil(on: root)
        addWckCloth(on: root)
        addWckBase(on: root)
        addWckShadow(on: root)
        polishSoftDandelionClockMossCrestMaterials(on: root)
    }

    private static func addWckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDandelionClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWckStems(on root: SCNNode) {
        if root.childNode(withName: "htWckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDandelionClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDandelionClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWckBees(on root: SCNNode) {
        if root.childNode(withName: "htWckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDandelionClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWckDew(on root: SCNNode) {
        if root.childNode(withName: "htWckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDandelionClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWckGrass(on root: SCNNode) {
        if root.childNode(withName: "htWckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDandelionClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDandelionClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWckStone(on root: SCNNode) {
        if root.childNode(withName: "htWckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDandelionClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWckSoil(on root: SCNNode) {
        if root.childNode(withName: "htWckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDandelionClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWckCloth(on root: SCNNode) {
        if root.childNode(withName: "htWckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDandelionClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWckBase(on root: SCNNode) {
        if root.childNode(withName: "htWckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDandelionClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWckShadow(on root: SCNNode) {
        if root.childNode(withName: "htWckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWckShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDandelionClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDandelionClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
