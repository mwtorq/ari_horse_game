import SceneKit
import UIKit

/// Soft HT SoftStraightBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStraightBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEUBlooms(on: root)
        addDEUStems(on: root)
        addDEULeaves(on: root)
        addDEUBees(on: root)
        addDEUDew(on: root)
        addDEUGrass(on: root)
        addDEUButterfly(on: root)
        addDEUStone(on: root)
        addDEUSoil(on: root)
        addDEUCloth(on: root)
        addDEUBase(on: root)
        addDEUShadow(on: root)
        polishSoftStraightBitMossCrestMaterials(on: root)
    }

    private static func addDEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStraightBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEUStems(on root: SCNNode) {
        if root.childNode(withName: "htDEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStraightBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStraightBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEUBees(on root: SCNNode) {
        if root.childNode(withName: "htDEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStraightBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEUDew(on root: SCNNode) {
        if root.childNode(withName: "htDEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStraightBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStraightBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStraightBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEUStone(on root: SCNNode) {
        if root.childNode(withName: "htDEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStraightBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStraightBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStraightBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEUBase(on root: SCNNode) {
        if root.childNode(withName: "htDEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStraightBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStraightBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStraightBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
