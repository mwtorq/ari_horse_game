import SceneKit
import UIKit

/// Soft HT SoftOspreyPlatformMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOspreyPlatformMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJUBlooms(on: root)
        addBJUStems(on: root)
        addBJULeaves(on: root)
        addBJUBees(on: root)
        addBJUDew(on: root)
        addBJUGrass(on: root)
        addBJUButterfly(on: root)
        addBJUStone(on: root)
        addBJUSoil(on: root)
        addBJUCloth(on: root)
        addBJUBase(on: root)
        addBJUShadow(on: root)
        polishSoftOspreyPlatformMossCrestMaterials(on: root)
    }

    private static func addBJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOspreyPlatformMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJUStems(on root: SCNNode) {
        if root.childNode(withName: "htBJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOspreyPlatformMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOspreyPlatformMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJUBees(on root: SCNNode) {
        if root.childNode(withName: "htBJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOspreyPlatformMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJUDew(on root: SCNNode) {
        if root.childNode(withName: "htBJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOspreyPlatformMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOspreyPlatformMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOspreyPlatformMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJUStone(on root: SCNNode) {
        if root.childNode(withName: "htBJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOspreyPlatformMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOspreyPlatformMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOspreyPlatformMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJUBase(on root: SCNNode) {
        if root.childNode(withName: "htBJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOspreyPlatformMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOspreyPlatformMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOspreyPlatformMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
