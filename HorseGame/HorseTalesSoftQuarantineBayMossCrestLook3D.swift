import SceneKit
import UIKit

/// Soft HT SoftQuarantineBayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuarantineBayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAJBlooms(on: root)
        addBAJStems(on: root)
        addBAJLeaves(on: root)
        addBAJBees(on: root)
        addBAJDew(on: root)
        addBAJGrass(on: root)
        addBAJButterfly(on: root)
        addBAJStone(on: root)
        addBAJSoil(on: root)
        addBAJCloth(on: root)
        addBAJBase(on: root)
        addBAJShadow(on: root)
        polishSoftQuarantineBayMossCrestMaterials(on: root)
    }

    private static func addBAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuarantineBayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAJStems(on root: SCNNode) {
        if root.childNode(withName: "htBAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuarantineBayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuarantineBayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAJBees(on root: SCNNode) {
        if root.childNode(withName: "htBAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuarantineBayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAJDew(on root: SCNNode) {
        if root.childNode(withName: "htBAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuarantineBayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuarantineBayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuarantineBayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAJStone(on root: SCNNode) {
        if root.childNode(withName: "htBAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuarantineBayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarantineBayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarantineBayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAJBase(on root: SCNNode) {
        if root.childNode(withName: "htBAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarantineBayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarantineBayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuarantineBayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
