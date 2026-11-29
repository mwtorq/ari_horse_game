import SceneKit
import UIKit

/// Soft HT SoftWashRackFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFRBlooms(on: root)
        addHFRStems(on: root)
        addHFRLeaves(on: root)
        addHFRBees(on: root)
        addHFRDew(on: root)
        addHFRGrass(on: root)
        addHFRButterfly(on: root)
        addHFRStone(on: root)
        addHFRSoil(on: root)
        addHFRCloth(on: root)
        addHFRBase(on: root)
        addHFRShadow(on: root)
        polishSoftWashRackFanMossCrestMaterials(on: root)
    }

    private static func addHFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFRStems(on root: SCNNode) {
        if root.childNode(withName: "htHFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFRBees(on root: SCNNode) {
        if root.childNode(withName: "htHFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFRDew(on root: SCNNode) {
        if root.childNode(withName: "htHFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFRStone(on root: SCNNode) {
        if root.childNode(withName: "htHFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFRBase(on root: SCNNode) {
        if root.childNode(withName: "htHFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
