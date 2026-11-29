import SceneKit
import UIKit

/// Soft HT SoftTedderForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTedderForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAUBlooms(on: root)
        addCAUStems(on: root)
        addCAULeaves(on: root)
        addCAUBees(on: root)
        addCAUDew(on: root)
        addCAUGrass(on: root)
        addCAUButterfly(on: root)
        addCAUStone(on: root)
        addCAUSoil(on: root)
        addCAUCloth(on: root)
        addCAUBase(on: root)
        addCAUShadow(on: root)
        polishSoftTedderForkMossCrestMaterials(on: root)
    }

    private static func addCAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTedderForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAUStems(on root: SCNNode) {
        if root.childNode(withName: "htCAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTedderForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTedderForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAUBees(on root: SCNNode) {
        if root.childNode(withName: "htCAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTedderForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAUDew(on root: SCNNode) {
        if root.childNode(withName: "htCAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTedderForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTedderForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTedderForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAUStone(on root: SCNNode) {
        if root.childNode(withName: "htCAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTedderForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTedderForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTedderForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAUBase(on root: SCNNode) {
        if root.childNode(withName: "htCAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTedderForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTedderForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTedderForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
