import SceneKit
import UIKit

/// Soft HT SoftManzanoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManzanoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDssBlooms(on: root)
        addDssStems(on: root)
        addDssLeaves(on: root)
        addDssBees(on: root)
        addDssDew(on: root)
        addDssGrass(on: root)
        addDssButterfly(on: root)
        addDssStone(on: root)
        addDssSoil(on: root)
        addDssCloth(on: root)
        addDssBase(on: root)
        addDssShadow(on: root)
        polishSoftManzanoBloomCrestMaterials(on: root)
    }

    private static func addDssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softManzanoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDssStems(on root: SCNNode) {
        if root.childNode(withName: "htDssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softManzanoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softManzanoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDssBees(on root: SCNNode) {
        if root.childNode(withName: "htDssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softManzanoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDssDew(on root: SCNNode) {
        if root.childNode(withName: "htDssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softManzanoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDssGrass(on root: SCNNode) {
        if root.childNode(withName: "htDssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softManzanoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softManzanoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDssStone(on root: SCNNode) {
        if root.childNode(withName: "htDssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softManzanoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDssSoil(on root: SCNNode) {
        if root.childNode(withName: "htDssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManzanoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDssCloth(on root: SCNNode) {
        if root.childNode(withName: "htDssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManzanoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDssBase(on root: SCNNode) {
        if root.childNode(withName: "htDssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManzanoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDssShadow(on root: SCNNode) {
        if root.childNode(withName: "htDssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDssShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softManzanoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManzanoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
