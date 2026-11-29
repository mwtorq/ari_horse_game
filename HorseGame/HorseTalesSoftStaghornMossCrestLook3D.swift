import SceneKit
import UIKit

/// Soft HT SoftStaghornMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStaghornMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEaoBlooms(on: root)
        addEaoStems(on: root)
        addEaoLeaves(on: root)
        addEaoBees(on: root)
        addEaoDew(on: root)
        addEaoGrass(on: root)
        addEaoButterfly(on: root)
        addEaoStone(on: root)
        addEaoSoil(on: root)
        addEaoCloth(on: root)
        addEaoBase(on: root)
        addEaoShadow(on: root)
        polishSoftStaghornMossCrestMaterials(on: root)
    }

    private static func addEaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStaghornMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEaoStems(on root: SCNNode) {
        if root.childNode(withName: "htEaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStaghornMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStaghornMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEaoBees(on root: SCNNode) {
        if root.childNode(withName: "htEaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStaghornMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEaoDew(on root: SCNNode) {
        if root.childNode(withName: "htEaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStaghornMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htEaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStaghornMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStaghornMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEaoStone(on root: SCNNode) {
        if root.childNode(withName: "htEaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStaghornMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htEaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStaghornMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htEaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStaghornMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEaoBase(on root: SCNNode) {
        if root.childNode(withName: "htEaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStaghornMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htEaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEaoShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStaghornMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStaghornMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
