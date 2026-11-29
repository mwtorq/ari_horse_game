import SceneKit
import UIKit

/// Soft HT SoftBananaPepperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBananaPepperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBnpBlooms(on: root)
        addBnpStems(on: root)
        addBnpLeaves(on: root)
        addBnpBees(on: root)
        addBnpDew(on: root)
        addBnpGrass(on: root)
        addBnpButterfly(on: root)
        addBnpStone(on: root)
        addBnpSoil(on: root)
        addBnpCloth(on: root)
        addBnpBase(on: root)
        addBnpShadow(on: root)
        polishSoftBananaPepperCrestMaterials(on: root)
    }

    private static func addBnpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBnpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBananaPepperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnpStems(on root: SCNNode) {
        if root.childNode(withName: "htBnpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBananaPepperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBnpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBananaPepperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBnpBees(on root: SCNNode) {
        if root.childNode(withName: "htBnpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBananaPepperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnpDew(on root: SCNNode) {
        if root.childNode(withName: "htBnpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBananaPepperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBnpGrass(on root: SCNNode) {
        if root.childNode(withName: "htBnpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBananaPepperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBnpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBnpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBananaPepperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnpStone(on root: SCNNode) {
        if root.childNode(withName: "htBnpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBananaPepperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnpSoil(on root: SCNNode) {
        if root.childNode(withName: "htBnpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBananaPepperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnpCloth(on root: SCNNode) {
        if root.childNode(withName: "htBnpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBananaPepperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnpBase(on root: SCNNode) {
        if root.childNode(withName: "htBnpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBananaPepperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnpShadow(on root: SCNNode) {
        if root.childNode(withName: "htBnpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBananaPepperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBananaPepperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
