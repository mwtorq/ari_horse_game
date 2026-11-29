import SceneKit
import UIKit

/// Soft HT SoftBradPointBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBradPointBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEQBlooms(on: root)
        addEEQStems(on: root)
        addEEQLeaves(on: root)
        addEEQBees(on: root)
        addEEQDew(on: root)
        addEEQGrass(on: root)
        addEEQButterfly(on: root)
        addEEQStone(on: root)
        addEEQSoil(on: root)
        addEEQCloth(on: root)
        addEEQBase(on: root)
        addEEQShadow(on: root)
        polishSoftBradPointBitMossCrestMaterials(on: root)
    }

    private static func addEEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBradPointBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEQStems(on root: SCNNode) {
        if root.childNode(withName: "htEEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBradPointBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBradPointBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEQBees(on root: SCNNode) {
        if root.childNode(withName: "htEEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBradPointBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEQDew(on root: SCNNode) {
        if root.childNode(withName: "htEEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBradPointBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBradPointBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBradPointBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEQStone(on root: SCNNode) {
        if root.childNode(withName: "htEEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBradPointBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBradPointBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBradPointBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEQBase(on root: SCNNode) {
        if root.childNode(withName: "htEEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBradPointBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBradPointBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBradPointBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
