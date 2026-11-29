import SceneKit
import UIKit

/// Soft HT SoftInkyCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkyCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWoqBlooms(on: root)
        addWoqStems(on: root)
        addWoqLeaves(on: root)
        addWoqBees(on: root)
        addWoqDew(on: root)
        addWoqGrass(on: root)
        addWoqButterfly(on: root)
        addWoqStone(on: root)
        addWoqSoil(on: root)
        addWoqCloth(on: root)
        addWoqBase(on: root)
        addWoqShadow(on: root)
        polishSoftInkyCapCrestMaterials(on: root)
    }

    private static func addWoqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWoqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkyCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWoqStems(on root: SCNNode) {
        if root.childNode(withName: "htWoqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkyCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWoqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWoqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkyCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWoqBees(on root: SCNNode) {
        if root.childNode(withName: "htWoqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkyCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWoqDew(on root: SCNNode) {
        if root.childNode(withName: "htWoqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkyCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWoqGrass(on root: SCNNode) {
        if root.childNode(withName: "htWoqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkyCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWoqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWoqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkyCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWoqStone(on root: SCNNode) {
        if root.childNode(withName: "htWoqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkyCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWoqSoil(on root: SCNNode) {
        if root.childNode(withName: "htWoqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkyCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWoqCloth(on root: SCNNode) {
        if root.childNode(withName: "htWoqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkyCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWoqBase(on root: SCNNode) {
        if root.childNode(withName: "htWoqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkyCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWoqShadow(on root: SCNNode) {
        if root.childNode(withName: "htWoqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInkyCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkyCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
