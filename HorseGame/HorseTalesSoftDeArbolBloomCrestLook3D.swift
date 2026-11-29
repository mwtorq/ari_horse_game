import SceneKit
import UIKit

/// Soft HT SoftDeArbolBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeArbolBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZssBlooms(on: root)
        addZssStems(on: root)
        addZssLeaves(on: root)
        addZssBees(on: root)
        addZssDew(on: root)
        addZssGrass(on: root)
        addZssButterfly(on: root)
        addZssStone(on: root)
        addZssSoil(on: root)
        addZssCloth(on: root)
        addZssBase(on: root)
        addZssShadow(on: root)
        polishSoftDeArbolBloomCrestMaterials(on: root)
    }

    private static func addZssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeArbolBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZssStems(on root: SCNNode) {
        if root.childNode(withName: "htZssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeArbolBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeArbolBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZssBees(on root: SCNNode) {
        if root.childNode(withName: "htZssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeArbolBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZssDew(on root: SCNNode) {
        if root.childNode(withName: "htZssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeArbolBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZssGrass(on root: SCNNode) {
        if root.childNode(withName: "htZssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeArbolBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeArbolBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZssStone(on root: SCNNode) {
        if root.childNode(withName: "htZssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeArbolBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZssSoil(on root: SCNNode) {
        if root.childNode(withName: "htZssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeArbolBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZssCloth(on root: SCNNode) {
        if root.childNode(withName: "htZssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeArbolBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZssBase(on root: SCNNode) {
        if root.childNode(withName: "htZssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeArbolBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZssShadow(on root: SCNNode) {
        if root.childNode(withName: "htZssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZssShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeArbolBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeArbolBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
