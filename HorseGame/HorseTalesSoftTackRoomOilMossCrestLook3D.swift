import SceneKit
import UIKit

/// Soft HT SoftTackRoomOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIIBlooms(on: root)
        addHIIStems(on: root)
        addHIILeaves(on: root)
        addHIIBees(on: root)
        addHIIDew(on: root)
        addHIIGrass(on: root)
        addHIIButterfly(on: root)
        addHIIStone(on: root)
        addHIISoil(on: root)
        addHIICloth(on: root)
        addHIIBase(on: root)
        addHIIShadow(on: root)
        polishSoftTackRoomOilMossCrestMaterials(on: root)
    }

    private static func addHIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIIStems(on root: SCNNode) {
        if root.childNode(withName: "htHIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIIBees(on root: SCNNode) {
        if root.childNode(withName: "htHIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIIDew(on root: SCNNode) {
        if root.childNode(withName: "htHIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIIStone(on root: SCNNode) {
        if root.childNode(withName: "htHIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIISoil(on root: SCNNode) {
        if root.childNode(withName: "htHIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIICloth(on root: SCNNode) {
        if root.childNode(withName: "htHIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIIBase(on root: SCNNode) {
        if root.childNode(withName: "htHIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
