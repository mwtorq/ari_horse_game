import SceneKit
import UIKit

/// Soft HT SoftBathMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBathMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYUBlooms(on: root)
        addDYUStems(on: root)
        addDYULeaves(on: root)
        addDYUBees(on: root)
        addDYUDew(on: root)
        addDYUGrass(on: root)
        addDYUButterfly(on: root)
        addDYUStone(on: root)
        addDYUSoil(on: root)
        addDYUCloth(on: root)
        addDYUBase(on: root)
        addDYUShadow(on: root)
        polishSoftBathMatMossCrestMaterials(on: root)
    }

    private static func addDYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBathMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYUStems(on root: SCNNode) {
        if root.childNode(withName: "htDYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBathMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBathMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYUBees(on root: SCNNode) {
        if root.childNode(withName: "htDYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBathMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYUDew(on root: SCNNode) {
        if root.childNode(withName: "htDYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBathMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBathMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBathMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYUStone(on root: SCNNode) {
        if root.childNode(withName: "htDYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBathMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBathMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBathMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYUBase(on root: SCNNode) {
        if root.childNode(withName: "htDYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBathMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBathMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBathMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
