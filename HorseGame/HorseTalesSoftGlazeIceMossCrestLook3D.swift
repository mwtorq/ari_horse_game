import SceneKit
import UIKit

/// Soft HT SoftGlazeIceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlazeIceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLaoBlooms(on: root)
        addLaoStems(on: root)
        addLaoLeaves(on: root)
        addLaoBees(on: root)
        addLaoDew(on: root)
        addLaoGrass(on: root)
        addLaoButterfly(on: root)
        addLaoStone(on: root)
        addLaoSoil(on: root)
        addLaoCloth(on: root)
        addLaoBase(on: root)
        addLaoShadow(on: root)
        polishSoftGlazeIceMossCrestMaterials(on: root)
    }

    private static func addLaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlazeIceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaoStems(on root: SCNNode) {
        if root.childNode(withName: "htLaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlazeIceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlazeIceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLaoBees(on root: SCNNode) {
        if root.childNode(withName: "htLaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlazeIceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaoDew(on root: SCNNode) {
        if root.childNode(withName: "htLaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlazeIceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htLaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlazeIceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlazeIceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaoStone(on root: SCNNode) {
        if root.childNode(withName: "htLaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlazeIceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htLaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlazeIceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htLaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlazeIceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaoBase(on root: SCNNode) {
        if root.childNode(withName: "htLaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlazeIceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htLaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaoShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlazeIceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlazeIceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
