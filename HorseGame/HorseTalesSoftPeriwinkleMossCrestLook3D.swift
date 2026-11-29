import SceneKit
import UIKit

/// Soft HT SoftPeriwinkleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeriwinkleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCejBlooms(on: root)
        addCejStems(on: root)
        addCejLeaves(on: root)
        addCejBees(on: root)
        addCejDew(on: root)
        addCejGrass(on: root)
        addCejButterfly(on: root)
        addCejStone(on: root)
        addCejSoil(on: root)
        addCejCloth(on: root)
        addCejBase(on: root)
        addCejShadow(on: root)
        polishSoftPeriwinkleMossCrestMaterials(on: root)
    }

    private static func addCejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeriwinkleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCejStems(on root: SCNNode) {
        if root.childNode(withName: "htCejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeriwinkleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeriwinkleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCejBees(on root: SCNNode) {
        if root.childNode(withName: "htCejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeriwinkleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCejDew(on root: SCNNode) {
        if root.childNode(withName: "htCejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeriwinkleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCejGrass(on root: SCNNode) {
        if root.childNode(withName: "htCejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeriwinkleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeriwinkleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCejStone(on root: SCNNode) {
        if root.childNode(withName: "htCejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeriwinkleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCejSoil(on root: SCNNode) {
        if root.childNode(withName: "htCejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeriwinkleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCejCloth(on root: SCNNode) {
        if root.childNode(withName: "htCejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeriwinkleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCejBase(on root: SCNNode) {
        if root.childNode(withName: "htCejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeriwinkleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCejShadow(on root: SCNNode) {
        if root.childNode(withName: "htCejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCejShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeriwinkleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeriwinkleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
