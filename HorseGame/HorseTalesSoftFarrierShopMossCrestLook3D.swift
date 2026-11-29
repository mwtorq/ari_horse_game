import SceneKit
import UIKit

/// Soft HT SoftFarrierShopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierShopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASLBlooms(on: root)
        addASLStems(on: root)
        addASLLeaves(on: root)
        addASLBees(on: root)
        addASLDew(on: root)
        addASLGrass(on: root)
        addASLButterfly(on: root)
        addASLStone(on: root)
        addASLSoil(on: root)
        addASLCloth(on: root)
        addASLBase(on: root)
        addASLShadow(on: root)
        polishSoftFarrierShopMossCrestMaterials(on: root)
    }

    private static func addASLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierShopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASLStems(on root: SCNNode) {
        if root.childNode(withName: "htASLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierShopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierShopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASLBees(on root: SCNNode) {
        if root.childNode(withName: "htASLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierShopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASLDew(on root: SCNNode) {
        if root.childNode(withName: "htASLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierShopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASLGrass(on root: SCNNode) {
        if root.childNode(withName: "htASLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierShopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierShopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASLStone(on root: SCNNode) {
        if root.childNode(withName: "htASLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierShopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASLSoil(on root: SCNNode) {
        if root.childNode(withName: "htASLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierShopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASLCloth(on root: SCNNode) {
        if root.childNode(withName: "htASLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierShopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASLBase(on root: SCNNode) {
        if root.childNode(withName: "htASLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierShopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASLShadow(on root: SCNNode) {
        if root.childNode(withName: "htASLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierShopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierShopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
