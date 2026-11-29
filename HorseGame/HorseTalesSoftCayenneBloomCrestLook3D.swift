import SceneKit
import UIKit

/// Soft HT SoftCayenneBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCayenneBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWssBlooms(on: root)
        addWssStems(on: root)
        addWssLeaves(on: root)
        addWssBees(on: root)
        addWssDew(on: root)
        addWssGrass(on: root)
        addWssButterfly(on: root)
        addWssStone(on: root)
        addWssSoil(on: root)
        addWssCloth(on: root)
        addWssBase(on: root)
        addWssShadow(on: root)
        polishSoftCayenneBloomCrestMaterials(on: root)
    }

    private static func addWssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCayenneBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWssStems(on root: SCNNode) {
        if root.childNode(withName: "htWssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCayenneBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCayenneBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWssBees(on root: SCNNode) {
        if root.childNode(withName: "htWssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCayenneBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWssDew(on root: SCNNode) {
        if root.childNode(withName: "htWssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCayenneBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWssGrass(on root: SCNNode) {
        if root.childNode(withName: "htWssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCayenneBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCayenneBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWssStone(on root: SCNNode) {
        if root.childNode(withName: "htWssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCayenneBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWssSoil(on root: SCNNode) {
        if root.childNode(withName: "htWssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCayenneBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWssCloth(on root: SCNNode) {
        if root.childNode(withName: "htWssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCayenneBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWssBase(on root: SCNNode) {
        if root.childNode(withName: "htWssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCayenneBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWssShadow(on root: SCNNode) {
        if root.childNode(withName: "htWssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWssShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCayenneBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCayenneBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
