import SceneKit
import UIKit

/// Soft HT SoftSaddlePassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYbmBlooms(on: root)
        addYbmStems(on: root)
        addYbmLeaves(on: root)
        addYbmBees(on: root)
        addYbmDew(on: root)
        addYbmGrass(on: root)
        addYbmButterfly(on: root)
        addYbmStone(on: root)
        addYbmSoil(on: root)
        addYbmCloth(on: root)
        addYbmBase(on: root)
        addYbmShadow(on: root)
        polishSoftSaddlePassMossCrestMaterials(on: root)
    }

    private static func addYbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbmStems(on root: SCNNode) {
        if root.childNode(withName: "htYbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYbmBees(on root: SCNNode) {
        if root.childNode(withName: "htYbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbmDew(on root: SCNNode) {
        if root.childNode(withName: "htYbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htYbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbmStone(on root: SCNNode) {
        if root.childNode(withName: "htYbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htYbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddlePassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htYbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddlePassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbmBase(on root: SCNNode) {
        if root.childNode(withName: "htYbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddlePassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htYbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddlePassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
