import SceneKit
import UIKit

/// Soft HT SoftShieldHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPJBlooms(on: root)
        addJPJStems(on: root)
        addJPJLeaves(on: root)
        addJPJBees(on: root)
        addJPJDew(on: root)
        addJPJGrass(on: root)
        addJPJButterfly(on: root)
        addJPJStone(on: root)
        addJPJSoil(on: root)
        addJPJCloth(on: root)
        addJPJBase(on: root)
        addJPJShadow(on: root)
        polishSoftShieldHangerMossCrestMaterials(on: root)
    }

    private static func addJPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPJStems(on root: SCNNode) {
        if root.childNode(withName: "htJPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPJBees(on root: SCNNode) {
        if root.childNode(withName: "htJPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPJDew(on root: SCNNode) {
        if root.childNode(withName: "htJPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPJStone(on root: SCNNode) {
        if root.childNode(withName: "htJPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPJBase(on root: SCNNode) {
        if root.childNode(withName: "htJPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShieldHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
