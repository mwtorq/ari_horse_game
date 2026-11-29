import SceneKit
import UIKit

/// Soft HT SoftBeeHotelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeHotelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVaeBlooms(on: root)
        addVaeStems(on: root)
        addVaeLeaves(on: root)
        addVaeBees(on: root)
        addVaeDew(on: root)
        addVaeGrass(on: root)
        addVaeButterfly(on: root)
        addVaeStone(on: root)
        addVaeSoil(on: root)
        addVaeCloth(on: root)
        addVaeBase(on: root)
        addVaeShadow(on: root)
        polishSoftBeeHotelMossCrestMaterials(on: root)
    }

    private static func addVaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeHotelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaeStems(on root: SCNNode) {
        if root.childNode(withName: "htVaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeHotelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeHotelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVaeBees(on root: SCNNode) {
        if root.childNode(withName: "htVaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeHotelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaeDew(on root: SCNNode) {
        if root.childNode(withName: "htVaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeHotelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htVaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeHotelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeHotelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaeStone(on root: SCNNode) {
        if root.childNode(withName: "htVaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeHotelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htVaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBeeHotelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htVaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBeeHotelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaeBase(on root: SCNNode) {
        if root.childNode(withName: "htVaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBeeHotelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htVaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaeShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBeeHotelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeHotelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
