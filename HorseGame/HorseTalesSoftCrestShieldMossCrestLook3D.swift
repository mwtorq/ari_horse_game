import SceneKit
import UIKit

/// Soft HT SoftCrestShieldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestShieldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVRBlooms(on: root)
        addJVRStems(on: root)
        addJVRLeaves(on: root)
        addJVRBees(on: root)
        addJVRDew(on: root)
        addJVRGrass(on: root)
        addJVRButterfly(on: root)
        addJVRStone(on: root)
        addJVRSoil(on: root)
        addJVRCloth(on: root)
        addJVRBase(on: root)
        addJVRShadow(on: root)
        polishSoftCrestShieldMossCrestMaterials(on: root)
    }

    private static func addJVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestShieldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVRStems(on root: SCNNode) {
        if root.childNode(withName: "htJVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestShieldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestShieldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVRBees(on root: SCNNode) {
        if root.childNode(withName: "htJVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestShieldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVRDew(on root: SCNNode) {
        if root.childNode(withName: "htJVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestShieldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestShieldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestShieldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVRStone(on root: SCNNode) {
        if root.childNode(withName: "htJVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestShieldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrestShieldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrestShieldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVRBase(on root: SCNNode) {
        if root.childNode(withName: "htJVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrestShieldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrestShieldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestShieldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
