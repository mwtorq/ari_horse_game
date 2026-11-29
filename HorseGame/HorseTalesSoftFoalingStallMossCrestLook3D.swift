import SceneKit
import UIKit

/// Soft HT SoftFoalingStallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalingStallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASJBlooms(on: root)
        addASJStems(on: root)
        addASJLeaves(on: root)
        addASJBees(on: root)
        addASJDew(on: root)
        addASJGrass(on: root)
        addASJButterfly(on: root)
        addASJStone(on: root)
        addASJSoil(on: root)
        addASJCloth(on: root)
        addASJBase(on: root)
        addASJShadow(on: root)
        polishSoftFoalingStallMossCrestMaterials(on: root)
    }

    private static func addASJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalingStallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASJStems(on root: SCNNode) {
        if root.childNode(withName: "htASJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalingStallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalingStallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASJBees(on root: SCNNode) {
        if root.childNode(withName: "htASJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalingStallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASJDew(on root: SCNNode) {
        if root.childNode(withName: "htASJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalingStallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASJGrass(on root: SCNNode) {
        if root.childNode(withName: "htASJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalingStallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalingStallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASJStone(on root: SCNNode) {
        if root.childNode(withName: "htASJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalingStallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASJSoil(on root: SCNNode) {
        if root.childNode(withName: "htASJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalingStallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASJCloth(on root: SCNNode) {
        if root.childNode(withName: "htASJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalingStallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASJBase(on root: SCNNode) {
        if root.childNode(withName: "htASJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalingStallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASJShadow(on root: SCNNode) {
        if root.childNode(withName: "htASJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalingStallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalingStallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
