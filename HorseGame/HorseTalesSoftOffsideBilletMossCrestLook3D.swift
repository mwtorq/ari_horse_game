import SceneKit
import UIKit

/// Soft HT SoftOffsideBilletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOffsideBilletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUUBlooms(on: root)
        addBUUStems(on: root)
        addBUULeaves(on: root)
        addBUUBees(on: root)
        addBUUDew(on: root)
        addBUUGrass(on: root)
        addBUUButterfly(on: root)
        addBUUStone(on: root)
        addBUUSoil(on: root)
        addBUUCloth(on: root)
        addBUUBase(on: root)
        addBUUShadow(on: root)
        polishSoftOffsideBilletMossCrestMaterials(on: root)
    }

    private static func addBUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOffsideBilletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUUStems(on root: SCNNode) {
        if root.childNode(withName: "htBUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOffsideBilletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOffsideBilletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUUBees(on root: SCNNode) {
        if root.childNode(withName: "htBUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOffsideBilletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUUDew(on root: SCNNode) {
        if root.childNode(withName: "htBUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOffsideBilletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOffsideBilletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOffsideBilletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUUStone(on root: SCNNode) {
        if root.childNode(withName: "htBUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOffsideBilletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOffsideBilletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOffsideBilletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUUBase(on root: SCNNode) {
        if root.childNode(withName: "htBUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOffsideBilletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOffsideBilletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOffsideBilletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
