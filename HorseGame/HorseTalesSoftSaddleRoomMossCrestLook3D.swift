import SceneKit
import UIKit

/// Soft HT SoftSaddleRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARRBlooms(on: root)
        addARRStems(on: root)
        addARRLeaves(on: root)
        addARRBees(on: root)
        addARRDew(on: root)
        addARRGrass(on: root)
        addARRButterfly(on: root)
        addARRStone(on: root)
        addARRSoil(on: root)
        addARRCloth(on: root)
        addARRBase(on: root)
        addARRShadow(on: root)
        polishSoftSaddleRoomMossCrestMaterials(on: root)
    }

    private static func addARRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARRStems(on root: SCNNode) {
        if root.childNode(withName: "htARRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARRBees(on root: SCNNode) {
        if root.childNode(withName: "htARRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARRDew(on root: SCNNode) {
        if root.childNode(withName: "htARRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARRGrass(on root: SCNNode) {
        if root.childNode(withName: "htARRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARRStone(on root: SCNNode) {
        if root.childNode(withName: "htARRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARRSoil(on root: SCNNode) {
        if root.childNode(withName: "htARRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARRCloth(on root: SCNNode) {
        if root.childNode(withName: "htARRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARRBase(on root: SCNNode) {
        if root.childNode(withName: "htARRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARRShadow(on root: SCNNode) {
        if root.childNode(withName: "htARRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
