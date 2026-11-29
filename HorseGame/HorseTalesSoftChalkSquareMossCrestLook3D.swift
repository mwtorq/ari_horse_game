import SceneKit
import UIKit

/// Soft HT SoftChalkSquareMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChalkSquareMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIejBlooms(on: root)
        addIejStems(on: root)
        addIejLeaves(on: root)
        addIejBees(on: root)
        addIejDew(on: root)
        addIejGrass(on: root)
        addIejButterfly(on: root)
        addIejStone(on: root)
        addIejSoil(on: root)
        addIejCloth(on: root)
        addIejBase(on: root)
        addIejShadow(on: root)
        polishSoftChalkSquareMossCrestMaterials(on: root)
    }

    private static func addIejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChalkSquareMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIejStems(on root: SCNNode) {
        if root.childNode(withName: "htIejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChalkSquareMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChalkSquareMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIejBees(on root: SCNNode) {
        if root.childNode(withName: "htIejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChalkSquareMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIejDew(on root: SCNNode) {
        if root.childNode(withName: "htIejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChalkSquareMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIejGrass(on root: SCNNode) {
        if root.childNode(withName: "htIejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChalkSquareMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChalkSquareMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIejStone(on root: SCNNode) {
        if root.childNode(withName: "htIejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChalkSquareMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIejSoil(on root: SCNNode) {
        if root.childNode(withName: "htIejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChalkSquareMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIejCloth(on root: SCNNode) {
        if root.childNode(withName: "htIejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChalkSquareMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIejBase(on root: SCNNode) {
        if root.childNode(withName: "htIejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChalkSquareMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIejShadow(on root: SCNNode) {
        if root.childNode(withName: "htIejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIejShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChalkSquareMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChalkSquareMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
