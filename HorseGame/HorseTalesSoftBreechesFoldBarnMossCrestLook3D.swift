import SceneKit
import UIKit

/// Soft HT SoftBreechesFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIJBlooms(on: root)
        addIIJStems(on: root)
        addIIJLeaves(on: root)
        addIIJBees(on: root)
        addIIJDew(on: root)
        addIIJGrass(on: root)
        addIIJButterfly(on: root)
        addIIJStone(on: root)
        addIIJSoil(on: root)
        addIIJCloth(on: root)
        addIIJBase(on: root)
        addIIJShadow(on: root)
        polishSoftBreechesFoldBarnMossCrestMaterials(on: root)
    }

    private static func addIIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIJStems(on root: SCNNode) {
        if root.childNode(withName: "htIIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIJBees(on root: SCNNode) {
        if root.childNode(withName: "htIIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIJDew(on root: SCNNode) {
        if root.childNode(withName: "htIIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIJStone(on root: SCNNode) {
        if root.childNode(withName: "htIIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIJBase(on root: SCNNode) {
        if root.childNode(withName: "htIIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
