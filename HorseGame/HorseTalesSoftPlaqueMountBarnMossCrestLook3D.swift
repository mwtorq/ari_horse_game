import SceneKit
import UIKit

/// Soft HT SoftPlaqueMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYJBlooms(on: root)
        addIYJStems(on: root)
        addIYJLeaves(on: root)
        addIYJBees(on: root)
        addIYJDew(on: root)
        addIYJGrass(on: root)
        addIYJButterfly(on: root)
        addIYJStone(on: root)
        addIYJSoil(on: root)
        addIYJCloth(on: root)
        addIYJBase(on: root)
        addIYJShadow(on: root)
        polishSoftPlaqueMountBarnMossCrestMaterials(on: root)
    }

    private static func addIYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYJStems(on root: SCNNode) {
        if root.childNode(withName: "htIYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYJBees(on root: SCNNode) {
        if root.childNode(withName: "htIYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYJDew(on root: SCNNode) {
        if root.childNode(withName: "htIYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYJStone(on root: SCNNode) {
        if root.childNode(withName: "htIYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYJBase(on root: SCNNode) {
        if root.childNode(withName: "htIYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
