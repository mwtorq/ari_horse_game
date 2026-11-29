import SceneKit
import UIKit

/// Soft HT SoftPadRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYJBlooms(on: root)
        addAYJStems(on: root)
        addAYJLeaves(on: root)
        addAYJBees(on: root)
        addAYJDew(on: root)
        addAYJGrass(on: root)
        addAYJButterfly(on: root)
        addAYJStone(on: root)
        addAYJSoil(on: root)
        addAYJCloth(on: root)
        addAYJBase(on: root)
        addAYJShadow(on: root)
        polishSoftPadRackMossCrestMaterials(on: root)
    }

    private static func addAYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYJStems(on root: SCNNode) {
        if root.childNode(withName: "htAYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYJBees(on root: SCNNode) {
        if root.childNode(withName: "htAYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYJDew(on root: SCNNode) {
        if root.childNode(withName: "htAYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYJStone(on root: SCNNode) {
        if root.childNode(withName: "htAYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPadRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPadRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYJBase(on root: SCNNode) {
        if root.childNode(withName: "htAYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPadRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPadRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
