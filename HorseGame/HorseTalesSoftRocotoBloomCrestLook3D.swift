import SceneKit
import UIKit

/// Soft HT SoftRocotoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRocotoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCssBlooms(on: root)
        addCssStems(on: root)
        addCssLeaves(on: root)
        addCssBees(on: root)
        addCssDew(on: root)
        addCssGrass(on: root)
        addCssButterfly(on: root)
        addCssStone(on: root)
        addCssSoil(on: root)
        addCssCloth(on: root)
        addCssBase(on: root)
        addCssShadow(on: root)
        polishSoftRocotoBloomCrestMaterials(on: root)
    }

    private static func addCssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRocotoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCssStems(on root: SCNNode) {
        if root.childNode(withName: "htCssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRocotoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRocotoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCssBees(on root: SCNNode) {
        if root.childNode(withName: "htCssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRocotoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCssDew(on root: SCNNode) {
        if root.childNode(withName: "htCssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRocotoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCssGrass(on root: SCNNode) {
        if root.childNode(withName: "htCssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRocotoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRocotoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCssStone(on root: SCNNode) {
        if root.childNode(withName: "htCssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRocotoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCssSoil(on root: SCNNode) {
        if root.childNode(withName: "htCssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRocotoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCssCloth(on root: SCNNode) {
        if root.childNode(withName: "htCssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRocotoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCssBase(on root: SCNNode) {
        if root.childNode(withName: "htCssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRocotoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCssShadow(on root: SCNNode) {
        if root.childNode(withName: "htCssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCssShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRocotoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRocotoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
