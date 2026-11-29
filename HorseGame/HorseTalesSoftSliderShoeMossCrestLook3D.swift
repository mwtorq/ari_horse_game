import SceneKit
import UIKit

/// Soft HT SoftSliderShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSliderShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGJBlooms(on: root)
        addCGJStems(on: root)
        addCGJLeaves(on: root)
        addCGJBees(on: root)
        addCGJDew(on: root)
        addCGJGrass(on: root)
        addCGJButterfly(on: root)
        addCGJStone(on: root)
        addCGJSoil(on: root)
        addCGJCloth(on: root)
        addCGJBase(on: root)
        addCGJShadow(on: root)
        polishSoftSliderShoeMossCrestMaterials(on: root)
    }

    private static func addCGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSliderShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGJStems(on root: SCNNode) {
        if root.childNode(withName: "htCGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSliderShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSliderShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGJBees(on root: SCNNode) {
        if root.childNode(withName: "htCGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSliderShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGJDew(on root: SCNNode) {
        if root.childNode(withName: "htCGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSliderShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSliderShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSliderShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGJStone(on root: SCNNode) {
        if root.childNode(withName: "htCGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSliderShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSliderShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSliderShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGJBase(on root: SCNNode) {
        if root.childNode(withName: "htCGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSliderShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSliderShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSliderShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
