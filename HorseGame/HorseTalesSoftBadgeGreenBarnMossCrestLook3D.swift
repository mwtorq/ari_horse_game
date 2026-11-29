import SceneKit
import UIKit

/// Soft HT SoftBadgeGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMJBlooms(on: root)
        addJMJStems(on: root)
        addJMJLeaves(on: root)
        addJMJBees(on: root)
        addJMJDew(on: root)
        addJMJGrass(on: root)
        addJMJButterfly(on: root)
        addJMJStone(on: root)
        addJMJSoil(on: root)
        addJMJCloth(on: root)
        addJMJBase(on: root)
        addJMJShadow(on: root)
        polishSoftBadgeGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMJStems(on root: SCNNode) {
        if root.childNode(withName: "htJMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMJBees(on root: SCNNode) {
        if root.childNode(withName: "htJMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMJDew(on root: SCNNode) {
        if root.childNode(withName: "htJMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMJStone(on root: SCNNode) {
        if root.childNode(withName: "htJMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBadgeGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBadgeGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMJBase(on root: SCNNode) {
        if root.childNode(withName: "htJMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBadgeGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBadgeGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
