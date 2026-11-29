import SceneKit
import UIKit

/// Soft HT SoftSextantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSextantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHtqBlooms(on: root)
        addHtqStems(on: root)
        addHtqLeaves(on: root)
        addHtqBees(on: root)
        addHtqDew(on: root)
        addHtqGrass(on: root)
        addHtqButterfly(on: root)
        addHtqStone(on: root)
        addHtqSoil(on: root)
        addHtqCloth(on: root)
        addHtqBase(on: root)
        addHtqShadow(on: root)
        polishSoftSextantMossCrestMaterials(on: root)
    }

    private static func addHtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSextantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtqStems(on root: SCNNode) {
        if root.childNode(withName: "htHtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSextantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSextantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHtqBees(on root: SCNNode) {
        if root.childNode(withName: "htHtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSextantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtqDew(on root: SCNNode) {
        if root.childNode(withName: "htHtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSextantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htHtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSextantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSextantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtqStone(on root: SCNNode) {
        if root.childNode(withName: "htHtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSextantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htHtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSextantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htHtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSextantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtqBase(on root: SCNNode) {
        if root.childNode(withName: "htHtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSextantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htHtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSextantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSextantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
