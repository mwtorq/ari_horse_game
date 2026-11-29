import SceneKit
import UIKit

/// Soft HT SoftFlashlightCaddyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlashlightCaddyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAJBlooms(on: root)
        addEAJStems(on: root)
        addEAJLeaves(on: root)
        addEAJBees(on: root)
        addEAJDew(on: root)
        addEAJGrass(on: root)
        addEAJButterfly(on: root)
        addEAJStone(on: root)
        addEAJSoil(on: root)
        addEAJCloth(on: root)
        addEAJBase(on: root)
        addEAJShadow(on: root)
        polishSoftFlashlightCaddyMossCrestMaterials(on: root)
    }

    private static func addEAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlashlightCaddyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAJStems(on root: SCNNode) {
        if root.childNode(withName: "htEAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlashlightCaddyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlashlightCaddyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAJBees(on root: SCNNode) {
        if root.childNode(withName: "htEAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlashlightCaddyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAJDew(on root: SCNNode) {
        if root.childNode(withName: "htEAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlashlightCaddyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlashlightCaddyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlashlightCaddyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAJStone(on root: SCNNode) {
        if root.childNode(withName: "htEAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlashlightCaddyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlashlightCaddyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlashlightCaddyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAJBase(on root: SCNNode) {
        if root.childNode(withName: "htEAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlashlightCaddyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlashlightCaddyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlashlightCaddyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
