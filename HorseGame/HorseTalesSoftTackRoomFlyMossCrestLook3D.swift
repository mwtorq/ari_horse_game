import SceneKit
import UIKit

/// Soft HT SoftTackRoomFlyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomFlyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIGBlooms(on: root)
        addHIGStems(on: root)
        addHIGLeaves(on: root)
        addHIGBees(on: root)
        addHIGDew(on: root)
        addHIGGrass(on: root)
        addHIGButterfly(on: root)
        addHIGStone(on: root)
        addHIGSoil(on: root)
        addHIGCloth(on: root)
        addHIGBase(on: root)
        addHIGShadow(on: root)
        polishSoftTackRoomFlyMossCrestMaterials(on: root)
    }

    private static func addHIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomFlyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIGStems(on root: SCNNode) {
        if root.childNode(withName: "htHIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomFlyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomFlyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIGBees(on root: SCNNode) {
        if root.childNode(withName: "htHIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomFlyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIGDew(on root: SCNNode) {
        if root.childNode(withName: "htHIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomFlyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomFlyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomFlyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIGStone(on root: SCNNode) {
        if root.childNode(withName: "htHIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomFlyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomFlyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomFlyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIGBase(on root: SCNNode) {
        if root.childNode(withName: "htHIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomFlyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTackRoomFlyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomFlyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
