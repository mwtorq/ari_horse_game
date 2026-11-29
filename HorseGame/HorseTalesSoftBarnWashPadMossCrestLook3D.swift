import SceneKit
import UIKit

/// Soft HT SoftBarnWashPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnWashPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOXBlooms(on: root)
        addGOXStems(on: root)
        addGOXLeaves(on: root)
        addGOXBees(on: root)
        addGOXDew(on: root)
        addGOXGrass(on: root)
        addGOXButterfly(on: root)
        addGOXStone(on: root)
        addGOXSoil(on: root)
        addGOXCloth(on: root)
        addGOXBase(on: root)
        addGOXShadow(on: root)
        polishSoftBarnWashPadMossCrestMaterials(on: root)
    }

    private static func addGOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnWashPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOXStems(on root: SCNNode) {
        if root.childNode(withName: "htGOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnWashPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnWashPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOXBees(on root: SCNNode) {
        if root.childNode(withName: "htGOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnWashPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOXDew(on root: SCNNode) {
        if root.childNode(withName: "htGOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnWashPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnWashPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnWashPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOXStone(on root: SCNNode) {
        if root.childNode(withName: "htGOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnWashPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnWashPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnWashPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOXBase(on root: SCNNode) {
        if root.childNode(withName: "htGOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnWashPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnWashPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnWashPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
