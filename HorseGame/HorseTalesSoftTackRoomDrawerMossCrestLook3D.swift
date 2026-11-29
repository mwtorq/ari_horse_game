import SceneKit
import UIKit

/// Soft HT SoftTackRoomDrawerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomDrawerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHSBlooms(on: root)
        addHHSStems(on: root)
        addHHSLeaves(on: root)
        addHHSBees(on: root)
        addHHSDew(on: root)
        addHHSGrass(on: root)
        addHHSButterfly(on: root)
        addHHSStone(on: root)
        addHHSSoil(on: root)
        addHHSCloth(on: root)
        addHHSBase(on: root)
        addHHSShadow(on: root)
        polishSoftTackRoomDrawerMossCrestMaterials(on: root)
    }

    private static func addHHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomDrawerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHSStems(on root: SCNNode) {
        if root.childNode(withName: "htHHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomDrawerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomDrawerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHSBees(on root: SCNNode) {
        if root.childNode(withName: "htHHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomDrawerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHSDew(on root: SCNNode) {
        if root.childNode(withName: "htHHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomDrawerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomDrawerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomDrawerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHSStone(on root: SCNNode) {
        if root.childNode(withName: "htHHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomDrawerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomDrawerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomDrawerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHSBase(on root: SCNNode) {
        if root.childNode(withName: "htHHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomDrawerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomDrawerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomDrawerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
