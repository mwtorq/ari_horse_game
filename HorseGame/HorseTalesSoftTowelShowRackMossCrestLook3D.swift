import SceneKit
import UIKit

/// Soft HT SoftTowelShowRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTowelShowRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGARBlooms(on: root)
        addGARStems(on: root)
        addGARLeaves(on: root)
        addGARBees(on: root)
        addGARDew(on: root)
        addGARGrass(on: root)
        addGARButterfly(on: root)
        addGARStone(on: root)
        addGARSoil(on: root)
        addGARCloth(on: root)
        addGARBase(on: root)
        addGARShadow(on: root)
        polishSoftTowelShowRackMossCrestMaterials(on: root)
    }

    private static func addGARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTowelShowRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGARStems(on root: SCNNode) {
        if root.childNode(withName: "htGARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTowelShowRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTowelShowRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGARBees(on root: SCNNode) {
        if root.childNode(withName: "htGARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTowelShowRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGARDew(on root: SCNNode) {
        if root.childNode(withName: "htGARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTowelShowRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGARGrass(on root: SCNNode) {
        if root.childNode(withName: "htGARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTowelShowRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTowelShowRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGARStone(on root: SCNNode) {
        if root.childNode(withName: "htGARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTowelShowRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGARSoil(on root: SCNNode) {
        if root.childNode(withName: "htGARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTowelShowRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGARCloth(on root: SCNNode) {
        if root.childNode(withName: "htGARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTowelShowRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGARBase(on root: SCNNode) {
        if root.childNode(withName: "htGARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTowelShowRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGARShadow(on root: SCNNode) {
        if root.childNode(withName: "htGARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGARShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTowelShowRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTowelShowRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
