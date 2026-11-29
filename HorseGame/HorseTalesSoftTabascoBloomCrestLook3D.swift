import SceneKit
import UIKit

/// Soft HT SoftTabascoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTabascoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXssBlooms(on: root)
        addXssStems(on: root)
        addXssLeaves(on: root)
        addXssBees(on: root)
        addXssDew(on: root)
        addXssGrass(on: root)
        addXssButterfly(on: root)
        addXssStone(on: root)
        addXssSoil(on: root)
        addXssCloth(on: root)
        addXssBase(on: root)
        addXssShadow(on: root)
        polishSoftTabascoBloomCrestMaterials(on: root)
    }

    private static func addXssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTabascoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXssStems(on root: SCNNode) {
        if root.childNode(withName: "htXssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTabascoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTabascoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXssBees(on root: SCNNode) {
        if root.childNode(withName: "htXssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTabascoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXssDew(on root: SCNNode) {
        if root.childNode(withName: "htXssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTabascoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXssGrass(on root: SCNNode) {
        if root.childNode(withName: "htXssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTabascoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTabascoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXssStone(on root: SCNNode) {
        if root.childNode(withName: "htXssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTabascoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXssSoil(on root: SCNNode) {
        if root.childNode(withName: "htXssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTabascoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXssCloth(on root: SCNNode) {
        if root.childNode(withName: "htXssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTabascoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXssBase(on root: SCNNode) {
        if root.childNode(withName: "htXssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTabascoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXssShadow(on root: SCNNode) {
        if root.childNode(withName: "htXssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXssShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTabascoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTabascoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
