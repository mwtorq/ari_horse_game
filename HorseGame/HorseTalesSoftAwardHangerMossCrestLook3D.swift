import SceneKit
import UIKit

/// Soft HT SoftAwardHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAPBlooms(on: root)
        addJAPStems(on: root)
        addJAPLeaves(on: root)
        addJAPBees(on: root)
        addJAPDew(on: root)
        addJAPGrass(on: root)
        addJAPButterfly(on: root)
        addJAPStone(on: root)
        addJAPSoil(on: root)
        addJAPCloth(on: root)
        addJAPBase(on: root)
        addJAPShadow(on: root)
        polishSoftAwardHangerMossCrestMaterials(on: root)
    }

    private static func addJAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAPStems(on root: SCNNode) {
        if root.childNode(withName: "htJAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAPBees(on root: SCNNode) {
        if root.childNode(withName: "htJAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAPDew(on root: SCNNode) {
        if root.childNode(withName: "htJAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAPStone(on root: SCNNode) {
        if root.childNode(withName: "htJAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAPBase(on root: SCNNode) {
        if root.childNode(withName: "htJAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
