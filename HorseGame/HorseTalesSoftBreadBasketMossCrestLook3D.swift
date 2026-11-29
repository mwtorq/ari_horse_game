import SceneKit
import UIKit

/// Soft HT SoftBreadBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreadBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZbuBlooms(on: root)
        addZbuStems(on: root)
        addZbuLeaves(on: root)
        addZbuBees(on: root)
        addZbuDew(on: root)
        addZbuGrass(on: root)
        addZbuButterfly(on: root)
        addZbuStone(on: root)
        addZbuSoil(on: root)
        addZbuCloth(on: root)
        addZbuBase(on: root)
        addZbuShadow(on: root)
        polishSoftBreadBasketMossCrestMaterials(on: root)
    }

    private static func addZbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreadBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbuStems(on root: SCNNode) {
        if root.childNode(withName: "htZbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreadBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreadBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZbuBees(on root: SCNNode) {
        if root.childNode(withName: "htZbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreadBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbuDew(on root: SCNNode) {
        if root.childNode(withName: "htZbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreadBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htZbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreadBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreadBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbuStone(on root: SCNNode) {
        if root.childNode(withName: "htZbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreadBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htZbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreadBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htZbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreadBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbuBase(on root: SCNNode) {
        if root.childNode(withName: "htZbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreadBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htZbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreadBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreadBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
