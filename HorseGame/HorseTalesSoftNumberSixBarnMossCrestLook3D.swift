import SceneKit
import UIKit

/// Soft HT SoftNumberSixBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberSixBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINJBlooms(on: root)
        addINJStems(on: root)
        addINJLeaves(on: root)
        addINJBees(on: root)
        addINJDew(on: root)
        addINJGrass(on: root)
        addINJButterfly(on: root)
        addINJStone(on: root)
        addINJSoil(on: root)
        addINJCloth(on: root)
        addINJBase(on: root)
        addINJShadow(on: root)
        polishSoftNumberSixBarnMossCrestMaterials(on: root)
    }

    private static func addINJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberSixBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINJStems(on root: SCNNode) {
        if root.childNode(withName: "htINJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberSixBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberSixBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINJBees(on root: SCNNode) {
        if root.childNode(withName: "htINJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberSixBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINJDew(on root: SCNNode) {
        if root.childNode(withName: "htINJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberSixBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINJGrass(on root: SCNNode) {
        if root.childNode(withName: "htINJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberSixBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberSixBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINJStone(on root: SCNNode) {
        if root.childNode(withName: "htINJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberSixBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINJSoil(on root: SCNNode) {
        if root.childNode(withName: "htINJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberSixBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINJCloth(on root: SCNNode) {
        if root.childNode(withName: "htINJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberSixBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINJBase(on root: SCNNode) {
        if root.childNode(withName: "htINJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberSixBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINJShadow(on root: SCNNode) {
        if root.childNode(withName: "htINJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberSixBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberSixBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
