import SceneKit
import UIKit

/// Soft HT SoftGagBitRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGagBitRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLQBlooms(on: root)
        addGLQStems(on: root)
        addGLQLeaves(on: root)
        addGLQBees(on: root)
        addGLQDew(on: root)
        addGLQGrass(on: root)
        addGLQButterfly(on: root)
        addGLQStone(on: root)
        addGLQSoil(on: root)
        addGLQCloth(on: root)
        addGLQBase(on: root)
        addGLQShadow(on: root)
        polishSoftGagBitRaceMossCrestMaterials(on: root)
    }

    private static func addGLQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGagBitRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLQStems(on root: SCNNode) {
        if root.childNode(withName: "htGLQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGagBitRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGagBitRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLQBees(on root: SCNNode) {
        if root.childNode(withName: "htGLQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGagBitRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLQDew(on root: SCNNode) {
        if root.childNode(withName: "htGLQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGagBitRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGagBitRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGagBitRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLQStone(on root: SCNNode) {
        if root.childNode(withName: "htGLQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGagBitRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGagBitRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGagBitRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLQBase(on root: SCNNode) {
        if root.childNode(withName: "htGLQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGagBitRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGagBitRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGagBitRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
