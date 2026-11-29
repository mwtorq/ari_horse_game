import SceneKit
import UIKit

/// Soft HT SoftStallKitClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJUBlooms(on: root)
        addHJUStems(on: root)
        addHJULeaves(on: root)
        addHJUBees(on: root)
        addHJUDew(on: root)
        addHJUGrass(on: root)
        addHJUButterfly(on: root)
        addHJUStone(on: root)
        addHJUSoil(on: root)
        addHJUCloth(on: root)
        addHJUBase(on: root)
        addHJUShadow(on: root)
        polishSoftStallKitClockMossCrestMaterials(on: root)
    }

    private static func addHJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJUStems(on root: SCNNode) {
        if root.childNode(withName: "htHJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJUBees(on root: SCNNode) {
        if root.childNode(withName: "htHJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJUDew(on root: SCNNode) {
        if root.childNode(withName: "htHJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJUStone(on root: SCNNode) {
        if root.childNode(withName: "htHJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJUBase(on root: SCNNode) {
        if root.childNode(withName: "htHJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
