import SceneKit
import UIKit

/// Soft HT SoftBhutaneseRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBhutaneseRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFJBlooms(on: root)
        addAFJStems(on: root)
        addAFJLeaves(on: root)
        addAFJBees(on: root)
        addAFJDew(on: root)
        addAFJGrass(on: root)
        addAFJButterfly(on: root)
        addAFJStone(on: root)
        addAFJSoil(on: root)
        addAFJCloth(on: root)
        addAFJBase(on: root)
        addAFJShadow(on: root)
        polishSoftBhutaneseRowMossCrestMaterials(on: root)
    }

    private static func addAFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBhutaneseRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFJStems(on root: SCNNode) {
        if root.childNode(withName: "htAFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBhutaneseRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBhutaneseRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFJBees(on root: SCNNode) {
        if root.childNode(withName: "htAFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBhutaneseRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFJDew(on root: SCNNode) {
        if root.childNode(withName: "htAFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBhutaneseRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBhutaneseRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBhutaneseRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFJStone(on root: SCNNode) {
        if root.childNode(withName: "htAFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBhutaneseRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBhutaneseRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBhutaneseRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFJBase(on root: SCNNode) {
        if root.childNode(withName: "htAFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBhutaneseRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBhutaneseRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBhutaneseRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
