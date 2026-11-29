import SceneKit
import UIKit

/// Soft HT SoftSaltLickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltLickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYmkBlooms(on: root)
        addYmkStems(on: root)
        addYmkLeaves(on: root)
        addYmkBees(on: root)
        addYmkDew(on: root)
        addYmkGrass(on: root)
        addYmkButterfly(on: root)
        addYmkStone(on: root)
        addYmkSoil(on: root)
        addYmkCloth(on: root)
        addYmkBase(on: root)
        addYmkShadow(on: root)
        polishSoftSaltLickMossCrestMaterials(on: root)
    }

    private static func addYmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltLickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmkStems(on root: SCNNode) {
        if root.childNode(withName: "htYmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltLickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltLickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYmkBees(on root: SCNNode) {
        if root.childNode(withName: "htYmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltLickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmkDew(on root: SCNNode) {
        if root.childNode(withName: "htYmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltLickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htYmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltLickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltLickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmkStone(on root: SCNNode) {
        if root.childNode(withName: "htYmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltLickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htYmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaltLickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htYmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaltLickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmkBase(on root: SCNNode) {
        if root.childNode(withName: "htYmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaltLickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htYmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmkShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaltLickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltLickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
