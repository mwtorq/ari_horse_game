import SceneKit
import UIKit

/// Soft HT SoftAleppoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAleppoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHssBlooms(on: root)
        addHssStems(on: root)
        addHssLeaves(on: root)
        addHssBees(on: root)
        addHssDew(on: root)
        addHssGrass(on: root)
        addHssButterfly(on: root)
        addHssStone(on: root)
        addHssSoil(on: root)
        addHssCloth(on: root)
        addHssBase(on: root)
        addHssShadow(on: root)
        polishSoftAleppoBloomCrestMaterials(on: root)
    }

    private static func addHssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAleppoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHssStems(on root: SCNNode) {
        if root.childNode(withName: "htHssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAleppoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAleppoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHssBees(on root: SCNNode) {
        if root.childNode(withName: "htHssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAleppoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHssDew(on root: SCNNode) {
        if root.childNode(withName: "htHssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAleppoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHssGrass(on root: SCNNode) {
        if root.childNode(withName: "htHssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAleppoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAleppoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHssStone(on root: SCNNode) {
        if root.childNode(withName: "htHssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAleppoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHssSoil(on root: SCNNode) {
        if root.childNode(withName: "htHssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAleppoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHssCloth(on root: SCNNode) {
        if root.childNode(withName: "htHssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAleppoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHssBase(on root: SCNNode) {
        if root.childNode(withName: "htHssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAleppoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHssShadow(on root: SCNNode) {
        if root.childNode(withName: "htHssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHssShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAleppoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAleppoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
