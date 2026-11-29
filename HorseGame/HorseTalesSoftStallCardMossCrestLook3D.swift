import SceneKit
import UIKit

/// Soft HT SoftStallCardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallCardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDRBlooms(on: root)
        addBDRStems(on: root)
        addBDRLeaves(on: root)
        addBDRBees(on: root)
        addBDRDew(on: root)
        addBDRGrass(on: root)
        addBDRButterfly(on: root)
        addBDRStone(on: root)
        addBDRSoil(on: root)
        addBDRCloth(on: root)
        addBDRBase(on: root)
        addBDRShadow(on: root)
        polishSoftStallCardMossCrestMaterials(on: root)
    }

    private static func addBDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallCardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDRStems(on root: SCNNode) {
        if root.childNode(withName: "htBDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallCardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallCardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDRBees(on root: SCNNode) {
        if root.childNode(withName: "htBDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallCardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDRDew(on root: SCNNode) {
        if root.childNode(withName: "htBDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallCardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallCardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallCardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDRStone(on root: SCNNode) {
        if root.childNode(withName: "htBDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallCardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallCardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallCardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDRBase(on root: SCNNode) {
        if root.childNode(withName: "htBDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallCardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallCardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallCardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
