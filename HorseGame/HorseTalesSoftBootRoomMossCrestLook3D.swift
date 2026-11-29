import SceneKit
import UIKit

/// Soft HT SoftBootRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARSBlooms(on: root)
        addARSStems(on: root)
        addARSLeaves(on: root)
        addARSBees(on: root)
        addARSDew(on: root)
        addARSGrass(on: root)
        addARSButterfly(on: root)
        addARSStone(on: root)
        addARSSoil(on: root)
        addARSCloth(on: root)
        addARSBase(on: root)
        addARSShadow(on: root)
        polishSoftBootRoomMossCrestMaterials(on: root)
    }

    private static func addARSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARSStems(on root: SCNNode) {
        if root.childNode(withName: "htARSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARSBees(on root: SCNNode) {
        if root.childNode(withName: "htARSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARSDew(on root: SCNNode) {
        if root.childNode(withName: "htARSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARSGrass(on root: SCNNode) {
        if root.childNode(withName: "htARSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARSStone(on root: SCNNode) {
        if root.childNode(withName: "htARSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARSSoil(on root: SCNNode) {
        if root.childNode(withName: "htARSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARSCloth(on root: SCNNode) {
        if root.childNode(withName: "htARSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARSBase(on root: SCNNode) {
        if root.childNode(withName: "htARSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARSShadow(on root: SCNNode) {
        if root.childNode(withName: "htARSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
