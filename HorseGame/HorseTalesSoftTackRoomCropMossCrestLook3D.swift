import SceneKit
import UIKit

/// Soft HT SoftTackRoomCropMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomCropMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHICBlooms(on: root)
        addHICStems(on: root)
        addHICLeaves(on: root)
        addHICBees(on: root)
        addHICDew(on: root)
        addHICGrass(on: root)
        addHICButterfly(on: root)
        addHICStone(on: root)
        addHICSoil(on: root)
        addHICCloth(on: root)
        addHICBase(on: root)
        addHICShadow(on: root)
        polishSoftTackRoomCropMossCrestMaterials(on: root)
    }

    private static func addHICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomCropMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHICStems(on root: SCNNode) {
        if root.childNode(withName: "htHICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomCropMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomCropMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHICBees(on root: SCNNode) {
        if root.childNode(withName: "htHICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomCropMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHICDew(on root: SCNNode) {
        if root.childNode(withName: "htHICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomCropMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHICGrass(on root: SCNNode) {
        if root.childNode(withName: "htHICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomCropMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomCropMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHICStone(on root: SCNNode) {
        if root.childNode(withName: "htHICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomCropMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHICSoil(on root: SCNNode) {
        if root.childNode(withName: "htHICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomCropMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHICCloth(on root: SCNNode) {
        if root.childNode(withName: "htHICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomCropMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHICBase(on root: SCNNode) {
        if root.childNode(withName: "htHICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomCropMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHICShadow(on root: SCNNode) {
        if root.childNode(withName: "htHICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHICShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomCropMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomCropMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
