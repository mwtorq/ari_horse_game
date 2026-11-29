import SceneKit
import UIKit

/// Soft HT SoftFarrierClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNOBlooms(on: root)
        addHNOStems(on: root)
        addHNOLeaves(on: root)
        addHNOBees(on: root)
        addHNODew(on: root)
        addHNOGrass(on: root)
        addHNOButterfly(on: root)
        addHNOStone(on: root)
        addHNOSoil(on: root)
        addHNOCloth(on: root)
        addHNOBase(on: root)
        addHNOShadow(on: root)
        polishSoftFarrierClockMossCrestMaterials(on: root)
    }

    private static func addHNOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNOStems(on root: SCNNode) {
        if root.childNode(withName: "htHNOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNOBees(on root: SCNNode) {
        if root.childNode(withName: "htHNOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNODew(on root: SCNNode) {
        if root.childNode(withName: "htHNODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNOStone(on root: SCNNode) {
        if root.childNode(withName: "htHNOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNOBase(on root: SCNNode) {
        if root.childNode(withName: "htHNOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
