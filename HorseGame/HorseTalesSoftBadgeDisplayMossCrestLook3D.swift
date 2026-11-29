import SceneKit
import UIKit

/// Soft HT SoftBadgeDisplayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeDisplayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNJBlooms(on: root)
        addJNJStems(on: root)
        addJNJLeaves(on: root)
        addJNJBees(on: root)
        addJNJDew(on: root)
        addJNJGrass(on: root)
        addJNJButterfly(on: root)
        addJNJStone(on: root)
        addJNJSoil(on: root)
        addJNJCloth(on: root)
        addJNJBase(on: root)
        addJNJShadow(on: root)
        polishSoftBadgeDisplayMossCrestMaterials(on: root)
    }

    private static func addJNJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeDisplayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNJStems(on root: SCNNode) {
        if root.childNode(withName: "htJNJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeDisplayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeDisplayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNJBees(on root: SCNNode) {
        if root.childNode(withName: "htJNJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeDisplayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNJDew(on root: SCNNode) {
        if root.childNode(withName: "htJNJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeDisplayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeDisplayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeDisplayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNJStone(on root: SCNNode) {
        if root.childNode(withName: "htJNJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeDisplayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeDisplayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeDisplayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNJBase(on root: SCNNode) {
        if root.childNode(withName: "htJNJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeDisplayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeDisplayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeDisplayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
