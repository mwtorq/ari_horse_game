import SceneKit
import UIKit

/// Soft HT SoftWreathShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFJBlooms(on: root)
        addJFJStems(on: root)
        addJFJLeaves(on: root)
        addJFJBees(on: root)
        addJFJDew(on: root)
        addJFJGrass(on: root)
        addJFJButterfly(on: root)
        addJFJStone(on: root)
        addJFJSoil(on: root)
        addJFJCloth(on: root)
        addJFJBase(on: root)
        addJFJShadow(on: root)
        polishSoftWreathShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFJStems(on root: SCNNode) {
        if root.childNode(withName: "htJFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFJBees(on root: SCNNode) {
        if root.childNode(withName: "htJFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFJDew(on root: SCNNode) {
        if root.childNode(withName: "htJFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFJStone(on root: SCNNode) {
        if root.childNode(withName: "htJFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFJBase(on root: SCNNode) {
        if root.childNode(withName: "htJFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
