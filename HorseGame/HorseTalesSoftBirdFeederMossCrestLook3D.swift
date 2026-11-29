import SceneKit
import UIKit

/// Soft HT SoftBirdFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirdFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSaeBlooms(on: root)
        addSaeStems(on: root)
        addSaeLeaves(on: root)
        addSaeBees(on: root)
        addSaeDew(on: root)
        addSaeGrass(on: root)
        addSaeButterfly(on: root)
        addSaeStone(on: root)
        addSaeSoil(on: root)
        addSaeCloth(on: root)
        addSaeBase(on: root)
        addSaeShadow(on: root)
        polishSoftBirdFeederMossCrestMaterials(on: root)
    }

    private static func addSaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirdFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaeStems(on root: SCNNode) {
        if root.childNode(withName: "htSaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirdFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirdFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSaeBees(on root: SCNNode) {
        if root.childNode(withName: "htSaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirdFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaeDew(on root: SCNNode) {
        if root.childNode(withName: "htSaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirdFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirdFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirdFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaeStone(on root: SCNNode) {
        if root.childNode(withName: "htSaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirdFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBirdFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBirdFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaeBase(on root: SCNNode) {
        if root.childNode(withName: "htSaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBirdFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaeShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBirdFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirdFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
