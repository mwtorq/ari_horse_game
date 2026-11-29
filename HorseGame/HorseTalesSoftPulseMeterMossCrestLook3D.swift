import SceneKit
import UIKit

/// Soft HT SoftPulseMeterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPulseMeterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBABlooms(on: root)
        addBBAStems(on: root)
        addBBALeaves(on: root)
        addBBABees(on: root)
        addBBADew(on: root)
        addBBAGrass(on: root)
        addBBAButterfly(on: root)
        addBBAStone(on: root)
        addBBASoil(on: root)
        addBBACloth(on: root)
        addBBABase(on: root)
        addBBAShadow(on: root)
        polishSoftPulseMeterMossCrestMaterials(on: root)
    }

    private static func addBBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPulseMeterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBAStems(on root: SCNNode) {
        if root.childNode(withName: "htBBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPulseMeterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPulseMeterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBABees(on root: SCNNode) {
        if root.childNode(withName: "htBBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPulseMeterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBADew(on root: SCNNode) {
        if root.childNode(withName: "htBBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPulseMeterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPulseMeterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPulseMeterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBAStone(on root: SCNNode) {
        if root.childNode(withName: "htBBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPulseMeterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBASoil(on root: SCNNode) {
        if root.childNode(withName: "htBBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPulseMeterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBACloth(on root: SCNNode) {
        if root.childNode(withName: "htBBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPulseMeterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBABase(on root: SCNNode) {
        if root.childNode(withName: "htBBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPulseMeterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPulseMeterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPulseMeterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
