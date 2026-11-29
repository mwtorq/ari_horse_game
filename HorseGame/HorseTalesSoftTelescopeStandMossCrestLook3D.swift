import SceneKit
import UIKit

/// Soft HT SoftTelescopeStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTelescopeStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZkoBlooms(on: root)
        addZkoStems(on: root)
        addZkoLeaves(on: root)
        addZkoBees(on: root)
        addZkoDew(on: root)
        addZkoGrass(on: root)
        addZkoButterfly(on: root)
        addZkoStone(on: root)
        addZkoSoil(on: root)
        addZkoCloth(on: root)
        addZkoBase(on: root)
        addZkoShadow(on: root)
        polishSoftTelescopeStandMossCrestMaterials(on: root)
    }

    private static func addZkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTelescopeStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkoStems(on root: SCNNode) {
        if root.childNode(withName: "htZkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTelescopeStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTelescopeStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZkoBees(on root: SCNNode) {
        if root.childNode(withName: "htZkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTelescopeStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkoDew(on root: SCNNode) {
        if root.childNode(withName: "htZkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTelescopeStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htZkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTelescopeStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTelescopeStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkoStone(on root: SCNNode) {
        if root.childNode(withName: "htZkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTelescopeStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htZkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTelescopeStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htZkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTelescopeStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkoBase(on root: SCNNode) {
        if root.childNode(withName: "htZkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTelescopeStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htZkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkoShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTelescopeStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTelescopeStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
