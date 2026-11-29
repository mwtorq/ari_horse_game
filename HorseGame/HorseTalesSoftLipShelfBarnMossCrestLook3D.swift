import SceneKit
import UIKit

/// Soft HT SoftLipShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLJBlooms(on: root)
        addKLJStems(on: root)
        addKLJLeaves(on: root)
        addKLJBees(on: root)
        addKLJDew(on: root)
        addKLJGrass(on: root)
        addKLJButterfly(on: root)
        addKLJStone(on: root)
        addKLJSoil(on: root)
        addKLJCloth(on: root)
        addKLJBase(on: root)
        addKLJShadow(on: root)
        polishSoftLipShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKLJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLJStems(on root: SCNNode) {
        if root.childNode(withName: "htKLJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLJBees(on root: SCNNode) {
        if root.childNode(withName: "htKLJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLJDew(on root: SCNNode) {
        if root.childNode(withName: "htKLJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLJStone(on root: SCNNode) {
        if root.childNode(withName: "htKLJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLJBase(on root: SCNNode) {
        if root.childNode(withName: "htKLJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
