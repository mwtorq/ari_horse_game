import SceneKit
import UIKit

/// Soft HT SoftSlipperyJackCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlipperyJackCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSljBlooms(on: root)
        addSljStems(on: root)
        addSljLeaves(on: root)
        addSljBees(on: root)
        addSljDew(on: root)
        addSljGrass(on: root)
        addSljButterfly(on: root)
        addSljStone(on: root)
        addSljSoil(on: root)
        addSljCloth(on: root)
        addSljBase(on: root)
        addSljShadow(on: root)
        polishSoftSlipperyJackCrestMaterials(on: root)
    }

    private static func addSljBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSljBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlipperyJackCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSljStems(on root: SCNNode) {
        if root.childNode(withName: "htSljStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlipperyJackCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSljLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSljLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlipperyJackCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSljBees(on root: SCNNode) {
        if root.childNode(withName: "htSljBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlipperyJackCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSljDew(on root: SCNNode) {
        if root.childNode(withName: "htSljDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlipperyJackCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSljGrass(on root: SCNNode) {
        if root.childNode(withName: "htSljGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlipperyJackCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSljButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSljButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlipperyJackCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSljStone(on root: SCNNode) {
        if root.childNode(withName: "htSljStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlipperyJackCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSljSoil(on root: SCNNode) {
        if root.childNode(withName: "htSljSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlipperyJackCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSljCloth(on root: SCNNode) {
        if root.childNode(withName: "htSljCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlipperyJackCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSljBase(on root: SCNNode) {
        if root.childNode(withName: "htSljBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlipperyJackCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSljShadow(on root: SCNNode) {
        if root.childNode(withName: "htSljShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSljShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlipperyJackCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlipperyJackCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
