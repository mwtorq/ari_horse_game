import SceneKit
import UIKit

/// Soft HT SoftBarnWashRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnWashRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOWBlooms(on: root)
        addGOWStems(on: root)
        addGOWLeaves(on: root)
        addGOWBees(on: root)
        addGOWDew(on: root)
        addGOWGrass(on: root)
        addGOWButterfly(on: root)
        addGOWStone(on: root)
        addGOWSoil(on: root)
        addGOWCloth(on: root)
        addGOWBase(on: root)
        addGOWShadow(on: root)
        polishSoftBarnWashRackMossCrestMaterials(on: root)
    }

    private static func addGOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnWashRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOWStems(on root: SCNNode) {
        if root.childNode(withName: "htGOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnWashRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnWashRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOWBees(on root: SCNNode) {
        if root.childNode(withName: "htGOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnWashRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOWDew(on root: SCNNode) {
        if root.childNode(withName: "htGOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnWashRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnWashRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnWashRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOWStone(on root: SCNNode) {
        if root.childNode(withName: "htGOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnWashRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnWashRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnWashRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOWBase(on root: SCNNode) {
        if root.childNode(withName: "htGOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnWashRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnWashRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnWashRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
