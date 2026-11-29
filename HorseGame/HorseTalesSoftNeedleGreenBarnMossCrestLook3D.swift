import SceneKit
import UIKit

/// Soft HT SoftNeedleGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCJBlooms(on: root)
        addKCJStems(on: root)
        addKCJLeaves(on: root)
        addKCJBees(on: root)
        addKCJDew(on: root)
        addKCJGrass(on: root)
        addKCJButterfly(on: root)
        addKCJStone(on: root)
        addKCJSoil(on: root)
        addKCJCloth(on: root)
        addKCJBase(on: root)
        addKCJShadow(on: root)
        polishSoftNeedleGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKCJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCJStems(on root: SCNNode) {
        if root.childNode(withName: "htKCJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCJBees(on root: SCNNode) {
        if root.childNode(withName: "htKCJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCJDew(on root: SCNNode) {
        if root.childNode(withName: "htKCJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCJStone(on root: SCNNode) {
        if root.childNode(withName: "htKCJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCJBase(on root: SCNNode) {
        if root.childNode(withName: "htKCJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
