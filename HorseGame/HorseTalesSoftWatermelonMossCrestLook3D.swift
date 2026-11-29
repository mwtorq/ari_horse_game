import SceneKit
import UIKit

/// Soft HT SoftWatermelonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWatermelonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYhuBlooms(on: root)
        addYhuStems(on: root)
        addYhuLeaves(on: root)
        addYhuBees(on: root)
        addYhuDew(on: root)
        addYhuGrass(on: root)
        addYhuButterfly(on: root)
        addYhuStone(on: root)
        addYhuSoil(on: root)
        addYhuCloth(on: root)
        addYhuBase(on: root)
        addYhuShadow(on: root)
        polishSoftWatermelonMossCrestMaterials(on: root)
    }

    private static func addYhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWatermelonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhuStems(on root: SCNNode) {
        if root.childNode(withName: "htYhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWatermelonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWatermelonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYhuBees(on root: SCNNode) {
        if root.childNode(withName: "htYhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWatermelonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhuDew(on root: SCNNode) {
        if root.childNode(withName: "htYhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWatermelonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htYhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWatermelonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWatermelonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhuStone(on root: SCNNode) {
        if root.childNode(withName: "htYhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWatermelonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htYhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWatermelonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htYhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWatermelonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhuBase(on root: SCNNode) {
        if root.childNode(withName: "htYhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWatermelonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htYhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWatermelonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWatermelonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
