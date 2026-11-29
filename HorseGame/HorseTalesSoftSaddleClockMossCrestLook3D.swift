import SceneKit
import UIKit

/// Soft HT SoftSaddleClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPYBlooms(on: root)
        addHPYStems(on: root)
        addHPYLeaves(on: root)
        addHPYBees(on: root)
        addHPYDew(on: root)
        addHPYGrass(on: root)
        addHPYButterfly(on: root)
        addHPYStone(on: root)
        addHPYSoil(on: root)
        addHPYCloth(on: root)
        addHPYBase(on: root)
        addHPYShadow(on: root)
        polishSoftSaddleClockMossCrestMaterials(on: root)
    }

    private static func addHPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPYStems(on root: SCNNode) {
        if root.childNode(withName: "htHPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPYBees(on root: SCNNode) {
        if root.childNode(withName: "htHPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPYDew(on root: SCNNode) {
        if root.childNode(withName: "htHPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPYStone(on root: SCNNode) {
        if root.childNode(withName: "htHPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPYBase(on root: SCNNode) {
        if root.childNode(withName: "htHPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
